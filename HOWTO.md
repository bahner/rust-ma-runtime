# How to run your own 間 runtime

This guide walks you through everything from a blank machine to a running
personal `ma` runtime with your own entities, reachable by others over the
peer-to-peer network.

---

## What you are setting up

`ma` is a personal daemon that gives you a permanent
[`did:ma:` identity](https://github.com/bahner/ma-spec) on the decentralised
web.  It acts as a bridge between browser-based actors (operator) and IPFS, and
hosts your own Wasm plugins — entities — that anyone with your DID can call.

The system has three moving parts:

| Component | What it does |
|-----------|-------------|
| **IPFS Desktop** (Kubo) | Content-addressed storage; your DID document and all entity state live here |
| **`ma`** | The runtime daemon; derives your DID, hosts plugins, handles messages |
| **operator** | Browser-based actor terminal; how you talk to `ma` and to others |

---

## Step 1 — Install IPFS Desktop

IPFS Desktop bundles Kubo and a system-tray GUI. Download it from:

**<https://docs.ipfs.tech/install/ipfs-desktop/>**

Install and launch it.  The tray icon will show a spinning animation while
it connects to the network, then settle to a steady icon once ready.

### Windows firewall prompt

On Windows, the first time Kubo starts you will get a Windows Defender
Firewall dialog asking whether to allow network access.  **Allow it** —
both private and public networks if you want full connectivity.

The daemon only binds to `127.0.0.1:5001` for its RPC API, so the only
practical network exposure is the libp2p swarm port (default 4001) which
is outbound-initiated and encrypted.  Running this on your own laptop or
desktop carries no meaningful risk.

---

## Step 2 — Install `ma`

Download the latest release binary for your platform from:

**<https://github.com/ma-dojo/rust-ma-runtime/releases>**

**Windows:** download `ma.exe`, place it anywhere (e.g. your Desktop or
`C:\Users\<you>\bin\`), and double-click it.  A terminal window opens and
`ma` starts.  No further setup is required.

**Linux (Ubuntu / Debian):** download the `ma` binary, make it executable,
and move it onto your `PATH`:

```sh
chmod +x ma
mv ma ~/.local/bin/
```

To build a Debian package from a source checkout, install the package build
dependencies and run:

```sh
make deb
```

Install the resulting `../ma_*.deb`. The package creates and enables
`ma.service`, which runs as the dedicated `ma` system user. Its configuration
and encrypted key bundle live in `/etc/ma`; logs are written to
`/var/log/ma/ma.log` and rotated weekly. Use `systemctl status ma` and
`journalctl -u ma` to inspect the service.

`make deb` uses the active Rust toolchain and skips only Debian's package
database check. This supports a current Rust toolchain installed outside APT;
the package metadata still declares the dependencies required by a standard
Debian build environment. It reuses existing Cargo artefacts; `make clean`
performs an explicit clean build reset.

Set `DEBFULLNAME` and `DEBEMAIL` before building to set the generated package
change metadata, for example `DEBFULLNAME='Ada Example' DEBEMAIL=ada@example.org
make deb`.

`make deb` signs the generated Debian files using the default GPG signing key.
Set `DEBSIGN_KEYID` to a key fingerprint when a specific signing key is needed.

**macOS:** same as Linux.  You may need to right-click → Open the first time
to bypass the Gatekeeper quarantine warning.

Or build from source (requires Rust stable):

```sh
cargo install --git https://github.com/ma-dojo/rust-ma-runtime ma
```

---

## Step 3 — First start

**Windows:** double-click `ma.exe`.  A terminal window opens and the daemon
starts immediately.

**Linux / macOS:** run it from a terminal:

```sh
ma
```

On first start `ma` detects that no identity exists yet and automatically
generates a complete configuration — a fresh `did:ma:` identity, four
32-byte cryptographic keys, and a random passphrase to encrypt them.  The
passphrase is printed to stdout **once**:

```
Generated headless config.
Passphrase: correct-horse-battery-staple-...
```

**Save that passphrase.**  Store it in a password manager.

The passphrase is also written into `ma.yaml` automatically, so `ma` can
restart without prompting you.  If you prefer not to keep it in the config
file you can remove the `secret_bundle_passphrase:` line and supply it via
the environment variable `MA_SECRET_BUNDLE_PASSPHRASE` instead.

Config files land under your XDG config directory:

| OS | Path |
|----|------|
| Linux | `~/.config/ma/ma.yaml` |
| macOS | `~/Library/Application Support/ma/ma.yaml` |
| Windows | `%APPDATA%\ma\ma.yaml` |

### What happens at startup

`ma` will:

1. Derive its `did:ma:` identity from the IPNS key in the bundle.
2. Publish its own DID document to IPFS/IPNS (requires Kubo to be running).
3. Bootstrap a minimal empty manifest if no prior state is found in IPNS.
4. Start listening for iroh QUIC connections.
5. Start a local status HTTP server on `http://127.0.0.1:5003`.

You can visit **<http://127.0.0.1:5003>** in a browser at any time to see
your DID, endpoint ID, uptime, and loaded entities.

Machine-readable status:

```sh
curl http://127.0.0.1:5003/status.json
```

---

## Step 4 — Open operator and claim your runtime

operator is the browser-based actor terminal. The easiest first-run path is to use
the copy served by your own local runtime:

**<http://localhost:5003/operator>**

This keeps the browser origin on the local status server that `ma` just
started. By default, however, the Operator files are resolved from an IPNS name
controlled by the ma maintainer. That default is bootstrap help, not a trust
root. Do not rely on the maintainer's key as your permanent software source.

1. Create an identity (pick a username, set a passphrase).

   The username is **local only** — it never leaves your browser and is
   not part of your DID or published anywhere.  Your public identity is
   your `did:ma:…` key pair, which is cryptographically generated and
   contains no personal information.  You start out fully pseudonymous.

2. Log in. Because Operator is served from `http://localhost:5003`, login
   automatically claims the local runtime for your operator identity and
   prints `Claimed local runtime on port 5003` when the claim succeeds.

Until claimed, `ma` does not grant any owner access over CRUD. The local
`/claim` endpoint exists specifically to solve first setup without opening the
runtime to arbitrary remote callers. Once you claim the runtime, your DID is
persisted as an owner and the live transport ACL is updated immediately.

### Why claim through the local page

Your Operator identity needs to become an owner before it can safely administer the
runtime. Loading Operator from `http://localhost:5003/operator` lets the browser call
the local status server directly for that one-time claim, then use normal
authenticated ma protocols after ownership is established.

### Publish Operator under your own key

After the initial setup, build Operator from source and publish it with an IPNS key
you control:

```sh
git clone https://github.com/ma-dojo/ma-operator.git
cd ma-operator
trunk build --release
cid=$(ipfs add -Qr dist)
ipfs key gen operator
ipfs name publish --key=operator "/ipfs/$cid"
ipfs key list -l
```

If a `operator` key already exists, skip `ipfs key gen operator`. Find its key ID in
the final command's output, then set the claimed runtime's Operator source from the
Operator terminal:

```text
@ma/config/operator: /ipns/<your-operator-key-id>
```

Reload `http://localhost:5003/operator`. The runtime now resolves Operator through
your key. You decide which build that key points to and when it changes.

### Privacy and encryption

All messages between actors — `@alice hello` to `@bob`, entity calls,
inbox replies — are **end-to-end encrypted** using X25519 key agreement.
The iroh QUIC transport layer adds a further layer of encryption in
transit.  Neither `ma` nor anyone on the network path can read message
content.

Secure messaging has been a design goal since day one.  The design follows
the principles of [DIDComm](https://identity.foundation/didcomm-messaging/spec/)
— sender-authenticated, end-to-end encrypted messages rooted in
[W3C DID](https://www.w3.org/TR/did-core/) identities — but does not
implement the DIDComm standard itself.  DIDComm mandates JSON-based
envelopes (JWM/JOSE); `ma` uses CBOR instead, which is leaner and faster
to parse.  DIDComm is transport-agnostic in principle but defines HTTPS
and WebSockets as its standard transports; `ma` uses iroh QUIC exclusively.
The security model is equivalent: messages are signed by the sender's DID
key and encrypted for the recipient's DID key.  Only the wire format
differs.

`ma` has not been independently audited.  For now, think of it as a toy
that is safe to play with — the cryptographic design is sound, but it has
not been reviewed by a third party.  For high-stakes use, wait for an
audit or use a tool that has already been through one.

Anonymity was not a design goal of `did:ma:`, but as a secret messenger
for everyday use it should be **good enough** — your DID is a
random-looking key string with no personally identifying information baked
in, your username is purely local, and you choose what you publish in your
DID document.  If you do not associate your DID with your real name
anywhere, there is nothing in the protocol that links them.

No guarantees are given though.  Metadata (who talks to whom, when, how
often) is visible to anyone who can observe iroh traffic, and if you
publish a DID document that contains your name or website you have made
that choice yourself.  For adversarial threat models, use a tool that was
designed for anonymity from the ground up.

---

## Step 5 — Back up your identity

Your operator identity (keys, config, aliases, inbox) lives in your browser's
IndexedDB.  If that browser profile is lost, your identity is gone — there
is no server-side recovery.

**Export your bundle immediately after claiming:**

```
.my.identity!export
```

This downloads an encrypted JSON file named `<username>.operator.json`.  The
bundle is protected by your operator passphrase — without it the file is
useless, so the passphrase is the only thing you must keep secret.

**Store the file somewhere safe** — a USB drive, a cloud folder, a
password manager's attachment, or another browser.  You can also export
from the landing page (click **Export** next to your username) and import
on another browser via the **Import** button.

A few important things to understand about identity portability:

- **One active session per browser tab** — each tab is one identity, but
  you can have multiple browsers or profiles each running a different identity.
- **Only one place should be actively publishing at a time.**  The bundle
  can exist in multiple browsers, but whichever session most recently
  published to IPNS is the one that will receive messages — IPNS is
  last-write-wins.
- **Re-export after significant changes** — aliases, inbox state, and
  config only live in the browser.  The IPFS-published DID document is
  durable, but your local annotation data is not.

---

## Step 6 — Aliases: how to stay sane

Every actor in the network has a `did:ma:` identifier that looks like:

```
did:ma:k51qzi5uqu5dgqn5qgzrx81y9x2e5sesg5lqhiz6uvn8lep1k4l10k03ndubmt
```

Nobody memorises these.  Aliases are how you work with them:

```
# Store an alias
.my.aliases.alice: did:ma:k51qzi5uqu5…

# Use it anywhere
@alice:ping
@alice:fortune
.my.inbox:filter @alice
```

Aliases are stored in your local `OperatorConfig` (IndexedDB in your browser)
and are personal — they do not propagate to others.  Think of them as your
own contact list.

The `@ma` alias is created automatically when Operator selects your trusted
runtime.  Add aliases for everyone you interact with regularly.  Without
aliases, long strings of `did:ma:…` will fill your terminal and you will lose
track of who is who.

---

## Step 7 — Share your address

Your DID is your permanent address.  Give it to others so they can call
your entities or send you messages.

```
.my.identity
```

prints your full DID.  You can also link people directly to your DID
document on the IPFS gateway:

```
https://ipfs.io/ipns/<your-ipns-id>
```

where `<your-ipns-id>` is the part after `did:ma:`.  For example:

```
did:ma:k51qzi5uqu5dgqn5…
           ↓
https://ipfs.io/ipns/k51qzi5uqu5dgqn5…
```

You will get back a `bafy…` CID as confirmation when things are written to
IPFS — this is normal.  The `bafy…` prefix means DAG-CBOR (v1 CID); `Qm…`
means an older raw block.  You do not need to remember CIDs — they are
stored automatically.

---

## Step 8 — Bootstrap a world manifest

Kinds define the protocol a plugin speaks — its API, host functions, and
whether it is stateful.  They live in the `RuntimeManifest` on IPFS and
are the contract that lets `ma` load and dispatch any plugin that conforms.

`ma` knows how to publish a bootstrap YAML, but concrete kind catalogues are
world/profile data. The λ-間 world keeps its kind descriptors and generated
bootstrap in the `lambda-ma` workspace. Build that profile there, then point
this runtime at the generated YAML:

```sh
# Publish the manifest tree to IPFS, get back the root CID
ma --gen-root-cid ../lambda-ma/dist/lambda-ma.yaml

# Output:
# bafyreiabc123…

# Set it as your runtime head
echo "root_cid: bafyreiabc123…" >> ~/.config/ma/ma.yaml
```

Then restart `ma` and it will load the kinds and entities from the new manifest.

Later kind/behaviour upgrades do not need a new world manifest. Generate a
kinds-only CID from the profile YAML and apply it over the existing runtime
head. The apply operation is additive: protocols present in the kinds CID are
updated or added, protocols absent from it are preserved, and existing entity
links and state CIDs are not replaced.

```sh
ma --gen-kinds-cid ../lambda-ma/dist/lambda-ma.yaml
ma --kinds-cid <printed-kinds-cid>
```

If the runtime is already running and reachable over CRUD, apply the same CID
live instead of restarting:

```text
@runtime/kinds: <printed-kinds-cid>
```

Kinds are the most important architectural decision in your runtime.  A
kind defines the whole contract — changing a kind after entities use it is
a breaking change.  Design kinds to be stable and reusable; entities are
the cheap, disposable part.

---

## Step 9 — Load entities and talk to them

With a bootstrapped manifest, your runtime will have live entities.  Try
them from operator:

```
# Ping the scheduler (built-in native entity)
@ma:ping

# Get the current counter value
@ma#counter:get

# Increment it
@ma#counter:inc

# Ask for a fortune
@ma#fortune:handle_cast
```

Responses come back as CBOR and are displayed in the terminal.  `:ok`
replies render as green; `:error` replies as red.

---

## Step 10 — Write your own plugin

This is where it gets fun.

Plugins are [Extism](https://extism.org/) Wasm modules.  Extism is a
universal plug-in system: you write your plugin in whichever language you
prefer, compile it to Wasm, and the runtime loads it.  Official PDKs
(plug-in development kits) exist for
[Rust](https://github.com/extism/rust-pdk),
[Python](https://github.com/extism/python-pdk),
[Go](https://github.com/extism/go-pdk),
[JavaScript/TypeScript](https://github.com/extism/js-pdk),
[C/C++](https://github.com/extism/c-pdk),
[Zig](https://github.com/extism/zig-pdk),
[Java](https://github.com/extism/java-pdk),
[C#/.NET](https://github.com/extism/dotnet-pdk),
and more — see the [Extism docs](https://extism.org/docs/overview) for the
full list.

The simplest way to get started is Python using `extism-py`.  Here is a
minimal stateless plugin:

```python
import extism
import cbor2

@extism.import_fn("extism:host/user", "ma_reply")
def ma_reply(data: bytes) -> None: ...

@extism.plugin_fn
def handle_cast():
    raw = extism.input_bytes()
    msg = cbor2.loads(raw).get("msg", {})
    ma_reply(cbor2.dumps({
        "msg": msg,
        "content_type": "application/cbor",
        "content": cbor2.dumps([":ok", "hello from my plugin"]),
    }))
```

Build it:

```sh
# Install extism-py (once)
pip install extism

# Compile to Wasm
extism-py hello.py -o hello.wasm

# Publish to IPFS
ipfs add --quieter hello.wasm
# → bafkreixyz…
```

Create an `EntityNode` descriptor (`hello.json`):

```json
{
  "name": "hello",
  "kind": "/ma/stateless/python/0.0.1",
  "behaviour": { "/": "bafkreixyz…" },
  "owner": "did:ma:<your-did>",
  "acl": ""
}
```

Publish it and register it with your runtime:

```sh
# Publish the entity node
ipfs dag put --store-codec dag-cbor hello.json
# → bafyreiXXX…
```

Then from operator:

```
@ma:entities.hello: bafyreiXXX…
```

Your runtime fetches the node from IPFS, loads the Wasm, and the entity is
live.  Call it:

```
@ma#hello:handle_cast
```

### Adding a new kind

If your plugin needs host functions or a different API, define a kind first
in your bootstrap YAML:

```yaml
kinds:
  /my/greeter/0.0.1:
    api:
      - handle_cast
    host_functions:
      - ma_reply
      - ma_send
```

Re-bootstrap to publish the new kind:

```sh
ma --gen-root-cid my-bootstrap.yaml
```

Update `root_cid` in `ma.yaml` and restart.  Now you can create entities
with `kind: /my/greeter/0.0.1`.

### Routed virtual members

A kind or entity can host virtual member fragments by declaring a routing
prefix in its `attributes`:

```yaml
attributes:
  routing: gold-
```

Messages to `did:ma:<your-runtime>#gold-123` are then delivered to the host
entity with `msg.to` intact, instead of returning `unknown entity fragment`.
Exact entity names take precedence, and the longest matching prefix wins.
Hosts can send or reply as a member by setting the optional `sender` field to
the bare member fragment (`gold-123`) in `ma_send` or `ma_reply`. The prefix
must be non-empty and must not contain `#`, `/` or whitespace.

The [python-ma-actors](https://github.com/ma-dojo/python-ma-actors) repository
has working examples for counter, fortune, register, and set — all production
plugins used in the standard bootstrap.

If you want to understand the message types being exchanged under the hood
— content-types, wire format, inbox and CRUD protocols — the
[ma-spec](https://github.com/bahner/ma-spec) repository has the full
specification.

---

## Calling someone else's runtime

Ask them for their DID (`.my.identity` in their operator prints it), then add
an alias manually:

```
# Store their DID as an alias
.my.aliases.sky: did:ma:k51…their-ipns…

# Call their fortune entity
@sky#fortune:handle_cast

# Send them a plain message
@sky hello there

# Send a chat message (ephemeral / real-time — not stored in inbox)
@sky:say hello there

# Send a third-person action (the classic IRC /me)
@sky:emote waves hello
```

They receive your message in their inbox, identified by your DID.  If they
have an alias for you, they see `@you`; otherwise they see the full
`did:ma:…`.  This is why aliases matter on both sides.

**`:say` and `:emote`** are the two essential interactive message types,
both well-established since IRC days.  `:say` sends an ephemeral chat
message — the receiver displays it immediately and is not expected to
archive it.  `:emote` sends a third-person action in the style of IRC
`/me`: if `@sky` runs `@you:emote waves hello`, you see
`* @sky waves hello`.  Both are always end-to-end encrypted.

> **Note:** Port 5003 is a local-only status interface — it must never be
> exposed to the internet.  There is no network-based discovery of other
> people's runtimes; DID exchange happens out-of-band (share your DID the
> same way you would share an email address).

---

## Useful operator commands reference

```
# Identity
.my.identity                    print your full DID
.my.identity!publish @ma        publish DID document to IPFS via your runtime

# Runtime
.ma: did:ma:…                   select your trusted runtime
.ma                             publish profile and DID document via it
# Claiming the local runtime is automatic when Operator is served from
# http://localhost or http://127.0.0.1.

# Aliases
.my.aliases                     list all aliases
.my.aliases.name: did:ma:…      add alias
.my.aliases.name:               delete alias

# Inbox
.my.inbox                       list received messages
.my.inbox.0                     read message 0
.my.inbox.0!reply hello         reply inline
.my.inbox.0:                    delete message 0

# Sending
@target body                    send a persistent text message (stored in inbox)
@target:say body                send an ephemeral chat message (display & discard)
@target:emote body              send a third-person action  (* @target body)
@target#entity:verb [args]      call an entity verb

# Status
http://127.0.0.1:5003           runtime status page (browser)
http://localhost:5003/operator      local Operator app served by ma
```

---

## Troubleshooting

**`ma` exits immediately with "kubo RPC is not reachable"**
: IPFS Desktop is not running, or Kubo is still starting up.  Wait for
  the tray icon to stabilise and retry.

**DID document never appears on the gateway**
: Check that IPFS Desktop is connected to peers (tray menu → "Connected
  Peers" should be > 0).  IPNS propagation can take a few minutes on a
  fresh node.

**Operator's automatic local claim does not succeed**
: A runtime accepts a claim only when it has no owners or your DID is already
  listed. Check `~/.config/ma/ma.yaml` for the `owners:` key.

**Entities not loading after bootstrap**
: Make sure `root_cid` in `ma.yaml` matches the CID printed by
  `--gen-root-cid`, and that Kubo is pinning it
  (`ipfs pin ls | grep <cid>`).

**Wasm plugin fails to load**
: Verify the `behaviour` CID is reachable: `ipfs cat <cid> | wc -c`.
  Ensure the kind referenced in the entity node exists in your manifest.
