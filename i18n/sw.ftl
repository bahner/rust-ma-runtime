# ma-runtime – Kiswahili
lang-name = Kiswahili

own-did-published = Hati yangu ya DID imechapishwa kwenye IPNS
own-did-publish-failed = Imeshindwa kuchapisha hati yangu ya DID
own-did-publish-timeout = Uchapishaji wa hati yangu ya DID ulipita muda baada ya dakika 2
started = ma runtime imeanza
shutdown-requested = Ombi la kuzima limepokelewa
closing-endpoint = Inafunga iroh endpoint...
shutdown-complete = Kuzima kumekamilika
status-listening = Seva ya hali inasikia
ipfs-message-rejected = Ujumbe wa IPFS umekataliwa
ctrlc-handler-failed = Mshughulikiaji wa Ctrl-C umeshindwa
node-connected = Nodi imeunganishwa na itifaki
received-encrypted-ma-msg = Ujumbe wa ma uliofichwa umepokelewa kwenye /ma/ipfs/0.0.1
ping-received = :ping imepokelewa, inatuma :pong
did-publish-request-received = Ombi la kuchapisha hati ya DID limepokelewa
document-published = Hati imechapishwa
did-publish-cid-reply-sent = Jibu la CID la uchapishaji wa DID limetumwa
did-publish-resolve-failed = Imeshindwa kutatua mtumaji ili kutoa jibu la ipfs-publish
ipfs-store-request-received = Ombi la kuhifadhi IPFS limepokelewa
ipfs-stored = Maudhui yamehifadhiwa kwenye IPFS
ipfs-store-cid-reply-sent = Jibu la CID limetumwa
ipfs-store-resolve-failed = Imeshindwa kutatua mtumaji ili kutoa jibu la ipfs-store

# Usambazaji wa huluki
bootstrap-complete = Bootstrap imekamilika
entity-loaded = Programu jalizi ya huluki imepakiwa
entity-load-failed = Imeshindwa kupakia programu jalizi ya huluki
root-list-entities = #root: orodha ya huluki
entity-created = Huluki imeundwa
entity-reloaded = Programu jalizi ya huluki imepakiwa upya
entity-deleted = Huluki imefutwa
entity-states-saving = Inahifadhi hali za huluki kwenye IPFS
entity-state-saving = Inahifadhi hali ya huluki
entity-state-saved = Hali ya huluki imehifadhiwa
entity-state-empty = Programu jalizi ilirudisha hali tupu, kuhifadhi kunarukwa
entity-states-saved = Hali za huluki zimehifadhiwa

# Uanzishaji wa kwanza / auto-init

# Umiliki
runtime-claimed = Runtime imesajiliwa.

# Vipengele vya msingi vilivyolindwa
refuse-delete-root = Ninakataa kabisa kufuta kipengele cha msingi kinachohitajika
runtime-claim-persisted = Mmiliki ameandikwa kwenye usanidi.


# Namespace creation (:create)
crud-message-received = Ujumbe wa CRUD umepokelewa
crud-acl-updated = ACL ya usafirishaji mzizi imesasishwa

# CRUD validation errors
cidv1-required = thamani lazima iwe CIDv1 safi (inaanza na 'b'; CIDv0 'Qm…' haikubaliwi)
config-key-protected = funguo ya config '%key%' inalindwa
config-key-no-delete = funguo ya config ya daemon '%key%' haiwezi kufutwa
config-key-not-manifest = funguo ya config '%key%' si funguo inayojulikana ya manifest config
wrong-crud-protocol = itifaki mbaya ya CRUD: %type%
entity-name-invalid = jina la entity lazima liwe UTF-8 linaloweza kuchapishwa
reserved-entity-name = jina la entity '%name%' limehifadhiwa
genesis-kind-owner-only = Ni mmiliki wa runtime pekee anayeweza kuunda entity ya aina ya genesis
routing-prefix-invalid = Kiambishi cha njia si sahihi; tumia mwandishi usio tupu bila '#', '/' au nafasi

