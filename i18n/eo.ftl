# ma-runtime – Esperanto
lang-name = Esperanto

own-did-published = Propra DID-dokumento publikigita al IPNS
own-did-publish-failed = Malsukcesis publikigi propran DID-dokumenton
own-did-publish-timeout = Publikigo de propra DID-dokumento eksvalidiĝis post 2 minutoj
started = ma rultempo ekfunkciis
shutdown-requested = Ĉesigo petita
closing-endpoint = Fermante iroh-finpunkton...
shutdown-complete = Ĉesigo kompleta
status-listening = Statusa servilo aŭskultas
ipfs-message-rejected = IPFS-mesaĝo malakceptita
ctrlc-handler-failed = Ctrl-C-traktilo malsukcesis
node-connected = Nodo konektita al protokolo
received-encrypted-ma-msg = Ricevita ĉifrita ma-msg sur /ma/ipfs/0.0.1
ping-received = :ping ricevita, sendante :pong
did-publish-request-received = Ricevita peto publikigi DID-dokumenton
document-published = Dokumento publikigita
did-publish-cid-reply-sent = CID-respondo por DID-publikigo sendita
did-publish-resolve-failed = Ne eblis solvi sendinton por liveri ipfs-publish-respondon
ipfs-store-request-received = Ricevita IPFS-stoka peto
ipfs-stored = Enhavo stokita en IPFS
ipfs-store-cid-reply-sent = CID-respondo sendita
ipfs-store-resolve-failed = Ne eblis solvi sendinton por liveri ipfs-store-respondon

# Entity dispatch
bootstrap-complete = Prastarigo kompleta
entity-loaded = Entiteca kromaĵo ŝargita
entity-load-failed = Malsukcesis ŝargi entitecan kromaĵon
root-list-entities = #root: listigi entitecojn
entity-created = Entiteco kreita
entity-reloaded = Entiteca kromaĵo reŝargita
entity-deleted = Entiteco forigita
entity-states-saving = Konservante entitecajn statojn al IPFS
entity-state-saving = Konservante entitecan staton
entity-state-saved = Entiteca stato konservita
entity-state-empty = Kromaĵo resendis malplenan staton, preterpasita
entity-states-saved = Entitecaj statoj konservitaj

# First-run auto-init

# Ownership / claim
runtime-claimed = Rultempo reklamita.

# Protected root elements
refuse-delete-root = Decideme rifuzas forigi bezonatan radikeron
runtime-claim-persisted = Posedanto registrita en agordo.


# Namespace creation (:create)
crud-message-received = CRUD-mesaĝo ricevita
crud-acl-updated = Radika transporta ACL ĝisdatigita

# CRUD validation errors
cidv1-required = la valoro devas esti nuda CIDv1 (komencas per 'b'; CIDv0 'Qm…' ne akceptata)
config-key-protected = la agorda ŝlosilo '%key%' estas protektita
config-key-no-delete = la daemon-agorda ŝlosilo '%key%' ne povas esti forigita
config-key-not-manifest = la agorda ŝlosilo '%key%' ne estas konata manifest-agorda ŝlosilo
wrong-crud-protocol = malĝusta CRUD-protokolo: %type%
entity-name-invalid = la nomo de entity devas esti presebla UTF-8
reserved-entity-name = la nomo de entity '%name%' estas rezervita
genesis-kind-owner-only = Nur posedanto de la rultempo rajtas krei entity de tipo genesis
routing-prefix-invalid = Nevalida enkursiga prefikso; uzu ne malplenan signoĉenon sen '#', '/' aŭ blankaj signoj

# IPv6 config
ipv6-enabled = IPv6 ebligita — ligante kaj IPv4 kaj IPv6
ipv6-disabled = IPv6 malŝaltita — nur IPv4 ligiĝas (restart necesas por reaktivigi)
ipv6-enable-restart-required = Konservita. Restart necesas por ke la ŝanĝo efiktu.
ipv6-enable-unchanged = ipv6_enable jam estas agordita al tiu valoro — neniu ŝanĝo.

