# ma-runtime – Kriolu
lang-name = Kriolu

own-did-published = Dokumentu DID propiu publikadu na IPNS
own-did-publish-failed = Ka konsigui publiká dokumentu DID propiu
own-did-publish-timeout = Publikason di dokumentu DID propiu xpiradu dipus di 2 minutu
started = ma runtime kumesadu
shutdown-requested = Desligamentu pedidu
closing-endpoint = Fechandu pontu di iroh...
shutdown-complete = Desligamentu konpletu
status-listening = Sèrvidor di stadu sta skuta
ipfs-message-rejected = Mensajen IPFS rejitadu
ctrlc-handler-failed = Manijadór Ctrl-C falhadu
node-connected = Nodu ligadu a protokolu
received-encrypted-ma-msg = Risibidu ma-msg enkriptadu na /ma/ipfs/0.0.1
ping-received = :ping risibidu, mandandu :pong
did-publish-request-received = Risibidu pedidu di publikason di dokumentu DID
document-published = Dokumentu publikadu
did-publish-cid-reply-sent = Risposta CID pa publikason DID mandadu
did-publish-resolve-failed = Ka konsigui rezolvi rimitentu pa entregá risposta ipfs-publish
ipfs-store-request-received = Risibidu pedidu di armazenamentu IPFS
ipfs-stored = Konteúdu armazenadu na IPFS
ipfs-store-cid-reply-sent = Risposta CID mandadu
ipfs-store-resolve-failed = Ka konsigui rezolvi rimitentu pa entregá risposta ipfs-store

# Entity dispatch
bootstrap-complete = Bootstrap konpletu
entity-loaded = Plugin di entidadi kargadu
entity-load-failed = Ka konsigui kargá plugin di entidadi
root-list-entities = #root: listá entidadi
entity-created = Entidadi kriadu
entity-reloaded = Plugin di entidadi kargadu di novu
entity-deleted = Entidadi eliminadu
entity-states-saving = Gravandu stadu di entidadi na IPFS
entity-state-saving = Gravandu stadu di entidadi
entity-state-saved = Stadu di entidadi gravadu
entity-state-empty = Plugin retornadu stadu vaziu, saltandu
entity-states-saved = Stadu di entidadi gravadu

# First-run auto-init

# Ownership / claim
runtime-claimed = Runtime reklamadu.

# Protected root elements
refuse-delete-root = Resuzandu firmimenti eliminá elementu raiz obrigatóriu
runtime-claim-persisted = Proprietáriu skrividu na konfigurason.


# Namespace creation (:create)
crud-message-received = Mensajen CRUD resibidu
crud-acl-updated = ACL di transporte raiz atualizada

# CRUD validation errors
cidv1-required = valór ten k'es un CIDv1 pur (kumesa ku 'b'; CIDv0 'Qm…' ka ta aceitu)
config-key-protected = xavi di config '%key%' sta protejidu
config-key-no-delete = ka da eliminá xavi di config '%key%' di daemon
config-key-not-manifest = xavi di config '%key%' ka é un xavi di manifest config konxidu
wrong-crud-protocol = protokolu CRUD eradu: %type%
entity-name-invalid = nomi di entity ten di ser UTF-8 imprimivel
reserved-entity-name = nomi di entity '%name%' ta rezervadu
genesis-kind-owner-only = Sô proprietáriu di runtime ta pode kria un entity di tipu genesis
routing-prefix-invalid = Prefisu di rutamentu ka validu; uza un kadea ka vaziu sen '#', '/' ô spasu

# IPv6 config
ipv6-enabled = IPv6 ativadu — ligadu a IPv4 i IPv6 na mes ora
ipv6-disabled = IPv6 dizativadu — só IPv4 ta ligadu (restart é nesesáriu pa reativá)
ipv6-enable-restart-required = Guardadu. Restart é nesesáriu pa kes mudansa entrá n'vigor.
ipv6-enable-unchanged = ipv6_enable djá sta definidu pa kel valor — sem mudansa.

