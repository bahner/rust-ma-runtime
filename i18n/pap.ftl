# ma-runtime – Papiamentu
lang-name = Papiamentu

own-did-published = Dokumentu DID propio a keda publika na IPNS
own-did-publish-failed = No a logra publica dokumentu DID propio
own-did-publish-timeout = Publikashon di dokumentu DID propio a expira despues di 2 minit
started = ma runtime a kuminsá
shutdown-requested = Apagamento a keda pidi
closing-endpoint = Serrando punto di iroh...
shutdown-complete = Apagamento kompleto
status-listening = Sèrber di status ta skiucha
ipfs-message-rejected = Mensahe IPFS a keda rekasá
ctrlc-handler-failed = Handler Ctrl-C a fayá
node-connected = Nodo a konektá na protokol
received-encrypted-ma-msg = A risibí ma-msg enkriptá riba /ma/ipfs/0.0.1
ping-received = :ping a keda risibí, mandando :pong
did-publish-request-received = A risibí petishon pa publica dokumentu DID
document-published = Dokumentu a keda publika
did-publish-cid-reply-sent = Respuesta CID pa publikashon DID a keda mandá
did-publish-resolve-failed = No por resolbe mandado pa entregá respuesta ipfs-publish
ipfs-store-request-received = A risibí petishon di almacenamentu IPFS
ipfs-stored = Kontenido a keda almacená na IPFS
ipfs-store-cid-reply-sent = Respuesta CID a keda mandá
ipfs-store-resolve-failed = No por resolbe mandado pa entregá respuesta ipfs-store

# Entity dispatch
bootstrap-complete = Bootstrap kompleto
entity-loaded = Plugin di entidad a keda kargá
entity-load-failed = No a logra karga plugin di entidad
root-list-entities = #root: lista entidad
entity-created = Entidad a keda kreá
entity-reloaded = Plugin di entidad a keda kargá di nobo
entity-deleted = Entidad a keda borá
entity-states-saving = Guardando estadonan di entidad na IPFS
entity-state-saving = Guardando estado di entidad
entity-state-saved = Estado di entidad a keda guardá
entity-state-empty = Plugin a bolbe estado bashi, brinká
entity-states-saved = Estadonan di entidad a keda guardá

# First-run auto-init

# Ownership / claim
runtime-claimed = Runtime a keda reklamá.

# Protected root elements
refuse-delete-root = Rekasando eliminá elemento raís rekerí
runtime-claim-persisted = Dueño a keda skirbí na konfigurashon.


# Namespace creation (:create)
crud-message-received = Mensahe CRUD risibí
crud-acl-updated = Root transport ACL aktualisá

# CRUD validation errors
cidv1-required = e balor mester ta un CIDv1 puur (kuminsá ku 'b'; CIDv0 'Qm…' no ta aceptá)
config-key-protected = e yabi di config '%key%' ta protehá
config-key-no-delete = e yabi di config '%key%' di daemon no por wòrdu borá
config-key-not-manifest = e yabi di config '%key%' no ta un yabi di manifest config konosí
wrong-crud-protocol = protokòl CRUD rong: %type%
entity-name-invalid = number di entity mester ta UTF-8 printabel
reserved-entity-name = number di entity '%name%' ta reserva
genesis-kind-owner-only = Solamente un dueño di runtime por krea un entity di tipo genesis
routing-prefix-invalid = Prefijo di ruta no ta válido; usa un kadena no bashí sin '#', '/' ni spasio

# IPv6 config
ipv6-enabled = IPv6 habilitá — tá bind ku IPv4 i IPv6 tur dos
ipv6-disabled = IPv6 a wordu desaktivá — ta bind solamente IPv4 (restart ta nesesario pa re-aktivá)
ipv6-enable-restart-required = Guardá. Restart ta nesesario pa e kambio aki drenta na vigor.
ipv6-enable-unchanged = ipv6_enable ta kaba seteá na e valor ei — sin kambio.

