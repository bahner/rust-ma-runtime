# 間 Runtime (`ma`)

A lean Tokio daemon that bridges browser-based `did:ma:` identities to Kubo
(IPFS) and manages a Wasm entity/plugin system over iroh QUIC transport.

---

## Design philosophy

間 is built around one idea: **secure messaging and actor interaction should
be fast and lightweight**, not just correct.

The cryptographic primitive choices follow the same school of thought as
[WireGuard](https://www.wireguard.com/) — pick the fastest algorithms that are
still thoroughly secure, keep the code small, and avoid complexity:

| Concern | 間 choice | Why |
|---------|-----------|-----|
| Wire format | CBOR | Compact, schema-free, no string parsing |
| Hashing | BLAKE3 | Fast and modern — same school as WireGuard |
| Key agreement | X25519 | Small, fast, well-understood |
| Signatures | Ed25519 | Small keys, fast verification, no surprises |
| Transport | iroh QUIC | Hole-punching, NAT traversal, end-to-end |
| Identity | W3C DID | Decentralised, self-describing, auditable |

The result is a system that is not [DIDComm](https://identity.foundation/didcomm-messaging/spec/)
— it does not implement that standard — but shares its security model:
sender-authenticated, end-to-end encrypted messages rooted in
[W3C DID](https://www.w3.org/TR/did-core/) identities. The wire format is
leaner and the transport is faster. No JSON parsing in the hot path. No round
trips that are not necessary.

**Why Rust?** [iroh](https://iroh.computer/) is an IPFS spinoff — a leaner,
faster successor to the original libp2p QUIC stack. At the moment iroh is only
available as a Rust crate, so the language choice is not ideological: it is
simply the price of admission for the best transport available.

`ma` has not been independently audited. The cryptographic design is sound,
but treat it as a well-engineered tool under active development, not a
certified security product.

---

## Design principles

- **No backward compatibility.** This is active development. Clean, simple
  code is preferred over compatibility shims for hypothetical users. Remove
  old forms without hesitation when a better design emerges.
- **No local protocol code.** All publish logic, validation, secret-bundle
  handling, config, ACL, and transport are provided by `ma-core`. Local code
  is nothing but glue.
- **Entity lifecycle.** Every entity tracks a `Lifecycle` state:
  `New` → `Running` | `Error`; `Stopped` on graceful shutdown. `New` is set
  on creation. After `init()` returns `:ok` the state becomes `Running`; a
  CBOR `[:error, reason]` reply sets it to `Error` (plugin remains
  dispatchable for debugging). `Stopped` is written to the manifest only on
  clean shutdown. Kinds whose `api` list does not include `init` skip the
  call and start `Running` directly.
- **Plugin evaluators: Extism, kept for its guest ABI.** Each `KindNode`
  carries an `Evaluator` field (default: `Extism`). Only `Extism` is
  implemented; `Native`, `Bash`, and `Lua` are reserved for future use.
  `load()` returns `Err` if asked to load a kind with an unsupported
  evaluator. Extism is not kept for its runtime features (HTTP, vars, and
  manifest registries are unused and its default features are disabled); it
  is kept because its guest ABI and PDK ecosystem let users write their own
  kinds in Rust, Python, Go, JavaScript/TypeScript, C/C++, Zig, Java, and
  other languages. A bespoke ABI would push that work onto plugin authors and
  require this project to maintain its own PDKs.
- **Manifest is the source of truth; ACLs are derivatives.**
  `/grp/owners` (an entry in `manifest.grp`) is the authoritative owners list.
  The in-memory root `AclMap` and stats are derived from it and must be
  updated whenever it changes. Never read the ACL to discover owners — read
  `/grp/owners`.
- **Never fall back to an open ACL.** An empty `AclMap` (no entries) denies
  everyone. Code must never substitute `{"*": ["*"]}` as a fallback for a
  missing ACL. A missing ACL is a configuration error — fail loudly. Deleting
  `/acl` is therefore refused; replace the root ACL with a new CID via
  `/acl: <cid>`.
- **Keys in memory only.** IPNS private key material arriving in a request
  is used once and immediately zeroized. The daemon's own keys live in an
  encrypted `SecretBundle` on disk, decrypted into memory at startup and
  never written out again.
- **Strict input validation.** Every incoming CBOR envelope on
  `/ma/ipfs/0.0.1` is validated by `validate_ipfs_publish_request`: checks
  content-type, DID document proof signature, and that the sender's IPNS
  identity matches the document's DID.
- **Replay protection.** A `ReplayGuard` (sliding 120-second window) is
  applied to `/ma/ipfs/0.0.1` messages before any processing.

---

## Overview

`ma` exposes the obligatory actor inbox plus two optional meta-services over
iroh QUIC on behalf of clients that cannot reach the Kubo RPC API directly
(e.g. the `operator` browser actor):

| Service | Protocol ID | Purpose |
|---------|-------------|---------|
| Inbox (required) | `/ma/inbox/0.0.1` | Actor messages: fragment dispatch, `:ping` → `:pong` |
| IPFS publisher (optional) | `/ma/ipfs/0.0.1` | Receives signed DID-document publish requests and forwards them to Kubo |
| CRUD (optional) | `/ma/crud/0.0.1` | Structured data management (entities, kinds, config, ACL, groups) |

The daemon derives its own `did:ma:` identity at startup, publishes its own DID
document to IPFS/IPNS, and advertises its iroh endpoint ID in that document as
`/iroh/<endpoint-id>/ma/<protocol>/<version>` service strings. Peers resolve the
DID to find the endpoint and connect directly over iroh QUIC; the local status
server is HTTP on loopback only and is not a peer-facing API. The daemon then
enters the main event loop.

---

## Architecture

```
operator (browser WASM) ──iroh QUIC──► /ma/inbox/0.0.1
                                       │
                                       ├─ (unfragmented) → :ping → :pong
                                       └─ #<name>        → actor dispatch
                   ──iroh QUIC──► /ma/crud/0.0.1
                                       │
                                       ├─ /entities/…    → entity management
                                       ├─ /kinds/…       → kind registry
                                       ├─ /config/…      → runtime config
                                       ├─ /acl, /acls/…  → root and named ACLs
                                       └─ /grp/…         → group registry
                   ──iroh QUIC──► /ma/ipfs/0.0.1
                                       │
                                       └─ publish DID document to Kubo/IPNS
```

Entity Wasm plugins are loaded from IPFS at startup.  State is persisted back
to IPFS on graceful shutdown and before a hot reload. Reload saves update the
authoritative manifest state link before the replacement plugin is loaded, so
unchanged actor state survives both the replacement and a later restart.

Plugin `ma_send` and `ma_reply` envelopes cross a bounded, in-memory queue.
They remain fire-and-forget: when the queue is full, the envelope is dropped
and the runtime logs an `ERROR` containing the source fragment and configured
capacity. The queue is not durable across process restarts.

---

## Wire format

**All data exchanged between peers over iroh transport is CBOR. Never JSON.**

| Direction | Format |
|-----------|--------|
| Actor request (atom) | CBOR text string: `:verb` |
| Actor request (with args) | CBOR array: `[":verb", arg1, arg2, …]` |
| Actor reply (success) | CBOR atom `:ok`, or tuple `[":ok", payload]` |
| Actor reply (error) | CBOR atom `:error`, or tuple `[":error", reason]` |
| Entity content in replies | CBOR-encoded `EntityNode` (DAG-CBOR structure, never JSON) |
| IPFS identity-publish request | CBOR-encoded signed envelope (`application/vnd.ma.identity.publish.request`) |
| IPFS store request | CBOR-encoded signed envelope (`application/vnd.ma.ipfs.request`) |

The one exception: the Kubo HTTP RPC API (`/api/v0/…`) speaks JSON internally.
That is a private implementation detail of the `kubo` sub-crate and is never
exposed to peers.

Entity definitions authored in operator use **YAML** as the human-readable format.
YAML is stored to IPFS via `dag_put` (DAG-CBOR), and the resulting CID is the
canonical reference.

---

## Prerequisites

- Rust (latest stable)
- [IPFS Desktop](https://docs.ipfs.tech/install/ipfs-desktop/) running locally
  (it includes Kubo on `http://127.0.0.1:5001`; set `kubo_rpc_url` in config if
  you use another Kubo endpoint)

---

## Building

```sh
cargo build --release
```

Binary: `target/release/ma`.

---

## First-time setup

### 1. Generate config and secret bundle

On the very first start `ma` detects a missing secret bundle and generates a
full headless config automatically — no manual step required. You can also
trigger generation explicitly:

```sh
ma --gen-headless-config
```

Writes four random 32-byte keys (plus a `runtime_ipns` key) encrypted with a
random passphrase to:

| File | Default path |
|------|-------------|
| Config | `$XDG_CONFIG_HOME/ma/ma.yaml` |
| Secret bundle | `$XDG_CONFIG_HOME/ma/ma.bin` |

The passphrase is printed once and also written into `ma.yaml` automatically,
so `ma` can restart without any manual input.  Store it in a password manager
as a backup.  If you prefer not to keep it in the config file, remove the
`secret_bundle_passphrase:` line and supply it via `MA_SECRET_BUNDLE_PASSPHRASE`.

### 2. Minimal runtime (no bootstrap needed)

On first start, if no `root_cid` is found in IPNS and none is given via
`--root-cid`, the daemon automatically publishes a minimal `RuntimeManifest`
to Kubo and uses it as the runtime head. This manifest contains:

- `config.owners` — empty (no owner yet)
- `acl` — absent (deny-all for all incoming transport until claimed)
- `entities`, `kinds`, `i18n` — all empty

The daemon is immediately functional for CRUD operations. To establish
ownership, open Operator from `http://localhost:5003/operator` and log in: it
automatically claims the local runtime. You can also `POST /claim` directly
with `{"owner":"did:ma:…"}`. This updates the live transport ACL so you can
issue CRUD requests.

If claiming remotely is not practical, set owners directly in `config.yaml`
or via `--owner` (repeatable) before starting the daemon:

```yaml
# ~/.config/ma/ma.yaml
owners:
  - did:ma:<your-ipns>
  - did:ma:<another-ipns>
```

```sh
ma --owner did:ma:<your-ipns> --owner did:ma:<another-ipns>
```

Owners listed this way are granted `["*"]` in the live transport ACL at
startup, before any manifest ACL is loaded.

To add a permanent ACL to the manifest:

```
@ma/acl: <cid>   # set an AclMap CID as the root transport-gate ACL
```

### 3. Bootstrap a world manifest (optional)

Run once after Kubo is ready to set up the entity system from a world/profile
bootstrap. For λ-間:

```sh
ma --gen-root-cid ../lambda-ma/dist/lambda-ma.yaml
```

This publishes kind nodes, entity nodes, and the root `RuntimeManifest` as
IPLD DAG-CBOR objects to Kubo, then prints the generated `root_cid` and exits.

Locale files from `i18n/` are embedded in the binary at build time via
`src/i18n.yaml` (generated by `make src/i18n.yaml`). To rebuild the locale
map after editing any `.ftl` file:

```sh
make src/i18n.yaml
make release
```

Recommended runtime model:

- Runtime head CID is read from `root_cid` in `config.yaml` at startup, falling
  back to runtime IPNS if the config key is absent.
- Runtime manifest mutations advance the head in memory without rewriting
  `config.yaml`. The current head is saved after a successful periodic
  republish and during graceful shutdown.
- Publish the current root explicitly with `@runtime#root:publish`, or rely on
  the configured periodic republish interval.
- `--root-cid <cid>` overrides both config and IPNS for the running process.

Warning for `--root-cid`:

- It resets the runtime head; the reset is persisted at the next successful
  periodic republish or graceful shutdown.
- If you pass the wrong CID, retrieve the previous CID from runtime logs and restart with that value.

On subsequent starts, the daemon restores runtime head from `config.yaml`, with
IPNS as a fallback.

#### `bootstrap.yaml` format

```yaml
runtime:
  # Named group registry: name → flat DID list, published to IPFS.
  # Referenced from any AclMap as principal `+<name>`.
  grp:
    owners:
      - did:ma:<your-ipns>

  # Kinds: flat map from full protocol ID to kind descriptor.
  kinds:
    /ma/stateless/ping/0.0.1:
      type: extism             # extism | native | bash | lua
      cid: {"/": "bafkrei…"}   # shared Wasm binary (optional)
      host_functions:
        - ma_send
      attributes:
        wasi: false
        stateful: false
    /ma/stateful/python/0.0.1:
      type: extism
      attributes:
        wasi: true
        stateful: true
      host_functions:
        - ma_reply
        - ma_send
        - ma_set_state

  # Entities: bare name → inline descriptor or pre-published EntityNode CID.
  entities:
    ping:
      kind: /ma/stateless/ping/0.0.1
      behaviour: {"/": "bafkrei…"}   # entity behaviour / own Wasm binary
      acl: ""                        # "" = deny-all; name an entry from acls:
    fortune: bafyreid…               # pre-published EntityNode CID
```

---

## Running

```sh
ma
# or with a custom local status bind address
ma --status-bind 127.0.0.1:5004
```

---

## CLI flags

| Flag | Default | Description |
|------|---------|-------------|
| `--config <PATH>` | XDG default | Config file to load. `MA_CONFIG` env is equivalent. |
| `--gen-root-cid <YAML>` | — | Publish bootstrap manifest to IPFS, print `root_cid`, then exit |
| `--gen-kinds-cid <YAML>` | — | Publish only `runtime.kinds` from bootstrap YAML to IPFS, print the kinds CID, then exit |
| `--bootstrap <YAML>` | — | Publish a bootstrap manifest and start the daemon from the resulting root CID |
| `--root-cid <CID>` | — | WARNING: resets runtime head for this process; recover prior CID from logs if mistaken |
| `--kinds-cid <CID>` | — | Apply a kinds-tree CID over the selected runtime head without replacing entities or entity state |
| `--owner <DID>` | — | DID(s) of the runtime owner(s); repeat for multiple; falls back to `owners:` in config |
| `--poll-ms <MS>` | `100` | Service poll interval. Overrides `poll_ms:` in config.yaml. |
| `--i18n <LANG>` | — | Log language (e.g. `nb`, `en`). Also `MA_I18N` env var. Falls back to `i18n:` in config or `nb`. |
| `--status-bind <ADDR>` | `127.0.0.1:5003` | Status HTTP server bind address. Overrides `status_bind:` in config.yaml. |
| `--gen-headless-config` | — | Generate config + bundle, then exit |
| `--slug <SLUG>` | `ma` | Config/bundle slug (also `MA_SLUG` env). Overrides `slug:` in `ma.yaml`; YAML cannot choose its own file — see [Configuration keys](#configuration-keys-mayaml). |

---

## Startup sequence

1. Parse CLI, load config.
2. If `--gen-headless-config`: write config + bundle (including `runtime_ipns` key), exit.
3. If secret bundle is missing: auto-generate headless config and continue.
4. If `--gen-root-cid <yaml>`: wait for Kubo, publish IPLD manifest, print `root_cid`, exit.
5. If `--gen-kinds-cid <yaml>`: wait for Kubo, publish only `runtime.kinds`, print the kinds CID, exit.
6. Load ACL (deny-all until manifest is loaded later).
7. Load `SecretBundle`.
8. Create iroh QUIC endpoint, register the inbox service (plus the IPFS publisher and CRUD if enabled).
9. Build own DID document, spawn background publish to IPNS.
10. Wait for Kubo readiness (10 attempts).
11. Resolve `root_cid` from `--root-cid` CLI or runtime IPNS. If none found, publish a
    minimal empty `RuntimeManifest` to Kubo and use that CID as the runtime head.
12. If `--kinds-cid <cid>` is present, require an existing runtime head, read
  that CID as a `KindTree` overlay, apply it additively to the selected
  manifest, and publish a new runtime head whose `entities` links are
  preserved. If no head can be selected from CLI, bootstrap, config, or runtime
  IPNS, startup fails instead of creating an empty minimal manifest.
13. Fetch locale from `RuntimeManifest.config.i18n`; fall back to embedded FTL if unavailable.
14. Load Wasm entity plugins from IPFS manifest.
15. Start `#scheduler` native actor.
16. Load named ACLs into cache from manifest; replace transport-gate ACL from manifest ACL.
17. Resolve owners from CLI `--owner` and `config.extra.owners`; seed live ACL.
18. Start status HTTP server.
19. Main event loop: drain inbox, IPFS, and CRUD queues every `poll_ms`.
20. On `Ctrl-C`: save entity states to IPFS, update manifest CID in config, close endpoint.

---

## Entity / plugin system

### Concept

All entities are created and managed via CRUD messages to the runtime.
Entity behaviour lives in Wasm blobs stored on IPFS.

### IPLD schema (DAG-CBOR on Kubo)

```
RuntimeManifest { acl: CID?, acls: {name→CID}, protocol, kinds: {protocol→CID}, entities: {name→CID}, i18n: {lang→CID}, grp: {name→CID}, config }
KindNode        { protocol, cid?, type, behaviour?, host_functions, attributes, extends? }
EntityNode      { kind, behaviour: {"/":CID}?, acl, state: {"/":CID}?, parent?, label?, attributes, init? }
```

### Routed virtual members (`routing` attribute)

A kind or entity may declare an optional routing prefix in its attributes:

```yaml
attributes:
  routing: gold-
```

The entity's own `routing` attribute overrides the kind's. The prefix must be a
non-empty string containing no `#`, `/` or whitespace; invalid routing
attributes are rejected on kind/entity CRUD upsert and kind overlays, and
invalid entity routes are logged at startup. Duplicate prefixes are also
logged at startup; resolution breaks ties deterministically by entity name.

Dispatch for a fragment resolves in this order:

- exact `entities[fragment]`;
- longest matching `routing` prefix (ties broken by entity name);
- otherwise unknown entity.

An entity with a routing prefix is a **host** for virtual members. Messages to
`did:ma:<runtime>#<prefix><id>` are delivered to the host with `msg.to` intact;
the host's `on_message` branches on that target. Members have no `EntityNode`,
worker thread or mailbox — they are records in the host's own state, and the
host's state persistence and ACL apply to them.

A host may send or reply as a member by setting the optional `sender` field on
`SendEnvelope` (`ma_send`) or `ReplyRequest` (`ma_reply`) to the bare member
fragment, for example `gold-123`. The runtime accepts it only when the fragment
is the plugin's own fragment or resolves to the plugin's routing prefix;
otherwise the envelope is dropped. The message is signed and attributed as
`did:ma:<runtime>#gold-123`. Because signing uses the host entity, a routed
virtual member cannot claim its own COSE issuer: the host's `#sign` key signs.

Scheduled dispatch resolves a routed target to the owning host while keeping
the target fragment in `msg.to`. Correlated replies to `#scheduler` are treated
as acknowledgements and logged on error, never as schedule registrations.

### Per-entity HTTP allowlist (`allowed_hosts` attribute)

An entity may declare the host allowlist for Extism's built-in HTTP client in
its own attributes:

```yaml
attributes:
  allowed_hosts:
    - api.example.com
    - "*.internal.test"
```

The attribute is **entity-only**; kind attributes are never merged, because
kind attributes are shared across instances and kind upsert is only `CAP_CRUD`
gated. Entries must be bare host names or Extism glob patterns: trimmed and
lower-case-normalised, deduplicated in order, and limited to ASCII
alphanumerics plus `.`, `-`, `_`, and `*`. Empty entries, whitespace, the bare
wildcard `"*"`, URLs, ports, paths, queries, fragments, and userinfo are
rejected at entity CRUD upsert and plugin load. An absent or empty list denies
all HTTP access (`Manifest.allowed_hosts` stays `None`).

Extism matches `allowed_hosts` against `url::Url::host_str()` only (host, no
scheme or port) using its `http` Cargo feature; there is no custom `ma_http`
host function. Native entities are unaffected.

### Management CRUD — path protocol

Send a CBOR `application/vnd.ma.crud.request` message to the **bare** runtime
DID (`did:ma:<runtime>`, no fragment) on `/ma/crud/0.0.1`. The payload is a 1-
or 2-element CBOR array: a path and an optional value.

```cbor
GET:    ["/entities/ping"]
SET:    ["/entities/ping", "<cid-or-value>"]
DELETE: ["/entities/ping", ""]
```

Paths begin with `/`. The first segment selects the namespace:

| Namespace | Purpose |
|-----------|---------|
| `/entities` | Entity registry and entity nodes |
| `/kinds` | Kind (protocol) registry |
| `/config` | Runtime manifest config and daemon config |
| `/acl` | Root transport-gate ACL by CID |
| `/acls` | Named ACL library by CID |
| `/grp` | Named group registry by CID |

An unknown first segment is treated as a config key path, so `/name` behaves
like `/config/name`.

#### Entities

| Path | GET | SET | DELETE |
|------|-----|-----|--------|
| `/entities` | List all entity names | — | refused |
| `/entities/<name>` | Get `EntityNode` | Create/update entity by CID | Delete entity |
| `/entities/<name>/acl` | Get ACL name | Set ACL name | Clear ACL name |
| `/entities/<name>/<field>` | Get a leaf field | — | — |

Deleting an entity delivers `:shutdown` while the entity's routing host is
still registered, terminates its worker, waits briefly for queued plugin
envelopes to drain, then removes the manifest entry. Pending entity state is
discarded; the shutdown hook exists so an entity can announce cleanup messages
(for example faucet item departures) before it disappears.

#### Kinds

| Path | GET | SET | DELETE |
|------|-----|-----|--------|
| `/kinds` | List protocol IDs | Apply a `KindTree` overlay CID | refused |
| `/kinds/<protocol>` | Get `KindNode` (YAML) | Set kind by CID | Remove kind |

`<protocol>` carries its slashes without the leading one, e.g.
`/kinds/ma/avatar/0.0.1` addresses `/ma/avatar/0.0.1`.

#### Config

| Path | GET | SET | DELETE |
|------|-----|-----|--------|
| `/config` | Get merged runtime + daemon config | — | refused |
| `/config/<key>` | Get value | Set value | Delete key |

Protected keys (`slug`, secret material, `config_path`, `global_key`) are
rejected on every operation.

#### ACLs and groups

| Path | GET | SET | DELETE |
|------|-----|-----|--------|
| `/acl` | Root ACL CID (empty when unset) | Set root ACL by CID | refused |
| `/acls` | List named ACLs | — | — |
| `/acls/<name>` | Get named ACL CID | Set named ACL by CID | Delete named ACL |
| `/grp` | List group names | — | — |
| `/grp/<name>` | Get group CID | Set group by CID | Delete group (`owners` refused) |

`/acl` is the root transport-gate ACL. Deleting it is refused, and a missing
ACL is deny-all — never an open fallback. `/grp/owners` may be set to an empty
list, but the entry itself can never be deleted.

#### Inbox liveness

Send a bare CBOR text atom to the runtime DID on `/ma/inbox/0.0.1`:

| Verb | Reply |
|------|-------|
| `:ping` | `:pong` |

`:ping` is the only unfragmented verb. `:name` and `:description` are no longer
read from the inbox; use `/config/name` and `/config/description` on the CRUD
service instead.

#### From operator terminal

Operator commands use the same slash paths the runtime receives.

```
# list entities
@sky/entities

# get entity
@sky/entities/ping

# create / update entity (CID is the EntityNode dag-cbor CID)
@sky/entities/ping: bafyreiXXXXXXXX

# delete entity
@sky/entities/ping:

# set a kind
@sky/kinds/ma/avatar/0.0.1: bafyreiYYYYYYYY

# set a config key
@sky/config/i18n: nb

# set runtime name/description
@sky/config/name: "間trix"
@sky/config/description: "A 間 runtime with a lazy owner."
```

### Plugin ABI

Each Wasm plugin must export:

| Export | Description |
|--------|-------------|
| `init(state: Bytes)` | Called at load with persisted state (empty bytes on first load) |
| `on_message(PluginInput JSON) → PluginOutput JSON` | Handle an incoming actor message |
| `get_state() → Bytes` | Return current state for IPFS persistence |

**`PluginInput`:**
```json
{
  "msg": {
    "id": "…", "from": "did:ma:…", "to": "did:ma:…#name",
    "created_at": 1234567890123456789,
    "expires": 1234567890,
    "reply_to": null,
    "content_type": "application/cbor",
    "content": [/* bytes */]
  },
  "ctx": { "self": "did:ma:…#name", "owner": "did:ma:…" }
}
```

**`PluginOutput`:**
```json
{ "reply": { "content_type": "application/json", "content": [/* bytes */] } }
```
`"reply": null` for no reply.

### Entity lifecycle states

| State | Meaning |
|-------|---------|
| `New` | Just created; `init()` has not yet been called |
| `Running` | `init()` returned `:ok`, or kind has no `init` in its API |
| `Error` | `init()` or a dispatch returned `[:error, reason]`; still dispatchable for debugging |
| `Stopped` | Written to manifest on clean shutdown only |

---

## `#scheduler` — native schedule actor

`#scheduler` is a compiled-in native actor (not Wasm). Plugins register timed
dispatches by sending a CBOR array to `did:ma:<runtime>#scheduler`.

The scheduler also accepts two introspection verbs: `:help`, a short text
summary of the supported schedule types and wire format, and `:list`, which
returns registered schedules as structured data.

Schedules are **not persisted** — they must be re-registered on each startup,
typically from a plugin's `:start` handler.

### Wire format

Four required elements; optional extra args at position 5+:

```
[name, ":cron",     spec_str,     verb_or_array, extra_args…]
[name, ":interval", duration_str, verb_or_array, extra_args…]
[name, ":at",       timestamp_secs, verb_or_array, extra_args…]
[name, ":in",       duration_str, verb_or_array, extra_args…]
[name, ":random",   max_secs_int, verb_or_array, extra_args…]
```

| Field | Type | Description |
|-------|------|-------------|
| name | text | caller-defined deterministic schedule name |
| type | CBOR text atom | `:cron`, `:interval`, `:at`, `:in`, or `:random` |
| spec | text / integer | cron string, duration string, Unix epoch seconds timestamp, or max_secs integer |
| verb_or_array | text atom or array | `":verb"` or `[":verb", arg1, …]` |
| extra_args… | any CBOR | optional positional args appended after the verb |

Dispatch target is always the caller (`msg.from`). Schedules are keyed by
`(msg.from, name)`, so re-registering the same name overwrites the previous
definition for that caller.

Overwrite is strict latest-wins: callbacks from superseded definitions MUST NOT
dispatch and MUST NOT self-reschedule.

### Schedule types

| Type | Spec | Behaviour |
|------|------|----------|
| `:cron` | 6-field cron string `"sec min hour day month weekday"` | Fires on schedule indefinitely |
| `:interval` | Human duration: `"1h"`, `"30m"`, `"5s"`, `"2d12h"` | Fires every N seconds indefinitely |
| `:at` | Unix timestamp in seconds (integer) | Fires once at the given time |
| `:in` | Human duration: `"1h"`, `"30m"`, `"5s"`, `"2d12h"` | Fires once after the delay |
| `:random` | Max seconds (integer) | Fires after 1–N random seconds, then self-reschedules |

### Introspection verbs

| Verb | Reply |
|------|-------|
| `:help` | Text summary of the wire format, types, and ownership rules |
| `:list` | `[":ok", [<schedule-map>, …]]` |

`:list` accepts the bare atom `:list` or the singleton array `[:list]`. Each
map has the text keys `name`, `owner`, `type`, `spec`, and `call` (a verb atom,
or `[verb, args…]` when extra args were supplied). Results are sorted by
`owner`, then `name`; an empty registry replies `[":ok", []]`. Only live
in-memory jobs appear — a registration still in flight is not listed.

`:list` is restricted to runtime owners by the scheduler ACL: grant it only
to the `+owners` group, which resolves against `/grp/owners`. A caller outside
that group is denied like any other ACL miss.

### Examples

```cbor
; Fire :tick on myentity every minute
["tick", ":cron", "0 * * * * *", ":tick"]

; Fire [:grow, "small plant+=1"] on garden every 30 minutes
["grow", ":interval", "30m", ":grow", "small plant+=1"]

; Same, using array form for verb+args
["grow", ":interval", "30m", [":grow", "small plant+=1"]]

; One-shot at a specific Unix timestamp (seconds)
["wake-once", ":at", 1748700000, ":wake"]

; Random re-trigger within 5 minutes
["scratch", ":random", 300, ":scratch"]

; Overwrite by reusing same name for same sender
["scratch", ":random", 30, ":scratch"]
```

### ACL

Scheduled dispatch **bypasses all ACL checks**. The runtime is the trusted
caller. A typical scheduler ACL exposes `:help` publicly, keeps schedule
registration local-only, and restricts listing to owners:

```yaml
scheduler:
  "*": [":help"]
  "#": [":cron", ":interval", ":at", ":in", ":random"]
  "+owners": [":list"]
```

This allows foreign DIDs to ask `#scheduler:help` directly without letting
them register schedules, or list them, on that runtime. `:list` is granted
only to the owner group, so the restriction tracks `/grp/owners` without a
hardcoded check.

Capability strings are verb atoms and keep their leading colon: write
`":list"`, never `"list"`, or the ACL entry matches no verb and the caller
is denied. From Operator, `@<runtime>/acls/scheduler` returns the ACL's CID
and `@<runtime>/acls/scheduler: <cidv1>` replaces it; the `:` setter marker
must be the final character of the path, so
`@runtime/acls/scheduler:list` is a GET for an ACL literally named
`scheduler:list`.

---

## ACL

Capabilities are plain strings in YAML sequences. The root transport-gate ACL
is published to IPFS and linked from `manifest.acl`; there is no ACL file on
disk and no `--acl-file` flag. A manifest with no ACL is deny-all — the runtime
never substitutes an open ACL.

```yaml
acl:
  "+owners": ["*"]           # the /grp/owners list gets everything
  "*": [ipfs, identity-publish]  # everyone: IPFS store + DID publish
  "did:ma:alice": [crud, ipfs, identity-publish]
  "did:ma:bob": [ipfs]        # bob: IPFS store only
  "did:ma:eve":               # null = explicit deny
```

Owners resolved from `/grp/owners`, `--owner`, or `config.owners` bypass the
root transport gate and the CRUD gate, so they can never lock themselves out.

Built-in capabilities:

| Capability | Required by |
|------------|-------------|
| `crud` | `/ma/crud/0.0.1` |
| `ipfs` | `/ma/ipfs/0.0.1` generic content storage |
| `identity-publish` | `/ma/ipfs/0.0.1` DID-document publishing |
| `"*"` | Wildcard — grants all capabilities when used in an Allow set |
| `create` / `update` / `delete` | Combined with `entities`, `kinds`, and similar names for entity/kind management |
| arbitrary verb atoms | Per-entity ACLs: `":help"`, `":cron"`, etc. |

The actor inbox (`/ma/inbox/0.0.1`) is not gated by a transport capability.
Per-entity verb ACLs are enforced by the receiving entity instead, using the
`EntityNode.acl` name resolved through `/acls/<name>`.

Rules: deny always wins; direct match wins over wildcard; fragment stripped
from DID-URLs before lookup; empty or missing ACLs are fail-closed.

### Group resolution

ACL entries can reference a named group registry entry via the flat
`+<name>` syntax — no nested path, no `#fragment`:

```yaml
acl:
  "+admins": ["*"]     # anyone listed in /grp/admins gets all capabilities
  "+owners": ["*"]     # anyone listed in /grp/owners (real, not cosmetic)
  "did:ma:eve":        # explicit deny overrides group membership
```

`<name>` is looked up directly in `manifest.grp` (CRUD-addressed as
`/grp/<name>`), an IPLD link to a plain `Vec<String>` of member DIDs.
Resolution is a synchronous, in-memory cache lookup (`GroupCache`) — no
actor dispatch, no async message round-trip. `"owners"` is one ordinary entry
in `grp`, resolved exactly like any other group; it is protected only
against deletion (may be set to an empty list, but the entry itself can
never be removed via CRUD), never resolved specially.

---

## Status web server

| Endpoint | Content-Type | Description |
|----------|-------------|-------------|
| `GET /` | `text/html` | Human-friendly page |
| `GET /status.json` | `application/json` | Machine-readable status |
| `GET /bootstrap.yaml` | `text/yaml` | Bootstrap template for this runtime |
| `GET /operator` | `text/html` | Redirects to `/operator/` |
| `GET /operator/` | `text/html` | Local Operator app served from the configured `/config/operator` IPFS/IPNS source |
| `GET /operator/*path` | varies | Local Operator assets proxied from IPFS |
| `POST /claim` | — | Claim ownership: body `{"owner":"did:ma:…"}` |

For a first local setup, start IPFS Desktop, start `ma`, then visit
`http://localhost:5003/operator`. This is the recommended path because the browser
app is loaded through the runtime's local-only status server instead of a remote
web origin. The default `/config/operator` value is still an IPNS name controlled by
the ma maintainer. It is bootstrap help, not a trust root. Operators should
publish Operator under their own IPNS key and set `/config/operator` to that
`/ipns/<key-id>` path. The status page displays a warning while the default
source remains active.

### CORS policy (default-deny except allowlist)

Status endpoints are served with a CORS allowlist (not `*`).

Default allowed origins:

- `http://localhost:8000`
- `http://127.0.0.1:8000`
- `https://operator.bahner.com`

Override in config extra as either a YAML list or comma-separated string:

```yaml
status_cors_allowed_origins:
  - http://localhost:8000
  - http://127.0.0.1:8000
  - https://operator.bahner.com
```

### `status.json`

```json
{
  "did": "did:ma:<ipns>",
  "ipns": "/ipns/<ipns>",
  "config_path": "/home/user/.config/ma/ma.yaml",
  "endpoint_id": "<iroh-id>",
  "uptime_secs": 42,
  "ipfs_publisher": true,
  "ipfs_requests": 0,
  "started_at": 1234567890,
  "entity_names": ["greeter", "counter"],
  "runtime": {"/": "bafyreiXXXX"},
  "operator": {"source": "/ipns/…", "path": "/operator/"},
  "process": {
    "pid": 1234,
    "threads": 12,
    "open_fds": 48,
    "memory": {
      "vm_peak_kib": 0,
      "vm_size_kib": 0,
      "vm_rss_kib": 0,
      "vm_data_kib": 0
    }
  }
}
```

---

## Runtime tuning keys (config extra)

These keys are safe/anonymous operational settings and are also mirrored into
the runtime manifest `config` node.

```yaml
did_resolver_positive_ttl_secs: 60
did_resolver_negative_ttl_secs: 10
did_refresh_interval_secs: 86400
outbox_backoff_attempts: 30
did_resolve_attempts: 5
did_resolve_attempt_timeout_secs: 60
wasm_reload_shutdown_timeout_ms: 250

did_document_publishing_interval_secs: 3600
did_publish_cache_warm_secs: 3600
did_document_publishing_timeout_secs: 120
did_document_publishing_lifetime_hours: 8760

ipns_publish_lifetime_hours: 8760
ipns_publish_timeout_secs: 120
ipns_publish_allow_offline: true
ipns_publish_resolve: false

status_cors_allowed_origins:
  - http://localhost:8000
  - http://127.0.0.1:8000
  - https://operator.bahner.com
```

### IPNS safety notes

- Keep `ipns_secret_key` private and encrypted in `SecretBundle`.
- Prefer `ipns_publish_resolve: false` and explicit republish intervals to
  reduce publish-time dependency on network resolution.
- Use bounded timeouts for publish operations. `did_document_publishing_timeout_secs`
  is the outer task budget; `ipns_publish_timeout_secs` is the Kubo
  `name/publish` request budget used by the shared IPNS publish helper.
- DID outbox resolution uses `did_resolve_attempts` raced attempts. Each
  attempt has its own `did_resolve_attempt_timeout_secs` budget.
- Runtime manifest changes advance the local root CID immediately. The current
  root CID is advertised through runtime IPNS on the periodic interval above and
  when an owner sends `:publish` to `#root`; clean shutdown also attempts one
  final runtime IPNS publish.

---

## Configuration keys (`ma.yaml`)

### `slug`

The config file is selected before YAML is loaded: `--config` wins, then
`--slug` / `MA_SLUG`, then the default slug. Once that file is loaded, its
optional `slug:` sets the effective runtime slug for bundle, log, Kubo alias,
and other slug-derived defaults. CLI/environment slug overrides YAML.

Therefore `ma --config /tmp/testing.yaml` with `slug: testing` loads exactly
`/tmp/testing.yaml` while using `testing` as the runtime slug. A YAML slug can
never select or redirect its own config file.

### Protected keys

These keys are never readable or writable via `/config/<key>` CRUD:

| Key | Reason |
|-----|--------|
| `slug` | Changes runtime identity/default paths; set in config.yaml or before startup, never through CRUD |
| `secret_bundle` | Key material path — must not leak |
| `secret_bundle_passphrase` | Secret — must never be exposed |
| `config_path` | Internal path — not user-settable |
| `global_key` | Daemon-local break-glass key — set only in `config.yaml` |
| any key starting with `secret` | Blanket guard for future secret fields |

### Daemon config keys

Readable and writable via `/config/<key>` CRUD. Changes take effect immediately
in memory and are saved to `config.yaml`:

| Key | Type | Description |
|-----|------|-------------|
| `root_cid` | string | Runtime manifest head CID; read at startup and updated whenever the head changes |
| `kubo_rpc_url` | string | Kubo RPC URL (default `http://127.0.0.1:5001`) |
| `kubo_key_alias` | string | IPNS key alias in Kubo |
| `log_level` | string | Log level for the log file |
| `log_level_stdout` | string | Log level for stdout |
| `log_file` | string or null | Path to log file |
| `ipv6_enable` | bool | Enable IPv6 on the iroh endpoint |
| `did_resolver_positive_ttl_secs` | u64 | Legacy — no longer consulted; DID documents are cached in-process (see `did_refresh_interval_secs`) |
| `did_resolver_negative_ttl_secs` | u64 | Legacy — no longer consulted; failed resolutions are not cached |
| `did_refresh_interval_secs` | non-negative integer | Interval for checking runtime-cached DID documents against IPFS (default `86400`). A nonzero value runs an immediate sweep at startup; `0` disables background refresh. Runtime changes reschedule immediately, and re-enabling runs an immediate sweep. Resolver results replace cached documents only when `updatedAt` is newer. |
| `outbox_backoff_attempts` | positive integer | Maximum Fibonacci backoff steps for an unreachable `(DID, protocol)` outbox (default `30`). Delays are Fibonacci seconds (`1, 1, 2, 3, ...`) and remain at the final step until the peer contacts this runtime or an outbox connection succeeds. |
| `wasm_reload_shutdown_timeout_ms` | u64 | Short per-actor budget for reload-time `:shutdown` state flush before the replacement proceeds (default `250`) |

### Startup-only config keys

These deployment-local settings are read when the runtime starts and take
effect after restart. CLI values override YAML values; invalid YAML prevents
startup rather than silently falling back to a default.

| Key | Type | Default | Description |
|-----|------|---------|-------------|
| `poll_ms` | positive integer | `100` | Event-loop poll interval in milliseconds. |
| `status_bind` | socket address | `127.0.0.1:5003` | Status HTTP server bind address, for example `127.0.0.1:5003`. Keep the default local-only unless a controlled deployment requires otherwise. |
| `ipfs_publisher` | bool | `true` | Register `/ma/ipfs/0.0.1`. |
| `crud_service` | bool | `true` | Register `/ma/crud/0.0.1`. |
| `owners` | list | — | Owner DIDs merged into `/grp/owners` at startup. |
| `relay_urls` | string or list | — | Extra iroh relay URLs, appended to iroh's default relay map. |

`relay_urls` extends rather than replaces the default relay map, so the n0
relays remain available as automatic fallbacks when a self-hosted relay is
down or degraded. iroh probes every configured relay and selects the
lowest-latency healthy one as its home relay; there is no explicit priority
ordering. Host a custom relay close to the runtime if it must be preferred
over the n0 relays. A relay that answers but rate-limits the endpoint is not
treated as failed: iroh logs the throttling notice and keeps using that relay
until it stops working.

### Manifest config keys

Stored in the IPFS DAG (`manifest.config`), not in `config.yaml`. These
persist across restarts because they live in IPFS.

| Key | Type | Description |
|-----|------|-------------|
| `root` | string | Default root entity DID-URL, e.g. `did:ma:<runtime>#root`. |
| `operator` | string | Operator source path, e.g. `/ipns/<key-id>`. |
| `name` | string | Runtime display name (default `間trix`). |
| `description` | string | Runtime description text (default `A 間 runtime with a lazy owner.`). |
| `i18n` | string | Active language BCP-47 tag (e.g. `nb`, `zh-Hans`). Setting `/config/i18n` via CRUD reloads translations immediately. |
| `i18n_cid` | string | IPFS CID of the compiled locale DAG-CBOR node (set by `make src/i18n.yaml`) |
| `plugin_envelope_queue_capacity` | positive integer | Capacity of the global in-memory plugin envelope queue (default `1024`). Missing values are materialised in the manifest at startup. Changes take effect after restarting the runtime. |
| other | any | Free-form runtime metadata |

The runtime does not own a `start` config key or an `entrance` value; lambda-ma's
`#root` derives its entrance from its own `start` entity prop, seeded by the
lambda-ma bootstrap template.

Runtime-owned IPNS keys use deterministic Kubo aliases with the local runtime
slug so multiple local runtimes can share one Kubo daemon. The runtime DID
document uses `ma-runtime-<slug>-<hash>`; the internal `runtime_ipns` manifest
root uses `ma-runtime-<slug>-runtime-<hash>`.

---

## Internationalisation

Log and status messages are translated using a lightweight subset of
[Fluent](https://projectfluent.org/) (FTL): `key = value` lines only. No
attributes, selectors, or `{ $var }` substitutions — all runtime log strings
are plain declarative messages.

FTL files live in `i18n/`. They are compiled into the binary at build time via
`make src/i18n.yaml`. The active language is read from
`RuntimeManifest.config.i18n` at startup; if absent, falls back to `nb`.

### Changing the runtime language

```
# from the operator terminal (takes effect immediately, persists to manifest):
@ma/config/i18n: nb

# or via CLI flag / env var (current process only):
ma --i18n nb
MA_I18N=nb ma
```

### FTL file conventions

- `i18n/en.ftl` is the **canonical source** — it defines every key.
- All other `i18n/*.ftl` files mirror the same key set with translated values.
- Technical terms are kept verbatim: DID, IPFS, IPNS, ACL, iroh, CID,
  `#root`, `/ma/inbox/0.0.1`, `/ma/ipfs/0.0.1`, `:ping`, `:pong`, Bootstrap,
  Plugin, manifest.
- Missing keys fall back to the key name string.
- **Never copy English text into non-English locale files.** Translate
  properly or leave the key absent — silently pasting English values into a
  non-English file misleads users.
- Every `i18n/*.ftl` file **must** contain a `lang-name` key whose value is
  the language's own name for itself (autonym), e.g. `lang-name = Norsk bokmål`.

### Adding a new language

1. Create `i18n/<code>.ftl` with all keys from `i18n/en.ftl` translated,
   including `lang-name = <autonym>`.
2. Rebuild (`make src/i18n.yaml && make release`). `build.rs` scans
   `i18n/*.ftl` and regenerates `BUNDLED_LANGS` automatically — no manual
   code change required.

### BCP-47 private-use and special language tags

| Code | Language | Notes |
|------|----------|-------|
| `art-x-lyaric` | Dread Talk (Rasta) | BCP-47 private-use tag for Lyaric / Rastafarian Iyaric dialect |
| `qbc` | Belter Creole | The conlang from *The Expanse*; ISO 639-3 code `qbc` |

Tags containing `-x-` are passed through verbatim. Use the full tag as both
the filename stem and the entry in `BUNDLED_LANGS`.

---

## Security notes

- **IPNS keys are zero-use.** The sender's IPNS private key carried in each
  `/ma/ipfs/0.0.1` request is used once for the Kubo publish call and
  immediately zeroized.
- **DID document pinning keeps only the newest CID, best-effort.** Incoming
  DID-document publish requests try to move the local pin from the old resolved
  CID to the newly published CID, but pin cleanup failures do not fail the
  publish. When remote pinning is configured, documents published by a current
  `/grp/owners` member are also mirrored through Kubo's configured remote
  pinning service. Their pin name is
  `ma-agent-<first-16-hex-of-blake3(owner-IPNS)>-YYYY-MM-DD`, the same short
  identity digest used for the agent's Kubo IPNS key alias. Managed names carry
  the UTC date, giving one backup per day; within a day each republish replaces
  the earlier pin under that same name instead of accumulating duplicates.
  Previous days' names are left alone as backups. Replacement is awaited: after
  confirming the fresh pin is visible the runtime removes every other record
  belonging to that managed name (the old CID and the `<name>~new` form).
  Nothing is removed until the fresh pin is listed; an add that has not surfaced
  yet leaves the previous pin in place and cleanup retries on the next
  publication. Removal is name-scoped, so a sibling managed pin (root, DID,
  owner document) that happens to hold the same CID is preserved. Remote pin
  failures and old-pin cleanup failures do not fail the publish. Non-owner DID
  documents and generic IPFS store requests are not directly remote-pinned.
- **Replay protection** via a 120-second sliding window on `/ma/ipfs/0.0.1`.
- **Input validation** via `validate_ipfs_publish_request` (ma-core): checks
  content-type, DID document proof, sender identity match.
- **Wasm sandboxing** via extism/Wasmtime.
- **No auto-execution** of arbitrary CIDs — plugins load only from
  `behaviour_cid` values in the signed IPLD manifest.
- Config and bundle files are created with mode `0600`.

---

## Makefile

```sh
make build          # cargo build
make release        # cargo build --release
make check          # cargo check
make run            # run the daemon
make src/i18n.yaml  # publish i18n/*.ftl to IPFS and embed CIDs into the binary
make install        # install binary to $PREFIX/bin (default ~/.local/bin)
```
