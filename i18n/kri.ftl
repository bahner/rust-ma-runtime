# ma-runtime – Krio
lang-name = Krio

own-did-published = Yon DID dokument don publish to IPNS
own-did-publish-failed = Dem nor fit publish yon DID dokument
own-did-publish-timeout = DID dokument publish don taim out afta 2 minit
started = ma runtime don start
shutdown-requested = Dem don ask for shutdown
closing-endpoint = De klos iroh endpoint...
shutdown-complete = Shutdown don complete
status-listening = Status server de listen
ipfs-message-rejected = IPFS mesej reject
ctrlc-handler-failed = Ctrl-C handler fail
node-connected = Nod don konect to protocol
received-encrypted-ma-msg = Don risiv encryptid ma-msg pan /ma/ipfs/0.0.1
ping-received = Don risiv :ping, de sen :pong
did-publish-request-received = Don risiv rikwest for publish DID dokument
document-published = Dokument don publish
did-publish-cid-reply-sent = CID reply for DID publish don sen
did-publish-resolve-failed = Nor fit find senda for deliva ipfs-publish reply
ipfs-store-request-received = Don risiv IPFS store rikwest
ipfs-stored = Konten don store pan IPFS
ipfs-store-cid-reply-sent = CID reply don sen
ipfs-store-resolve-failed = Nor fit find senda for deliva ipfs-store reply

# Entity dispatch
bootstrap-complete = Bootstrap don complete
entity-loaded = Entity plugin don lod
entity-load-failed = Dem nor fit lod entity plugin
root-list-entities = #root: list entity dem
entity-created = Entity don kreate
entity-reloaded = Entity plugin don lod bak
entity-deleted = Entity don delete
entity-states-saving = De save entity states to IPFS
entity-state-saving = De save entity state
entity-state-saved = Entity state don save
entity-state-empty = Plugin give empty state, skip am
entity-states-saved = Entity states don save

# First-run auto-init

# Ownership / claim
runtime-claimed = Runtime don claim.

# Protected root elements
refuse-delete-root = Steadfastly nor go delete required root element
runtime-claim-persisted = Owner don write to config.


# Namespace creation (:create)
crud-message-received = CRUD mesej don rish
crud-acl-updated = Root transport ACL don chenj

# CRUD validation errors
cidv1-required = di value mus bi bare CIDv1 (e stat wid 'b'; CIDv0 'Qm…' no dei)
config-key-protected = config ki '%key%' na pɔtɛkt
config-key-no-delete = daemon config ki '%key%' kɛn nɔt bi dilit
config-key-not-manifest = config ki '%key%' na nɔ nɔ manifest config ki
wrong-crud-protocol = rɔng CRUD protokɔl: %type%
entity-name-invalid = di entity nem fɔ bi printable UTF-8
reserved-entity-name = di entity nem '%name%' reserved
genesis-kind-owner-only = Na oni di runtime oner kin mek wan entity we na genesis kind
routing-prefix-invalid = Routing prefix nɔ valid; yuz ɛmpti string we nɔ gɛt '#', '/' ɔ gɛp

# IPv6 config
ipv6-enabled = IPv6 don on — e de bind IPv4 an IPv6 togeda
ipv6-disabled = IPv6 don turn aff — na only IPv4 e bin (restart nid fo put am bak on)
ipv6-enable-restart-required = Sev don. Restart nid fo dis chench fo wok.
ipv6-enable-unchanged = ipv6_enable don set to dat valu olredi — no chench.