entity-reload-skipped = Rekarga di entity a keda bringká pasobra e pòrtchi di rekarga ta sierá
entity-reload-started = Rekarga di entity a kuminsá
entity-reload-kind-lookup-failed = No a logra cargá manifest pa búskeda di kind durante e rekarga di entity
entity-reload-kind-missing = Kind no a haña den manifest; no por rekargá entity
entity-reload-kind-fetch-failed = No a logra haña kind node durante e rekarga di entity
entity-reload-kind-extends-failed = No a logra resolbé e kadena extends di kind durante e rekarga di entity
entity-reload-manifest-state-update-failed = No a logra aktualisá manifest ku estado actual promé ku rekarga; ta kibra e plugin actual
entity-reload-state-persist-failed = No a logra kibra e estado actual promé ku rekarga; ta kibra e plugin actual
entity-reload-current-node-load-failed = No a logra cargá e entity node actual promé ku rekarga; ta kibra e plugin actual
entity-reload-failed = Entity no a logra rekargá; ta kita te ku e siguiente rekarga
entity-reload-state-produced-failed = No a logra kibra e estado produší durante rekarga
entity-reloaded-manifest-updated = Entity rekargá a keda aktualisá den manifest
entity-reloaded-manifest-update-failed = No a logra aktualisá e entity rekargá den manifest
bootstrap-remote-root-pin-misconfigured = Remote root pinning ta konfigurá mal
bootstrap-remote-root-pin-confirmed = Remote root pin a keda konfirmá
bootstrap-kinds-tree-published = Runtime kinds boom a keda publiká
bootstrap-kinds-overlay-pin-update-failed = Pin/update no a logra despues di kinds overlay
bootstrap-kinds-overlay-published = Runtime manifest a keda publiká despues di kinds overlay
bootstrap-runtime-manifest-published = Runtime root manifest a keda publiká
bootstrap-root-pin-replacement-failed = Ta kontinuá despues di un fayo den reemplaso di e remote root pin
bootstrap-root-pin-update-failed = Pin/update no a logra despues di bootstrap
bootstrap-kind-published = Kind node a keda publiká
bootstrap-entity-registering-prepublished = Ta registrá entity pre-publiká
bootstrap-entity-published = Entity node a keda publiká
bootstrap-acl-published = ACL node a keda publiká
bootstrap-group-published = Grupo node a keda publiká
bootstrap-root-acl-published = Root transport-gate ACL a keda publiká
bootstrap-kind-registry-hydrated = Kind registry a keda yená for di manifest
bootstrap-lifecycle-manifest-pin-update-failed = Pin/update no a logra despues di e kibramento di lifecycle
bootstrap-lifecycle-manifest-published = Manifest aktualisá a keda publiká despues di transishonnan di lifecycle
bootstrap-lifecycle-manifest-publish-failed = No a logra publiká manifest despues di transishonnan di lifecycle
bootstrap-entity-lifecycle-updated = Lifecycle di entity a keda aktualisá den IPFS
bootstrap-entity-lifecycle-update-failed = No a logra skibi e aktualisashon di lifecycle di entity pa IPFS
bootstrap-entity-node-shutdown-updated = Entity node a keda aktualisá na e momentu di sieramentu
bootstrap-entity-registry-not-in-manifest = Entity ta den registry pero no den manifest; ta saltá
plugin-outbox-drain-limit = Presupuesto di drain di plugin outbox a keda agotá; ta diferí envelopenan restante
plugin-outbox-congested = Plugin outbox kongesthoná; envelopenan por keda larsá si kanal yena
plugin-envelope-local-gate-closed = Envelope di plugin: pòrtchi di despashamentu lokal ta sierá
plugin-envelope-local-timeout = Envelope di plugin: despashamentu lokal a keda agotá
plugin-envelope-recipient-invalid = Envelope di plugin: DID di resibidor no ta válido; a keda saltá
plugin-envelope-build-failed = Envelope di plugin: no a logra konstruí mensahe; a keda saltá
plugin-envelope-remote-limit = Envelope di plugin: limiti di entrega remoto a keda yegá; envelope a keda larsá
scheduled-dispatch-error = Error di despashamentu planifiká
scheduled-dispatch-manifest-writer-unavailable = Despashamentu planifiká: eskiribidor di manifest no ta listó; estado di entity ta keda pendiente
manifest-pin-update-failed = Manifest pin_update no a logra
bootstrap-kind-registry-fetch-log-failed = No a logra haña kind node pa registry
bootstrap-entity-state-update-fetch-failed = No a logra haña entity node pa e aktualisashon di estado
schedule-stale-dispatch-skipped = Despashamentu planifiká a keda bringká: planifikashon vieu
schedule-random-reschedule-failed = No a logra replanifiká trabou aleatoria
schedule-random-create-failed = No a logra krea e siguiente trabou aleatoria
schedule-random-chain-stopped = Kadena di planifikashon aleatoria a pará: a keda reemplasá door di definishon mas nobo
schedule-entity-not-found = Despashamentu planifiká: entity no a haña
schedule-dispatch-firing = Despashamentu planifiká ta disparando
bootstrap-kind-registry-extends-failed = No a logra resolbé e kadena extends di kind pa registry
bootstrap-entity-registry-fetch-failed = No a logra haña entity node
bootstrap-entity-registry-kind-missing = Kind no a haña den manifest; ta saltá entity
bootstrap-entity-registry-kind-fetch-failed = No a logra haña kind node
bootstrap-entity-registry-kind-extends-failed = No a logra resolbé e kadena extends di kind
bootstrap-manifest-fetch-failed = No a logra haña runtime manifest
bootstrap-minimal-manifest-failed = No a logra habrí manifest minimo
bootstrap-entity-state-save-failed = No a logra kibra e estadonan di entity
bootstrap-entity-state-shutdown-aborted = Sieramentu a keda anulá; runtime ta keda aktibo pa e estado por keda kibra na e siguiente intento di sieramentu
bootstrap-root-cid-shutdown-persist-failed = No a logra kibra root_cid durante sieramentu
bootstrap-root-cid-shutdown-publish-succeeded = Publikashon di runtime_ipns durante sieramentu a logra
bootstrap-root-cid-shutdown-publish-failed = Publikashon di runtime_ipns durante sieramentu no a logra
bootstrap-root-cid-shutdown-publish-timeout = Publikashon di runtime_ipns durante sieramentu a keda agotá
bootstrap-endpoint-close-timeout = E seramentu di endpoint a keda agotá despues di 5 s; ta forsa salida
bootstrap-endpoint-close-stuck = Endpoint ta keda teni door di tasknan den vuelo despues di 10 s; a keda drenta sin un seramento elegante
bootstrap-envelope-delivery-failed = E entrega di envelope di plugin no a logra; envelope a keda larsá
bootstrap-envelope-open-failed = Envelope di plugin: e habrimentu di outbox no a logra; envelope a keda larsá
boot-minimal-manifest-not-found = No a haña ningun runtime root CID den IPNS; ta habrí manifest minimo
boot-minimal-manifest-bootstrapped = Manifest minimo a keda habrí
boot-kinds-overlay-no-change = Kinds overlay no a hasi ningun kambio na manifest
boot-kinds-overlay-applied = Kinds overlay a keda apliká
boot-load-manifest-for-acl-cache-failed = No a logra cargá manifest pa yena e cache di ACL
boot-root-acl-loaded-from-manifest = Root transport-gate ACL a keda cargá for di manifest
boot-root-acl-load-failed = No a logra cargá root ACL for di manifest
boot-group-loaded-into-cache = Grupo a keda cargá den cache
boot-group-load-failed = No a logra cargá grupo na e momentu di start
boot-root-acl-loaded-into-cache = Root ACL a keda cargá den cache
boot-root-acl-load-cache-failed = No a logra cargá root ACL na e momentu di start
boot-reconciled-owners-persist-failed = No a logra kibra propietarionan rekonsiliá pa config.yaml
boot-reconciled-owners-published = Propietarionan a keda rekonsiliá for di config.yaml/--owner den manifest na e momentu di start
boot-reconciled-owners-manifest-failed = No a logra rekonsiliá propietarionan den manifest na e momentu di start
boot-no-root-entity = Ningun root entity a keda registrá pa e default config root
boot-default-root-config-populated = E default config root a keda yená
boot-default-root-config-populate-failed = No a logra yena e default config root
boot-entity-load-processed = Plugin di entity a keda cargá
plugin-envelope-local-recipient-unknown = Envelope di plugin: resibidor lokal deskonosí; a keda saltá
plugin-envelope-local-dispatch-start = Envelope di plugin: despashamentu lokal a kuminsá
plugin-envelope-local-dispatch-finish = Envelope di plugin: despashamentu lokal a keda terminá
plugin-envelope-local-dispatch-failed = Envelope di plugin: despashamentu lokal no a logra
plugin-envelope-create-requests-ignored = Envelope di plugin: petishonnan di kreashon a keda ignorá sin konteksto di side-effect
ma-create-entity-already-exists = ma_create_entity: entity ta ekzistí caba; ta kibra e entity actual
ma-create-entity-kind-missing = ma_create_entity: kind no ta den registry; a keda saltá
ma-create-entity-invalid-behaviour = ma_create_entity: referensia di behaviour no ta válido; a keda saltá
crud-message-rejected = Mensahe CRUD a keda rechazá
inbox-message-rejected = Mensahe di inbox a keda rechazá

runtime-root-published = Rais di runtime publiká na IPNS
runtime-root-publish-failed = Publikashon di rais di runtime na IPNS no a logra
runtime-root-publish-timeout = Publikashon di rais di runtime na IPNS a keda agotá
root-cid-persist-failed = No a logra kibra root_cid den config
