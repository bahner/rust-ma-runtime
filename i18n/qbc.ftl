# ma-runtime — lang belta (Belter Creole)
lang-name = Lang Belta
# From The Expanse, constructed by linguist Nick Farmer.
# ISO 639-3: qbc (local/private use code)

own-did-published = oye DID-dok bringinowt IPNS
own-did-publish-failed = hámfalla bringinowt oye DID-dok
own-did-publish-timeout = bringinowt oye DID-dok tek-out finyish 2 minits
started = ma runtime gútegow
shutdown-requested = haaɗtugol kowtowm galifee
closing-endpoint = iroh endpoint na-du...
shutdown-complete = tek-out finyish
status-listening = kowlshowing servew dhaggeeffachaa
ipfs-message-rejected = IPFS sako na owkwa
ctrlc-handler-failed = Ctrl-C bossmang kása
node-connected = nod jokkondiraa wit laawol
received-encrypted-ma-msg = sikkina ma-sako bringin fo /ma/ipfs/0.0.1
ping-received = :ping bringin, neldi :pong
did-publish-request-received = DID-dok bringinowt kowtowm bringin
document-published = dok bringinowt
did-publish-cid-reply-sent = CID kowtowm fo DID bringinowt neldaa
did-publish-resolve-failed = hámfalla du fech neldowt fo ipfs-publish kowtowm
ipfs-store-request-received = IPFS hol kowtowm bringin
ipfs-stored = abubuwa hol im IPFS
ipfs-store-cid-reply-sent = CID kowtowm neldaa
ipfs-store-resolve-failed = hámfalla du fech neldowt fo ipfs-store kowtowm

# Neldi huunde
bootstrap-complete = Bootstrap finyish
entity-loaded = huunde plugin gútegow
entity-load-failed = hámfalla gútegow huunde plugin
root-list-entities = #root: kowl huunde
entity-created = huunde mek finyish
entity-reloaded = huunde plugin gútegow fosho
entity-deleted = huunde na-du finyish
entity-states-saving = hol huunde ɗeɗɗe im IPFS
entity-state-saving = hol huunde ɗeɗɗe
entity-state-saved = huunde ɗeɗɗe hol finyish
entity-state-empty = plugin yotti nating ɗeɗɗe, na hol
entity-states-saved = huunde ɗeɗɗe hol finyish

# Wanya start / auto-init

# Jom selfmang
runtime-claimed = runtime faaɓinaa.

# Eegame jalte ɗe a ɗon
refuse-delete-root = na-du na-du na-du: tek-out jalte ɗe a ɗon na gonya
runtime-claim-persisted = jom winndirii saiti.


# Namespace creation (:create)
crud-message-received = CRUD sako bringin
crud-acl-updated = root transport ACL haaɗtaare

# CRUD validation errors
cidv1-required = da felota nok kowl CIDv1 (starta fo 'b'; CIDv0 'Qm…' no bosco)
config-key-protected = config keyit '%key%' iz setanyeng
config-key-no-delete = daemon config keyit '%key%' du bik delowda
config-key-not-manifest = config keyit '%key%' nuk kowl manifest config keyit
wrong-crud-protocol = wrong CRUD protokowl: %type%
entity-name-invalid = fo name entity printable UTF-8 tenye
reserved-entity-name = fo name entity '%name%' reserved da
genesis-kind-owner-only = Onlee jom runtime can mek huunde bilong genesis kind
routing-prefix-invalid = Routing prefix na owkwa; yas string no-empty wit no '#', '/' o spais

# IPv6 config
ipv6-enabled = IPv6 go aktiv — konet bote IPv4 en IPv6
ipv6-disabled = IPv6 go dark — na IPv4 fo tupe (restart fo bring im bek)
ipv6-enable-restart-required = Sav. Restart ke fo dis change hod.
ipv6-enable-unchanged = ipv6_enable du set to da value fong — no change.