boot-default-root-config-populate-failed = Malsukcesis plenigi la defaŭltan radikan agordon
boot-default-root-config-populated = Defaŭlta radika agordaro plenigita
boot-entity-load-processed = Entitaĵaj aldonaĵoj ŝarĝitaj
boot-group-load-failed = Malsukcesis ŝarĝi grupon dum ekfunkciigo
boot-group-loaded-into-cache = Grupo ŝarĝita en kaŝmemoron
boot-kinds-overlay-applied = Kinds-kovrilo aplikita
boot-kinds-overlay-no-change = Kinds-kovrilo ne ŝanĝis manifeston
boot-load-manifest-for-acl-cache-failed = Malsukcesis ŝarĝi manifeston por plenigi ACL-kaŝmemoron
boot-minimal-manifest-bootstrapped = Minimuma manifesto inicializita
boot-minimal-manifest-not-found = Radika CID de rultempo ne trovita en IPNS; inicializas minimuman manifeston
boot-no-root-entity = Neniu radika entitaĵo registrita por la defaŭlta radika agordaro
boot-reconciled-owners-manifest-failed = Malsukcesis kongrui posedantojn en manifesto dum ekfunkciigo
boot-reconciled-owners-persist-failed = Malsukcesis konservi kongruigitajn posedantojn en config.yaml
boot-reconciled-owners-published = Posedantoj kongruigitaj el config.yaml/--owner al manifesto dum ekfunkciigo
boot-root-acl-load-cache-failed = Malsukcesis ŝarĝi radikan ACL-on dum ekfunkciigo
boot-root-acl-load-failed = Malsukcesis ŝarĝi radikan ACL-on el manifesto
boot-root-acl-loaded-from-manifest = Radika transporta ACL ŝarĝita el manifesto
boot-root-acl-loaded-into-cache = Radika ACL ŝarĝita en kaŝmemoron
bootstrap-acl-published = ACL-nodo eldonita
bootstrap-endpoint-close-stuck = Finpunkto ankoraŭ tenata de rultantaj taskoj post 10 s; deviga fermiĝo
bootstrap-endpoint-close-timeout = Fermiĝo de finpunkto eksvalidiĝis post 5 s; deviga ĉeso
bootstrap-entity-lifecycle-update-failed = Malsukcesis skribi ĝisdatigitan vivociklon de entitaĵo al IPFS
bootstrap-entity-lifecycle-updated = Vivociklo de entitaĵo ĝisdatigita en IPFS
bootstrap-entity-node-shutdown-updated = Nodo de entitaĵo ĝisdatigita dum haltigo
bootstrap-entity-published = Nodo de entitaĵo eldonita
bootstrap-entity-registering-prepublished = Registrante antaŭeldonitan entitaĵon
bootstrap-entity-registry-fetch-failed = Malsukcesis alpreni nodon de entitaĵo
bootstrap-entity-registry-kind-extends-failed = Malsukcesis solvi kinds-etendan ĉenon
bootstrap-entity-registry-kind-fetch-failed = Malsukcesis alpreni kinds-nodon
bootstrap-entity-registry-kind-missing = Kind ne trovita en manifesto; entitaĵo preterpasita
bootstrap-entity-registry-not-in-manifest = Entitaĵo en registro sed ne en manifesto; preterpasita
bootstrap-entity-state-save-failed = Malsukcesis konservi statojn de entitaĵoj
bootstrap-entity-state-shutdown-aborted = Haltigo nuligita; rultempo restas aktiva por konservi staton en la sekva haltigo
bootstrap-entity-state-update-fetch-failed = Malsukcesis alpreni nodon de entitaĵo por ĝisdatigi staton
bootstrap-envelope-delivery-failed = Livero de aldonaĵkoverto malsukcesis; koverto forĵetita
bootstrap-envelope-open-failed = Aldonaĵkoverto: malsukcesis malfermi eligmesaĝkeston; koverto forĵetita
bootstrap-group-published = Gruponodo eldonita
bootstrap-kind-published = Kinds-nodo eldonita
bootstrap-kind-registry-extends-failed = Malsukcesis solvi kinds-etendan ĉenon por registro
bootstrap-kind-registry-fetch-log-failed = Malsukcesis alpreni kinds-nodon por registro
bootstrap-kind-registry-hydrated = Kinds-registro plenigita el manifesto
bootstrap-kinds-overlay-pin-update-failed = Alpingli/ĝisdatigi malsukcesis post kinds-kovrilo
bootstrap-kinds-overlay-published = Manifesto de rultempo eldonita post kinds-kovrilo
bootstrap-kinds-tree-published = Kinds-arbo de rultempo eldonita
bootstrap-lifecycle-manifest-pin-update-failed = Alpingli/ĝisdatigi malsukcesis post konservado de vivociklo
bootstrap-lifecycle-manifest-publish-failed = Malsukcesis eldoni manifeston post vivociklotransiroj
bootstrap-lifecycle-manifest-published = Ĝisdatigita manifesto eldonita post vivociklotransiroj
bootstrap-manifest-fetch-failed = Malsukcesis alpreni manifeston de rultempo
bootstrap-minimal-manifest-failed = Malsukcesis inicializii minimuman manifeston
bootstrap-remote-root-pin-confirmed = Fora radika alpinglado konfirmita
bootstrap-remote-root-pin-misconfigured = Fora radika alpinglado estas malĝuste agordita
bootstrap-root-acl-published = Radika transporta ACL eldonita
bootstrap-root-cid-shutdown-persist-failed = Malsukcesis konservi root_cid dum haltigo
bootstrap-root-cid-shutdown-publish-failed = Malsukcesis eldoni runtime_ipns dum haltigo
bootstrap-root-cid-shutdown-publish-succeeded = Eldono de runtime_ipns dum haltigo sukcesis
bootstrap-root-cid-shutdown-publish-timeout = Eldono de runtime_ipns dum haltigo eksvalidiĝis
bootstrap-root-pin-replacement-failed = Daŭrigas post eraro pri anstataŭigo de fora radika alpinglado
bootstrap-root-pin-update-failed = Alpingli/ĝisdatigi malsukcesis post ekfunkciigo
bootstrap-runtime-manifest-published = Radika manifesto de rultempo eldonita
crud-message-rejected = CRUD-mesaĝo malakceptita
entity-reload-current-node-load-failed = Malsukcesis alpreni aktualan nodon de entitaĵo antaŭ reŝarĝo; aktuala aldonaĵo konservita
entity-reload-failed = Reŝarĝo de entitaĵo malsukcesis; malŝaltita ĝis la sekva reŝarĝo
entity-reload-kind-extends-failed = Malsukcesis solvi kinds-etendan ĉenon dum reŝarĝo de entitaĵo
entity-reload-kind-fetch-failed = Malsukcesis alpreni kinds-nodon dum reŝarĝo de entitaĵo
entity-reload-kind-lookup-failed = Malsukcesis alpreni manifeston por kinds-serĉo dum reŝarĝo de entitaĵo
entity-reload-kind-missing = Kind ne trovita en manifesto; entitaĵo ne povas esti reŝarĝita
entity-reload-manifest-state-update-failed = Malsukcesis ĝisdatigi manifeston per aktuala stato antaŭ reŝarĝo; aktuala aldonaĵo konservita
entity-reload-skipped = Reŝarĝo de entitaĵo preterpasita ĉar reŝarĝopordego estas fermita
entity-reload-started = Reŝarĝo de entitaĵo komenciĝis
entity-reload-state-persist-failed = Malsukcesis konservi aktualan staton antaŭ reŝarĝo; aktuala aldonaĵo konservita
entity-reload-state-produced-failed = Malsukcesis konservi staton produktitan dum reŝarĝo
entity-reloaded-manifest-update-failed = Malsukcesis ĝisdatigi reŝarĝitan entitaĵon en manifesto
entity-reloaded-manifest-updated = Reŝarĝita entitaĵo ĝisdatigita en manifesto
inbox-message-rejected = Mesaĝo de ricevkesto malakceptita
ma-create-entity-already-exists = ma_create_entity: entitaĵo jam ekzistas; aktuala entitaĵo konservita
ma-create-entity-invalid-behaviour = ma_create_entity: nevalida kondutoreferenco; preterpasita
ma-create-entity-kind-missing = ma_create_entity: kinds mankas en registro; preterpasita
manifest-pin-update-failed = Manifesta pin_update malsukcesis
plugin-envelope-build-failed = Aldonaĵkoverto: konstruo de mesaĝo malsukcesis; preterpasita
plugin-envelope-create-requests-ignored = Aldonaĵkoverto: kreadpetoj ignorataj sen flankefiktkonteksto
plugin-envelope-local-dispatch-failed = Aldonaĵkoverto: loka sendado malsukcesis
plugin-envelope-local-dispatch-finish = Aldonaĵkoverto: loka sendado finiĝis
plugin-envelope-local-dispatch-start = Aldonaĵkoverto: loka sendado komenciĝis
plugin-envelope-local-gate-closed = Aldonaĵkoverto: loka sendadopordego estas fermita
plugin-envelope-local-recipient-unknown = Aldonaĵkoverto: nekonata loka ricevanto; preterpasita
plugin-envelope-local-timeout = Aldonaĵkoverto: loka sendado eksvalidiĝis
plugin-envelope-recipient-invalid = Aldonaĵkoverto: nevalida DID de ricevanto; preterpasita
plugin-envelope-remote-limit = Aldonaĵkoverto: fora liverolimo atingita; koverto forĵetita
plugin-outbox-congested = Eligkesto de aldonaĵo estas ŝtopita; kovertoj povas esti forĵetitaj se la kanalo pleniĝas
plugin-outbox-drain-limit = Eligkesta malpleniga buĝeto de aldonaĵo eluzita; restantaj kovertoj prokrastitaj
schedule-dispatch-firing = Planita sendado en progreso
schedule-entity-not-found = Planita sendado: entitaĵo ne trovita
schedule-random-chain-stopped = Hazarda planita ĉeno haltigita: anstataŭigita per pli nova difino
schedule-random-create-failed = Malsukcesis krei la sekvan hazardan taskon
schedule-random-reschedule-failed = Malsukcesis replaniti hazardan taskon
schedule-stale-dispatch-skipped = Planita sendado preterpasita: malfreŝa plano
scheduled-dispatch-error = Eraro dum planita sendado
scheduled-dispatch-manifest-writer-unavailable = Planita sendado: manifesto-skribanto ne preta; stato de entitaĵo atendas

runtime-root-published = Runtime-radiko eldonita al IPNS
runtime-root-publish-failed = Malsukcesis eldoni la runtime-radikon al IPNS
runtime-root-publish-timeout = Eldono de la runtime-radiko al IPNS eksvalidiĝis
root-cid-persist-failed = Malsukcesis konservi root_cid en config