# IPv6 config
ipv6-enabled = IPv6 imewezeshwa — inaunganisha IPv4 na IPv6 zote mbili
ipv6-disabled = IPv6 imezimwa — IPv4 peke yake inaunganishwa (kuanzisha upya kunahitajika ili kuwezesha tena)
ipv6-enable-restart-required = Imehifadhiwa. Kuanzisha upya kunahitajika ili mabadiliko haya yaanze kutumika.
ipv6-enable-unchanged = ipv6_enable tayari imewekwa kwa thamani hiyo — hakuna mabadiliko.

boot-default-root-config-populate-failed = Imeshindwa kujaza usanidi wa mzizi chaguo-msingi
boot-default-root-config-populated = Usanidi wa mzizi chaguo-msingi umejazwa
boot-entity-load-processed = Programu-jalizi za huluki zimepakiwa
boot-group-load-failed = Imeshindwa kupakia kikundi wakati wa kuwasha
boot-group-loaded-into-cache = Kikundi kimepakiwa kwenye akiba
boot-kinds-overlay-applied = Mfuniko wa Kinds umetumika
boot-kinds-overlay-no-change = Mfuniko wa Kinds haukubadilisha muhtasari
boot-load-manifest-for-acl-cache-failed = Imeshindwa kupakia muhtasari kujaza akiba ya ACL
boot-minimal-manifest-bootstrapped = Muhtasari wa chini kabisa umewashwa
boot-minimal-manifest-not-found = CID ya mzizi wa wakati wa uendeshaji haikupatikana katika IPNS; inawasha muhtasari wa chini kabisa
boot-no-root-entity = Hakuna huluki ya mzizi iliyosajiliwa kwa usanidi wa mzizi chaguo-msingi
boot-reconciled-owners-manifest-failed = Imeshindwa kupatanisha wamiliki katika muhtasari wakati wa kuwasha
boot-reconciled-owners-persist-failed = Imeshindwa kuhifadhi wamiliki waliopatanishwa katika config.yaml
boot-reconciled-owners-published = Wamiliki kutoka config.yaml/--owner wamepatanishwa katika muhtasari wakati wa kuwasha
boot-root-acl-load-cache-failed = Imeshindwa kupakia ACL ya mzizi wakati wa kuwasha
boot-root-acl-load-failed = Imeshindwa kupakia ACL ya mzizi kutoka muhtasari
boot-root-acl-loaded-from-manifest = ACL ya usafirishaji ya mzizi imepakiwa kutoka muhtasari
boot-root-acl-loaded-into-cache = ACL ya mzizi imepakiwa kwenye akiba
bootstrap-acl-published = Nodi ya ACL imechapishwa
bootstrap-endpoint-close-stuck = Mwisho umezuiwa na majukumu yanayoendelea baada ya sekunde 10; inafunga kwa nguvu
bootstrap-endpoint-close-timeout = Kufunga mwisho kumekwisha muda baada ya sekunde 5; inasimamisha kwa nguvu
bootstrap-entity-lifecycle-update-failed = Imeshindwa kuandika mzunguko wa maisha uliosasishwa wa huluki kwenye IPFS
bootstrap-entity-lifecycle-updated = Mzunguko wa maisha wa huluki umesasishwa katika IPFS
bootstrap-entity-node-shutdown-updated = Nodi ya huluki imesasishwa wakati wa kuzima
bootstrap-entity-published = Nodi ya huluki imechapishwa
bootstrap-entity-registering-prepublished = Inasajili huluki iliyochapishwa awali
bootstrap-entity-registry-fetch-failed = Imeshindwa kupata nodi ya huluki
bootstrap-entity-registry-kind-extends-failed = Imeshindwa kusuluhisha mnyororo wa upanuzi wa Kind
bootstrap-entity-registry-kind-fetch-failed = Imeshindwa kupata nodi ya Kind
bootstrap-entity-registry-kind-missing = Kind haikupatikana katika muhtasari; huluki imerukwa
bootstrap-entity-registry-not-in-manifest = Huluki ipo katika rejista lakini si katika muhtasari; imerukwa
bootstrap-entity-state-save-failed = Imeshindwa kuhifadhi hali za huluki
bootstrap-entity-state-shutdown-aborted = Kuzima kumefutwa; wakati wa uendeshaji unabaki hai kuhifadhi hali katika kuzima kujao
bootstrap-entity-state-update-fetch-failed = Imeshindwa kupata nodi ya huluki kwa sasisha ya hali
bootstrap-envelope-delivery-failed = Uwasilishaji wa kifurushi cha programu-jalizi umeshindwa; kifurushi kimefutwa
bootstrap-envelope-open-failed = Kifurushi cha programu-jalizi: imeshindwa kufungua sanduku la posta linalotoka; kifurushi kimefutwa
bootstrap-group-published = Nodi ya kikundi imechapishwa
bootstrap-kind-published = Nodi ya Kind imechapishwa
bootstrap-kind-registry-extends-failed = Imeshindwa kusuluhisha mnyororo wa upanuzi wa Kind kwa rejista
bootstrap-kind-registry-fetch-log-failed = Imeshindwa kupata nodi ya Kind kwa rejista
bootstrap-kind-registry-hydrated = Rejista ya Kinds imejazwa kutoka muhtasari
bootstrap-kinds-overlay-pin-update-failed = pin/update imeshindwa baada ya mfuniko wa Kinds
bootstrap-kinds-overlay-published = Muhtasari wa wakati wa uendeshaji umechapishwa baada ya mfuniko wa Kinds
bootstrap-kinds-tree-published = Mti wa Kinds wa wakati wa uendeshaji umechapishwa
bootstrap-lifecycle-manifest-pin-update-failed = pin/update imeshindwa baada ya kudumu kwa mzunguko wa maisha
bootstrap-lifecycle-manifest-publish-failed = Imeshindwa kuchapisha muhtasari baada ya mpito wa mzunguko wa maisha
bootstrap-lifecycle-manifest-published = Muhtasari uliosasishwa umechapishwa baada ya mpito wa mzunguko wa maisha
bootstrap-manifest-fetch-failed = Imeshindwa kupata muhtasari wa wakati wa uendeshaji
bootstrap-minimal-manifest-failed = Imeshindwa kuwasha muhtasari wa chini kabisa
bootstrap-remote-root-pin-confirmed = Upinzani wa mzizi wa mbali umethibitishwa
bootstrap-remote-root-pin-misconfigured = Upinzani wa mzizi wa mbali umesanidiwa vibaya
bootstrap-root-acl-published = ACL ya usafirishaji ya mzizi imechapishwa
bootstrap-root-cid-shutdown-persist-failed = Imeshindwa kuhifadhi root_cid wakati wa kuzima
bootstrap-root-cid-shutdown-publish-failed = Imeshindwa kuchapisha runtime_ipns wakati wa kuzima
bootstrap-root-cid-shutdown-publish-succeeded = Uchapishaji wa runtime_ipns umefanikiwa wakati wa kuzima
bootstrap-root-cid-shutdown-publish-timeout = Uchapishaji wa runtime_ipns umekwisha muda wakati wa kuzima
bootstrap-root-pin-replacement-failed = Inaendelea baada ya kushindwa kubadilisha pin ya mzizi wa mbali
bootstrap-root-pin-update-failed = pin/update imeshindwa baada ya kuwasha
bootstrap-runtime-manifest-published = Muhtasari wa mzizi wa wakati wa uendeshaji umechapishwa
crud-message-rejected = Ujumbe wa CRUD umekataliwa
entity-reload-current-node-load-failed = Imeshindwa kupata nodi ya huluki ya sasa kabla ya kupakia upya; programu-jalizi ya sasa imehifadhiwa
entity-reload-failed = Kupakia upya huluki kumeshindwa; imezimwa hadi kupakia upya kujao
entity-reload-kind-extends-failed = Imeshindwa kusuluhisha mnyororo wa upanuzi wa Kind wakati wa kupakia upya huluki
entity-reload-kind-fetch-failed = Imeshindwa kupata nodi ya Kind wakati wa kupakia upya huluki
entity-reload-kind-lookup-failed = Imeshindwa kupata muhtasari wa utafutaji wa Kind wakati wa kupakia upya huluki
entity-reload-kind-missing = Kind haikupatikana katika muhtasari; huluki haiwezi kupakiwa upya
entity-reload-manifest-state-update-failed = Imeshindwa kusasisha muhtasari na hali ya sasa kabla ya kupakia upya; programu-jalizi ya sasa imehifadhiwa
entity-reload-skipped = Kupakia upya huluki kumerukwa kwa sababu mlango wa kupakia upya umefungwa
entity-reload-started = Kupakia upya huluki kumeanza
entity-reload-state-persist-failed = Imeshindwa kuhifadhi hali ya sasa kabla ya kupakia upya; programu-jalizi ya sasa imehifadhiwa
entity-reload-state-produced-failed = Imeshindwa kuhifadhi hali iliyozalishwa wakati wa kupakia upya
entity-reloaded-manifest-update-failed = Imeshindwa kusasisha huluki iliyopakiwa upya katika muhtasari
entity-reloaded-manifest-updated = Huluki iliyopakiwa upya imesasishwa katika muhtasari
inbox-message-rejected = Ujumbe wa kisanduku cha barua umekataliwa
ma-create-entity-already-exists = ma_create_entity: huluki tayari ipo; huluki ya sasa imehifadhiwa
ma-create-entity-invalid-behaviour = ma_create_entity: rejeleo la tabia batili; imerukwa
ma-create-entity-kind-missing = ma_create_entity: Kind haipo katika rejista; imerukwa
manifest-pin-update-failed = pin_update ya muhtasari imeshindwa
plugin-envelope-build-failed = Kifurushi cha programu-jalizi: imeshindwa kujenga ujumbe; imerukwa
plugin-envelope-create-requests-ignored = Kifurushi cha programu-jalizi: maombi ya uundaji bila muktadha wa athari za upande yamepuuzwa
plugin-envelope-local-dispatch-failed = Kifurushi cha programu-jalizi: utumaji wa ndani umeshindwa
plugin-envelope-local-dispatch-finish = Kifurushi cha programu-jalizi: utumaji wa ndani umekamilika
plugin-envelope-local-dispatch-start = Kifurushi cha programu-jalizi: utumaji wa ndani umeanza
plugin-envelope-local-gate-closed = Kifurushi cha programu-jalizi: mlango wa utumaji wa ndani umefungwa
plugin-envelope-local-recipient-unknown = Kifurushi cha programu-jalizi: mpokeaji wa ndani asiyejulikana; imerukwa
plugin-envelope-local-timeout = Kifurushi cha programu-jalizi: utumaji wa ndani umekwisha muda
plugin-envelope-recipient-invalid = Kifurushi cha programu-jalizi: DID ya mpokeaji batili; imerukwa
plugin-envelope-remote-limit = Kifurushi cha programu-jalizi: kikomo cha utoaji wa mbali kimefikiwa; kifurushi kimedondoshwa
plugin-outbox-congested = Sanduku la posta linalotoka la programu-jalizi limejaa; vifurushi vinaweza kudondoshwa ikiwa njia imejaa
plugin-outbox-drain-limit = Bajeti ya kumwaga sanduku la posta linalotoka la programu-jalizi imekwisha; vifurushi vilivyobaki vimeahirishwa
schedule-dispatch-firing = Utumaji uliohifadhiwa unafanyika
schedule-entity-not-found = Utumaji uliohifadhiwa: huluki haikupatikana
schedule-random-chain-stopped = Mnyororo wa ratiba ya nasibu umesimama: umebadilishwa na ufafanuzi mpya
schedule-random-create-failed = Imeshindwa kuunda kazi ya nasibu inayofuata
schedule-random-reschedule-failed = Imeshindwa kupanga upya kazi ya nasibu
schedule-stale-dispatch-skipped = Utumaji uliohifadhiwa umerukwa: ratiba iliyopitwa
scheduled-dispatch-error = Hitilafu katika utumaji uliohifadhiwa
scheduled-dispatch-manifest-writer-unavailable = Utumaji uliohifadhiwa: mwandishi wa muhtasari hayupo; hali ya huluki inasubiri

runtime-root-published = Mzizi wa runtime umechapishwa kwenye IPNS
runtime-root-publish-failed = Imeshindwa kuchapisha mzizi wa runtime kwenye IPNS
runtime-root-publish-timeout = Uchapishaji wa mzizi wa runtime kwenye IPNS umekwisha muda
root-cid-persist-failed = Imeshindwa kuhifadhi root_cid kwenye config