entity-reload-skipped = Entity reload au-skip cause reload gate close
entity-reload-started = Entity reload au-start
entity-reload-kind-lookup-failed = Du no pensa load manifest fo kind lookup boseg entity reload
entity-reload-kind-missing = Kind no find kowl manifest; no pensa reload entity
entity-reload-kind-fetch-failed = Du no pensa fetch kind node boseg entity reload
entity-reload-kind-extends-failed = Du no pensa resolve kind extends chain boseg entity reload
entity-reload-manifest-state-update-failed = Du no pensa update manifest with current state before reload; keep current plugin
entity-reload-state-persist-failed = Du no pensa persist current state before reload; keep current plugin
entity-reload-current-node-load-failed = Du no pensa load current entity node before reload; keep current plugin
entity-reload-failed = Entity fail reload; au-unload till next reload
entity-reload-state-produced-failed = Du no pensa persist state produce boseg reload
entity-reloaded-manifest-updated = Reload entity au-chanya update kowl manifest
entity-reloaded-manifest-update-failed = Du no pensa update reload entity kowl manifest
bootstrap-remote-root-pin-misconfigured = Remote root pinning au-configure wrong
bootstrap-remote-root-pin-confirmed = Remote root pin au-chanya confirm
bootstrap-kinds-tree-published = Runtime kinds tree au-chanya publish
bootstrap-kinds-overlay-pin-update-failed = Pin/update fail after kinds overlay
bootstrap-kinds-overlay-published = Runtime manifest au-chanya publish after kinds overlay
bootstrap-runtime-manifest-published = Runtime root manifest au-chanya publish
bootstrap-root-pin-replacement-failed = Continue after remote root pin replacement fail
bootstrap-root-pin-update-failed = Pin/update fail after bootstrap
bootstrap-kind-published = Kind node au-chanya publish
bootstrap-entity-registering-prepublished = Au-register pre-publish entity
bootstrap-entity-published = Entity node au-chanya publish
bootstrap-acl-published = ACL node au-chanya publish
bootstrap-group-published = Grup node au-chanya publish
bootstrap-root-acl-published = Root transport-gate ACL au-chanya publish
bootstrap-kind-registry-hydrated = Kind registry au-chanya hydrate from manifest
bootstrap-lifecycle-manifest-pin-update-failed = Pin/update fail after lifecycle persist
bootstrap-lifecycle-manifest-published = Update manifest au-chanya publish after lifecycle transitions
bootstrap-lifecycle-manifest-publish-failed = Du no pensa publish manifest after lifecycle transitions
bootstrap-entity-lifecycle-updated = Entity lifecycle au-chanya update kowl IPFS
bootstrap-entity-lifecycle-update-failed = Du no pensa write entity lifecycle update to IPFS
bootstrap-entity-node-shutdown-updated = Entity node au-chanya update boseg shutdown
bootstrap-entity-registry-not-in-manifest = Entity kowl registry but no kowl manifest; au-skip
plugin-outbox-drain-limit = Plugin outbox drain budget exhaust; defer remaining envelope
plugin-outbox-congested = Plugin outbox congest; envelope fit drop if channel full
plugin-envelope-local-gate-closed = Plugin envelope: local dispatch gate close
plugin-envelope-local-timeout = Plugin envelope: local dispatch timeout
plugin-envelope-recipient-invalid = Plugin envelope: recipient DID no valid; au-skip
plugin-envelope-build-failed = Plugin envelope: du no pensa build message; au-skip
plugin-envelope-remote-limit = Plugin envelope: remote delivery limit reach; envelope au-drop
scheduled-dispatch-error = Schedule dispatch error
scheduled-dispatch-manifest-writer-unavailable = Schedule dispatch: manifest writer no ready; entity state remain pending
manifest-pin-update-failed = Manifest pin_update fail
bootstrap-kind-registry-fetch-log-failed = Du no pensa fetch kind node fo registry
bootstrap-entity-state-update-fetch-failed = Du no pensa fetch entity node fo state update
schedule-stale-dispatch-skipped = Schedule dispatch skip: stale schedule
schedule-random-reschedule-failed = Du no pensa reschedule random job
schedule-random-create-failed = Du no pensa create next random job
schedule-random-chain-stopped = Random schedule chain stop: newer definition supersede am
schedule-entity-not-found = Schedule dispatch: entity no find
schedule-dispatch-firing = Schedule dispatch au-fire
bootstrap-kind-registry-extends-failed = Du no pensa resolve kind extends chain fo registry
bootstrap-entity-registry-fetch-failed = Du no pensa fetch entity node
bootstrap-entity-registry-kind-missing = Kind no find kowl manifest; au-skip entity
bootstrap-entity-registry-kind-fetch-failed = Du no pensa fetch kind node
bootstrap-entity-registry-kind-extends-failed = Du no pensa resolve kind extends chain
bootstrap-manifest-fetch-failed = Du no pensa fetch runtime manifest
bootstrap-minimal-manifest-failed = Du no pensa bootstrap sasa manifest
bootstrap-entity-state-save-failed = Du no pensa save entity states
bootstrap-entity-state-shutdown-aborted = Shutdown au-cancel; runtime still active so state can save boseg next shutdown
bootstrap-root-cid-shutdown-persist-failed = Du no pensa persist root_cid boseg shutdown
bootstrap-root-cid-shutdown-publish-succeeded = Shutdown runtime_ipns publish au-chanya succeed
bootstrap-root-cid-shutdown-publish-failed = Shutdown runtime_ipns publish fail
bootstrap-root-cid-shutdown-publish-timeout = Shutdown runtime_ipns publish au-timeout
bootstrap-endpoint-close-timeout = Endpoint close timeout after 5 s; forcing exit
bootstrap-endpoint-close-stuck = Endpoint still holden by in-flight work after 10 s; au-drop without clean close
bootstrap-envelope-delivery-failed = Plugin envelope delivery fail; au-drop envelope
bootstrap-envelope-open-failed = Plugin envelope: outbox open fail; au-drop envelope
boot-minimal-manifest-not-found = No runtime root CID kowl IPNS; au-boseg sasa manifest
boot-minimal-manifest-bootstrapped = Sasa manifest au-chanya bootstrap
boot-kinds-overlay-no-change = Kinds overlay du no chanya manifest
boot-kinds-overlay-applied = Kinds overlay au-chanya apply
boot-load-manifest-for-acl-cache-failed = Du no pensa load manifest fo fill ACL cache
boot-root-acl-loaded-from-manifest = Root transport-gate ACL au-chanya load from manifest
boot-root-acl-load-failed = Du no pensa load root ACL from manifest
boot-group-loaded-into-cache = Grup au-chanya load to cache
boot-group-load-failed = Du no pensa load grup boseg start
boot-root-acl-loaded-into-cache = Root ACL au-chanya load to cache
boot-root-acl-load-cache-failed = Du no pensa load root ACL boseg start
boot-reconciled-owners-persist-failed = Du no pensa save reconcile owning-folk to config.yaml
boot-reconciled-owners-published = Owning-folk au-chanya reconcile from config.yaml/--owner to manifest boseg start
boot-reconciled-owners-manifest-failed = Du no pensa reconcile owning-folk to manifest boseg start
boot-no-root-entity = No root entity register fo default config root
boot-default-root-config-populated = Default config root au-chanya fill
boot-default-root-config-populate-failed = Du no pensa fill da default config root
boot-entity-load-processed = Entity plugin au-chanya load
plugin-envelope-local-recipient-unknown = Plugin envelope: local recipient no know; au-skip
plugin-envelope-local-dispatch-start = Plugin envelope: local dispatch au-start
plugin-envelope-local-dispatch-finish = Plugin envelope: local dispatch au-finish
plugin-envelope-local-dispatch-failed = Plugin envelope: local dispatch fail
plugin-envelope-create-requests-ignored = Plugin envelope: create request ignore without side-effect context
ma-create-entity-already-exists = ma_create_entity: entity exist fo; keep current entity
ma-create-entity-kind-missing = ma_create_entity: kind no kowl registry; au-skip
ma-create-entity-invalid-behaviour = ma_create_entity: behaviour reference no valid; au-skip
crud-message-rejected = CRUD message au-chanya reject
inbox-message-rejected = Inbox message au-chanya reject

runtime-root-published = Runtime root au-chanya publish to IPNS
runtime-root-publish-failed = Fail au-chanya publish runtime root to IPNS
runtime-root-publish-timeout = Runtime root IPNS publish au-timeout
root-cid-persist-failed = Fail persist root_cid to config