entity-reload-skipped = Entity reload skip bikauz reload gate don close
entity-reload-started = Entity reload don start
entity-reload-kind-lookup-failed = I no ebul lod manifest fo kind lookup wen de reload entity
entity-reload-kind-missing = Kind no de insay manifest; no go ebul reload entity
entity-reload-kind-fetch-failed = I no ebul fetch kind node wen de reload entity
entity-reload-kind-extends-failed = I no ebul resolve kind extends chain wen de reload entity
entity-reload-manifest-state-update-failed = I no ebul update manifest wit current state bifo reload; keep current plugin
entity-reload-state-persist-failed = I no ebul persist current state bifo reload; keep current plugin
entity-reload-current-node-load-failed = I no ebul lod current entity node bifo reload; keep current plugin
entity-reload-failed = Entity fail fo reload; unload am til nex reload
entity-reload-state-produced-failed = I no ebul persist state wey produce during reload
entity-reloaded-manifest-updated = Reloaded entity don update insay manifest
entity-reloaded-manifest-update-failed = I no ebul update reloaded entity insay manifest
bootstrap-remote-root-pin-misconfigured = Remote root pinning configure bad
bootstrap-remote-root-pin-confirmed = Remote root pin don confirm
bootstrap-kinds-tree-published = Runtime kinds tree don publish
bootstrap-kinds-overlay-pin-update-failed = Pin/update fail afta kinds overlay
bootstrap-kinds-overlay-published = Runtime manifest don publish afta kinds overlay
bootstrap-runtime-manifest-published = Runtime root manifest don publish
bootstrap-root-pin-replacement-failed = Continuing afta remote root pin replacement failure
bootstrap-root-pin-update-failed = Pin/update fail afta bootstrap
bootstrap-kind-published = Kind node don publish
bootstrap-entity-registering-prepublished = De register pre-published entity
bootstrap-entity-published = Entity node don publish
bootstrap-acl-published = ACL node don publish
bootstrap-group-published = Grup node don publish
bootstrap-root-acl-published = Root transport-gate ACL don publish
bootstrap-kind-registry-hydrated = Kind registry don hydrate from manifest
bootstrap-lifecycle-manifest-pin-update-failed = Pin/update fail afta lifecycle persist
bootstrap-lifecycle-manifest-published = Updated manifest don publish afta lifecycle transitions
bootstrap-lifecycle-manifest-publish-failed = I no ebul publish manifest afta lifecycle transitions
bootstrap-entity-lifecycle-updated = Entity lifecycle don update insay IPFS
bootstrap-entity-lifecycle-update-failed = I no ebul write updated entity lifecycle to IPFS
bootstrap-entity-node-shutdown-updated = Entity node don update wen shut down
bootstrap-entity-registry-not-in-manifest = Entity de insay registry bot no de insay manifest; skip am
plugin-outbox-drain-limit = Plugin outbox drain budget exhaust; defer remaining envelopes
plugin-outbox-congested = Plugin outbox congest; envelopes go drop if channel full
plugin-envelope-local-gate-closed = Plugin envelope: local dispatch gate don close
plugin-envelope-local-timeout = Plugin envelope: local dispatch timeout
plugin-envelope-recipient-invalid = Plugin envelope: recipient DID no valid; skip
plugin-envelope-build-failed = Plugin envelope: i no ebul build message; skip
plugin-envelope-remote-limit = Plugin envelope: remote delivery limit reach; envelope drop
scheduled-dispatch-error = Error pan scheduled dispatch
scheduled-dispatch-manifest-writer-unavailable = Scheduled dispatch: manifest writer no ready; entity state remain pending
manifest-pin-update-failed = Manifest pin_update fail
bootstrap-kind-registry-fetch-log-failed = I no ebul fetch kind node fo registry
bootstrap-entity-state-update-fetch-failed = I no ebul fetch entity node fo state update
schedule-stale-dispatch-skipped = Scheduled dispatch skip: stale schedule
schedule-random-reschedule-failed = I no ebul reschedule random job
schedule-random-create-failed = I no ebul create nex random job
schedule-random-chain-stopped = Random schedule chain stop: newer definition don supersede am
schedule-entity-not-found = Scheduled dispatch: entity no fain
schedule-dispatch-firing = Scheduled dispatch de fire
bootstrap-kind-registry-extends-failed = I no ebul resolve kind extends chain fo registry
bootstrap-entity-registry-fetch-failed = I no ebul fetch entity node
bootstrap-entity-registry-kind-missing = Kind no de insay manifest; skip entity
bootstrap-entity-registry-kind-fetch-failed = I no ebul fetch kind node
bootstrap-entity-registry-kind-extends-failed = I no ebul resolve kind extends chain
bootstrap-manifest-fetch-failed = I no ebul fetch runtime manifest
bootstrap-minimal-manifest-failed = I no ebul bootstrap minimal manifest
bootstrap-entity-state-save-failed = I no ebul save entity states
bootstrap-entity-state-shutdown-aborted = Shutdown abort; runtime de aktiv so state go save nex time shutdown try
bootstrap-root-cid-shutdown-persist-failed = I no ebul persist root_cid wen shutdown
bootstrap-root-cid-shutdown-publish-succeeded = Shutdown runtime_ipns publish don succeed
bootstrap-root-cid-shutdown-publish-failed = Shutdown runtime_ipns publish fail
bootstrap-root-cid-shutdown-publish-timeout = Shutdown runtime_ipns publish don timeout
bootstrap-endpoint-close-timeout = Endpoint close don timeout afta 5 s; forcing exit
bootstrap-endpoint-close-stuck = Endpoint still ol bay in-flight tasks afta 10 s; drop am witout graceful close
bootstrap-envelope-delivery-failed = Plugin envelope delivery fail; drop envelope
bootstrap-envelope-open-failed = Plugin envelope: outbox open fail; drop envelope
boot-minimal-manifest-not-found = No runtime root CID fain insay IPNS; bootstrapping minimal manifest
boot-minimal-manifest-bootstrapped = Minimal manifest don bootstrap
boot-kinds-overlay-no-change = Kinds overlay noba chenja manifest
boot-kinds-overlay-applied = Kinds overlay don aply
boot-load-manifest-for-acl-cache-failed = I no ebul lod manifest fo ACL cache population
boot-root-acl-loaded-from-manifest = Root transport-gate ACL don lod from manifest
boot-root-acl-load-failed = I no ebul lod root ACL from manifest
boot-group-loaded-into-cache = Grup don lod insay cache
boot-group-load-failed = I no ebul lod grup wen di system de start
boot-root-acl-loaded-into-cache = Root ACL don lod insay cache
boot-root-acl-load-cache-failed = I no ebul lod root ACL wen start
boot-reconciled-owners-persist-failed = I no ebul save reconciled owners to config.yaml
boot-reconciled-owners-published = Owners don reconcile from config.yaml/--owner insay manifest wen start
boot-reconciled-owners-manifest-failed = I no ebul reconcile owners insay manifest wen start
boot-no-root-entity = No root entity register fo default config root
boot-default-root-config-populated = Default config root don popoulate
boot-default-root-config-populate-failed = I no ebul popoulate di default config root
boot-entity-load-processed = Entity plugin don load
plugin-envelope-local-recipient-unknown = Plugin envelope: local recipient no kno; skip
plugin-envelope-local-dispatch-start = Plugin envelope: local dispatch don start
plugin-envelope-local-dispatch-finish = Plugin envelope: local dispatch don finish
plugin-envelope-local-dispatch-failed = Plugin envelope: local dispatch fail
plugin-envelope-create-requests-ignored = Plugin envelope: create requests ignore witout side-effect context
ma-create-entity-already-exists = ma_create_entity: entity don exist olredi; keep current entity
ma-create-entity-kind-missing = ma_create_entity: kind no de insay registry; skip
ma-create-entity-invalid-behaviour = ma_create_entity: behaviour reference no valid; skip
crud-message-rejected = CRUD message don reject
inbox-message-rejected = Inbox message don reject

runtime-root-published = Runtime root publish to IPNS
runtime-root-publish-failed = Runtime root publish fail to IPNS
runtime-root-publish-timeout = Runtime root IPNS publish don timeout
root-cid-persist-failed = I no ebul persist root_cid na config
