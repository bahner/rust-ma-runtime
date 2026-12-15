# ma-runtime – Naijá
lang-name = Naijá

own-did-published = Awa DID dokument don publish go IPNS
own-did-publish-failed = E no work to publish awa DID dokument
own-did-publish-timeout = Awa DID dokument publish don expire afta 2 minutes
started = ma runtime don start
shutdown-requested = Dem don request shutdown
closing-endpoint = E dey close iroh endpoint...
shutdown-complete = Shutdown don complete
status-listening = Status server dey listen
ipfs-message-rejected = IPFS message don reject
ctrlc-handler-failed = Ctrl-C handler don fail
node-connected = Node don connect to protocol
received-encrypted-ma-msg = E don receive encrypted ma-msg for /ma/ipfs/0.0.1
ping-received = :ping don receive, e dey send :pong
did-publish-request-received = E don receive request to publish DID dokument
document-published = Dokument don publish
did-publish-cid-reply-sent = CID reply for DID publish don send
did-publish-resolve-failed = E no fit resolve sender to deliver ipfs-publish reply
ipfs-store-request-received = E don receive IPFS store request
ipfs-stored = Content don store for IPFS
ipfs-store-cid-reply-sent = CID reply don send
ipfs-store-resolve-failed = E no fit resolve sender to deliver ipfs-store reply

# Entity dispatch
bootstrap-complete = Bootstrap don complete
entity-loaded = Entity plugin don load
entity-load-failed = E no work to load entity plugin
root-list-entities = #root: show all entity dem
entity-created = Entity don create
entity-reloaded = Entity plugin don load again
entity-deleted = Entity don delete
entity-states-saving = E dey save entity states go IPFS
entity-state-saving = E dey save entity state
entity-state-saved = Entity state don save
entity-state-empty = Plugin return empty state, e go skip am
entity-states-saved = Entity states don save

# First-run auto-init

# Ownership / claim
runtime-claimed = Runtime don claim.

# Protected root elements
refuse-delete-root = E go firmly refuse to delete required root element
runtime-claim-persisted = Owner don write to config.


# Namespace creation (:create)
crud-message-received = CRUD message don reach
crud-acl-updated = Root transport ACL don update

# CRUD validation errors
cidv1-required = di value suppose be bare CIDv1 (e dey start wit 'b'; CIDv0 'Qm…' no go work)
config-key-protected = config key '%key%' dey protected
config-key-no-delete = daemon config key '%key%' no fit delete
config-key-not-manifest = config key '%key%' no be known manifest config key
wrong-crud-protocol = CRUD protocol no correct: %type%
entity-name-invalid = entity name suppose be printable UTF-8
reserved-entity-name = entity name '%name%' don reserve
genesis-kind-owner-only = Na only runtime Owner fit create entity wey be genesis kind
routing-prefix-invalid = Routing prefix no valid; use non-empty string wey no get '#', '/' or space

# IPv6 config
ipv6-enabled = IPv6 don on — e dey bind IPv4 and IPv6 togeda
ipv6-disabled = IPv6 don off — na only IPv4 dey bind (restart dey need to on am back)
ipv6-enable-restart-required = E don save. Restart dey need make dis change work.
ipv6-enable-unchanged = ipv6_enable don already set to dat value — no change.