# Xaves novas
boot-default-root-config-populate-failed = Ka konsiguidu inxí raíz di config predefinidu
boot-default-root-config-populated = Raíz di config predefinidu inxídu
boot-entity-load-processed = Plugin di entity karregadu
boot-group-load-failed = Ka konsiguidu karrega grupu na arancada
boot-group-loaded-into-cache = Grupu karregadu pa cache
boot-kinds-overlay-applied = Kinds overlay aplikadu
boot-kinds-overlay-no-change = Kinds overlay ka fazi nenun mudansa na manifest
boot-load-manifest-for-acl-cache-failed = Ka konsiguidu karrega manifest pa inxí cache di ACL
boot-minimal-manifest-bootstrapped = Manifest mínumu arrancadu
boot-minimal-manifest-not-found = Ka atxadu nenun runtime root CID na IPNS; arrancándu manifest mínumu
boot-no-root-entity = Ninhun root entity registadu pa raíz di config predefinidu
boot-reconciled-owners-manifest-failed = Ka konsiguidu rekonsiliá proprietárius na manifest na arancada
boot-reconciled-owners-persist-failed = Ka konsiguidu gurdá proprietárius rekonsiliadu pa config.yaml
boot-reconciled-owners-published = Proprietárius rekonsiliadu di config.yaml/--owner na manifest na arancada
boot-root-acl-load-cache-failed = Ka konsiguidu karrega ACL raíz na arancada
boot-root-acl-load-failed = Ka konsiguidu karrega ACL raíz di manifest
boot-root-acl-loaded-from-manifest = ACL di porta di transporte raíz karregadu di manifest
boot-root-acl-loaded-into-cache = ACL raíz karregadu pa cache
bootstrap-acl-published = Nó di ACL pubikadu
bootstrap-endpoint-close-stuck = Endpoint inda prisu pa tarefas na voo dipus di 10 s; largadu sen fechamentu eleganti
bootstrap-endpoint-close-timeout = Fechamentu di endpoint esgotadu dipus di 5 s; forzadu saída
bootstrap-entity-lifecycle-update-failed = Ka konsiguidu screvê atualizason di lifecycle di entity na IPFS
bootstrap-entity-lifecycle-updated = Lifecycle di entity atualizada na IPFS
bootstrap-entity-node-shutdown-updated = Nó di entity atualizado na encerramento
bootstrap-entity-published = Nó di entity pubikadu
bootstrap-entity-registering-prepublished = Registándu entity dja pubikadu anteriormenti
bootstrap-entity-registry-fetch-failed = Ka konsiguidu buská nó di entity
bootstrap-entity-registry-kind-extends-failed = Ka konsiguidu resolvê cadeia di extends di kind
bootstrap-entity-registry-kind-fetch-failed = Ka konsiguidu buská nó di kind
bootstrap-entity-registry-kind-missing = Kind ka atxadu na manifest; saltándu entity
bootstrap-entity-registry-not-in-manifest = Entity na registry mas ka na manifest; saltándu
bootstrap-entity-state-save-failed = Ka konsiguidu gurdá estados di entity
bootstrap-entity-state-shutdown-aborted = Encerramento aborto; runtime fica ativu pa estado podê sê guardadu na prósimu tentativu di encerramento
bootstrap-entity-state-update-fetch-failed = Ka konsiguidu buská nó di entity pa atualizason di estado
bootstrap-envelope-delivery-failed = Entrega di envelope di plugin falhou; largándu envelope
bootstrap-envelope-open-failed = Envelope di plugin: abertura di outbox falhou; largándu envelope
bootstrap-group-published = Nó di grupu pubikadu
bootstrap-kind-published = Nó di kind pubikadu
bootstrap-kind-registry-extends-failed = Ka konsiguidu resolvê cadeia di extends di kind pa registry
bootstrap-kind-registry-fetch-log-failed = Ka konsiguidu buská nó di kind pa registry
bootstrap-kind-registry-hydrated = Registry di kind hidratadu di manifest
bootstrap-kinds-overlay-pin-update-failed = Pin/update falhou dipus di kinds overlay
bootstrap-kinds-overlay-published = Manifest di runtime pubikadu dipus di kinds overlay
bootstrap-kinds-tree-published = Árvuri di kinds di runtime pubikada
bootstrap-lifecycle-manifest-pin-update-failed = Pin/update falhou dipus di guardamentu di lifecycle
bootstrap-lifecycle-manifest-publish-failed = Ka konsiguidu publiká manifest dipus di transisons di lifecycle
bootstrap-lifecycle-manifest-published = Manifest atualizado pubikadu dipus di transisons di lifecycle
bootstrap-manifest-fetch-failed = Ka konsiguidu buská manifest di runtime
bootstrap-minimal-manifest-failed = Ka konsiguidu arrancá manifest mínumu
bootstrap-remote-root-pin-confirmed = Pin di raíz remotu konfirmadu
bootstrap-remote-root-pin-misconfigured = Pinning di raíz remotu mal konfiguradu
bootstrap-root-acl-published = ACL di porta di transporte raíz pubikadu
bootstrap-root-cid-shutdown-persist-failed = Ka konsiguidu gurdá root_cid durante encerramento
bootstrap-root-cid-shutdown-publish-failed = Pubikason di runtime_ipns durante encerramento falhou
bootstrap-root-cid-shutdown-publish-succeeded = Pubikason di runtime_ipns durante encerramento konsiguidu
bootstrap-root-cid-shutdown-publish-timeout = Pubikason di runtime_ipns durante encerramento esgotadu
bootstrap-root-pin-replacement-failed = Kontinuándu dipus di falhamentu na substituison di pin di raíz remotu
bootstrap-root-pin-update-failed = Pin/update falhou dipus di bootstrap
bootstrap-runtime-manifest-published = Manifest raíz di runtime pubikadu
crud-message-rejected = Mensagem CRUD rejeitadu
entity-reload-current-node-load-failed = Ka konsiguidu karrega nó di entity atual antis di rekarregamentu; mantendo plugin atual
entity-reload-failed = Entity falhadu pa rekarrega; deskarregándu até prósimu rekarregamentu
entity-reload-kind-extends-failed = Ka konsiguidu resolvê cadeia di extends di kind durante rekarregamentu di entity
entity-reload-kind-fetch-failed = Ka konsiguidu buská nó di kind durante rekarregamentu di entity
entity-reload-kind-lookup-failed = Ka konsiguidu karrega manifest pa buscá kind durante rekarregamentu di entity
entity-reload-kind-missing = Kind ka atxadu na manifest; ka konsiguidu rekarregá entity
entity-reload-manifest-state-update-failed = Ka konsiguidu atualizá manifest ku estado atual antis di rekarregamentu; mantendo plugin atual
entity-reload-skipped = Rekarregamentu di entity saltadu pamodi porta di rekarregamentu fechadu
entity-reload-started = Rekarregamentu di entity komeçadu
entity-reload-state-persist-failed = Ka konsiguidu gurdá estado atual antis di rekarregamentu; mantendo plugin atual
entity-reload-state-produced-failed = Ka konsiguidu gurdá estado produzidu durante rekarregamentu
entity-reloaded-manifest-update-failed = Ka konsiguidu atualizá entity rekarregadu na manifest
entity-reloaded-manifest-updated = Entity rekarregadu atualizado na manifest
inbox-message-rejected = Mensagem di inbox rejeitadu
ma-create-entity-already-exists = ma_create_entity: entity dja existe; mantendo entity atual
ma-create-entity-invalid-behaviour = ma_create_entity: referência di behaviour inválidu; saltadu
ma-create-entity-kind-missing = ma_create_entity: kind ka na registry; saltadu
manifest-pin-update-failed = Manifest pin_update falhou
plugin-envelope-build-failed = Envelope di plugin: ka konsiguidu construí mensagem; saltadu
plugin-envelope-create-requests-ignored = Envelope di plugin: pedidus di kriason ignoradu sen kontestu di side-effect
plugin-envelope-local-dispatch-failed = Envelope di plugin: despachamentu lokal falhou
plugin-envelope-local-dispatch-finish = Envelope di plugin: despachamentu lokal terminadu
plugin-envelope-local-dispatch-start = Envelope di plugin: despachamentu lokal komeçadu
plugin-envelope-local-gate-closed = Envelope di plugin: porta di despachamentu lokal fechadu
plugin-envelope-local-recipient-unknown = Envelope di plugin: destinatáriu lokal deskonxidu; saltadu
plugin-envelope-local-timeout = Envelope di plugin: despachamentu lokal esgotadu
plugin-envelope-recipient-invalid = Envelope di plugin: DID di destinatáriu inválidu; saltadu
plugin-envelope-remote-limit = Envelope di plugin: limiti di entrega remotu atingidu; envelope largadu
plugin-outbox-congested = Outbox di plugin kongestionadu; envelopes podê sê largadu si kanal inxí
plugin-outbox-drain-limit = Orçamentu di drain di outbox di plugin esgotadu; adiándu envelopes restantis
schedule-dispatch-firing = Despachamentu agendadu disparandu
schedule-entity-not-found = Despachamentu agendadu: entity ka atxadu
schedule-random-chain-stopped = Cadeia di agendamentu aletóriu parado: substituído pur definison mais nova
schedule-random-create-failed = Ka konsiguidu kriá prósimu trabalhu aletóriu
schedule-random-reschedule-failed = Ka konsiguidu reagendá trabalhu aletóriu
schedule-stale-dispatch-skipped = Despachamentu agendadu saltadu: agendamentu obsoletu
scheduled-dispatch-error = Eru di despachamentu agendadu
scheduled-dispatch-manifest-writer-unavailable = Despachamentu agendadu: scritor di manifest ka prontu; estado di entity fica na spera

runtime-root-published = Raís di runtime publikadu na IPNS
runtime-root-publish-failed = Pubikason di raís di runtime na IPNS falhou
runtime-root-publish-timeout = Pubikason di raís di runtime na IPNS esgotadu
root-cid-persist-failed = Ka konsiguidu gurdá root_cid na config