entity-reload-skipped = Entity reload don skip because reload gate don close
entity-reload-started = Entity reload don start
entity-reload-kind-lookup-failed = E no fit load manifest to find kind wen e dey reload entity
entity-reload-kind-missing = Kind no dey manifest; e no fit reload entity
entity-reload-kind-fetch-failed = E no fit fetch kind node wen e dey reload entity
entity-reload-kind-extends-failed = E no fit resolve kind extends chain wen e dey reload entity
entity-reload-manifest-state-update-failed = E no fit update manifest with current state before reload; e keep current plugin
entity-reload-state-persist-failed = E no fit persist current state before reload; e keep current plugin
entity-reload-current-node-load-failed = E no fit load current entity node before reload; e keep current plugin
entity-reload-failed = Entity fail to reload; e unload am till next reload
entity-reload-state-produced-failed = E no fit persist state wey e produce during reload
entity-reloaded-manifest-updated = Reloaded entity don update for manifest
entity-reloaded-manifest-update-failed = E no fit update reloaded entity for manifest
bootstrap-remote-root-pin-misconfigured = Remote root pinning no dey configured well
bootstrap-remote-root-pin-confirmed = Remote root pin don confirm
bootstrap-kinds-tree-published = Runtime kinds tree don publish
bootstrap-kinds-overlay-pin-update-failed = Pin/update fail after kinds overlay
bootstrap-kinds-overlay-published = Runtime manifest don publish after kinds overlay
bootstrap-runtime-manifest-published = Runtime root manifest don publish
bootstrap-root-pin-replacement-failed = E dey continue after remote root pin replacement fail
bootstrap-root-pin-update-failed = Pin/update fail after bootstrap
bootstrap-kind-published = Kind node don publish
bootstrap-entity-registering-prepublished = E dey register entity wey don publish before
bootstrap-entity-published = Entity node don publish
bootstrap-acl-published = ACL node don publish
bootstrap-group-published = Group node don publish
bootstrap-root-acl-published = Root transport-gate ACL don publish
bootstrap-kind-registry-hydrated = Kind registry don full from manifest
bootstrap-lifecycle-manifest-pin-update-failed = Pin/update fail after lifecycle persist
bootstrap-lifecycle-manifest-published = Updated manifest don publish after lifecycle transitions
bootstrap-lifecycle-manifest-publish-failed = E no fit publish manifest after lifecycle transitions
bootstrap-entity-lifecycle-updated = Entity lifecycle don update for IPFS
bootstrap-entity-lifecycle-update-failed = E no fit write entity lifecycle update go IPFS
bootstrap-entity-node-shutdown-updated = Entity node don update wen e shut down
bootstrap-entity-registry-not-in-manifest = Entity dey registry but e no dey manifest; e skip am
plugin-outbox-drain-limit = Plugin outbox drain budget don exhaust; e defer remaining envelopes
plugin-outbox-congested = Plugin outbox don congest; envelopes fit drop if channel full
plugin-envelope-local-gate-closed = Plugin envelope: local dispatch gate don close
plugin-envelope-local-timeout = Plugin envelope: local dispatch timeout
plugin-envelope-recipient-invalid = Plugin envelope: recipient DID no valid; e skip am
plugin-envelope-build-failed = Plugin envelope: e no fit build message; e skip am
plugin-envelope-remote-limit = Plugin envelope: remote delivery limit don reach; envelope don drop
scheduled-dispatch-error = Error for scheduled dispatch
scheduled-dispatch-manifest-writer-unavailable = Scheduled dispatch: manifest writer no ready; entity state remain pending
manifest-pin-update-failed = Manifest pin_update fail
bootstrap-kind-registry-fetch-log-failed = E no fit fetch kind node for registry
bootstrap-entity-state-update-fetch-failed = E no fit fetch entity node for state update
schedule-stale-dispatch-skipped = Scheduled dispatch don skip: stale schedule
schedule-random-reschedule-failed = E no fit reschedule random job
schedule-random-create-failed = E no fit create next random job
schedule-random-chain-stopped = Random schedule chain don stop: newer definition don supersede am
schedule-entity-not-found = Scheduled dispatch: entity no found
schedule-dispatch-firing = Scheduled dispatch dey fire
bootstrap-kind-registry-extends-failed = E no fit resolve kind extends chain for registry
bootstrap-entity-registry-fetch-failed = E no fit fetch entity node
bootstrap-entity-registry-kind-missing = Kind no dey manifest; e skip entity
bootstrap-entity-registry-kind-fetch-failed = E no fit fetch kind node
bootstrap-entity-registry-kind-extends-failed = E no fit resolve kind extends chain
bootstrap-manifest-fetch-failed = E no fit fetch runtime manifest
bootstrap-minimal-manifest-failed = E no fit bootstrap small manifest
bootstrap-entity-state-save-failed = E no fit save entity states
bootstrap-entity-state-shutdown-aborted = Shutdown don cancel; runtime still dey active so e fit save state wen next shutdown come
bootstrap-root-cid-shutdown-persist-failed = E no fit persist root_cid wen shutdown
bootstrap-root-cid-shutdown-publish-succeeded = Shutdown runtime_ipns publish don succeed
bootstrap-root-cid-shutdown-publish-failed = Shutdown runtime_ipns publish fail
bootstrap-root-cid-shutdown-publish-timeout = Shutdown runtime_ipns publish don timeout
bootstrap-endpoint-close-timeout = Endpoint close don timeout after 5 s; e force am to exit
bootstrap-endpoint-close-stuck = Endpoint still dey hold by tasks wey dey fly after 10 s; e don drop am without clean close
bootstrap-envelope-delivery-failed = Plugin envelope delivery fail; e drop am
bootstrap-envelope-open-failed = Plugin envelope: outbox open fail; e drop am
boot-minimal-manifest-not-found = No runtime root CID dey IPNS; e dey start small manifest
boot-minimal-manifest-bootstrapped = Small manifest don start
boot-kinds-overlay-no-change = Kinds overlay no change manifest
boot-kinds-overlay-applied = Kinds overlay don apply
boot-load-manifest-for-acl-cache-failed = E no fit load manifest make ACL cache full
boot-root-acl-loaded-from-manifest = Root transport-gate ACL don load from manifest
boot-root-acl-load-failed = E no fit load root ACL from manifest
boot-group-loaded-into-cache = Group don enter cache
boot-group-load-failed = E no fit load group wen system dey start
boot-root-acl-loaded-into-cache = Root ACL don enter cache
boot-root-acl-load-cache-failed = E no fit load root ACL wen system dey start
boot-reconciled-owners-persist-failed = E no fit save owners wey don reconcile go config.yaml
boot-reconciled-owners-published = Owners don reconcile from config.yaml/--owner enter manifest wen e dey start
boot-reconciled-owners-manifest-failed = E no fit put owners inside manifest wen e dey start
boot-no-root-entity = No root entity register for default config root
boot-default-root-config-populated = Default config root don full
boot-default-root-config-populate-failed = E no fit fill default config root
boot-entity-load-processed = Entity plugin don load
plugin-envelope-local-recipient-unknown = Plugin envelope: local recipient no known; e skip am
plugin-envelope-local-dispatch-start = Plugin envelope: local dispatch don start
plugin-envelope-local-dispatch-finish = Plugin envelope: local dispatch don finish
plugin-envelope-local-dispatch-failed = Plugin envelope: local dispatch fail
plugin-envelope-create-requests-ignored = Plugin envelope: create requests no accepted without side-effect context
ma-create-entity-already-exists = ma_create_entity: entity don exist; e keep current entity
ma-create-entity-kind-missing = ma_create_entity: kind no dey registry; e skip am
ma-create-entity-invalid-behaviour = ma_create_entity: behaviour reference no valid; e skip am
crud-message-rejected = CRUD message don reject
inbox-message-rejected = Inbox message don reject

runtime-root-published = Runtime root publish to IPNS
runtime-root-publish-failed = Runtime root publish fail to IPNS
runtime-root-publish-timeout = Runtime root IPNS publish don timeout
root-cid-persist-failed = E no fit persist root_cid inside config
