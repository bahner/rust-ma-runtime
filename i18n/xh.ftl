# ma-runtime – isiXhosa
lang-name = isiXhosa

own-did-published = Uxwebhu lwam lwe-DID lwapapashwa kwi-IPNS
own-did-publish-failed = Ukupapasha uxwebhu lwe-DID lwam kwahlulekile
own-did-publish-timeout = Ukupapasha uxwebhu lwe-DID lwam kwaphela ixesha emva kwemizuzu emi-2
started = I-ma runtime iqalile
shutdown-requested = Icelwe ukuvala
closing-endpoint = Iyavala i-iroh endpoint...
shutdown-complete = Ukuvala kuphelile
status-listening = Iseva yemeko iyaphulaphula
ipfs-message-rejected = Umyalezo we-IPFS waliwa
ctrlc-handler-failed = Umphathi we-Ctrl-C wohlulekile
node-connected = Inodi yaxhuma kuprotocol
received-encrypted-ma-msg = Umyalezo we-ma obethelelwe wamukelwe kwi-/ma/ipfs/0.0.1
ping-received = I-:ping yamukelwe, ithunyelwa i-:pong
did-publish-request-received = Isicelo sokupapasha uxwebhu lwe-DID samukelwe
document-published = Uxwebhu lupapashiwe
did-publish-cid-reply-sent = Impendulo ye-CID yokupapasha i-DID ithunyelwe
did-publish-resolve-failed = Yehlulekile ukusombulula umthumeli ukubhalela impendulo ye-ipfs-publish
ipfs-store-request-received = Isicelo sokugcina i-IPFS samukelwe
ipfs-stored = Umxholo ugcinwe kwi-IPFS
ipfs-store-cid-reply-sent = Impendulo ye-CID ithunyelwe
ipfs-store-resolve-failed = Yehlulekile ukusombulula umthumeli ukubhalela impendulo ye-ipfs-store

# Ukuthumela i-entity
bootstrap-complete = I-Bootstrap iphelile
entity-loaded = I-plugin ye-entity ilayishiwe
entity-load-failed = Ukulayisha i-plugin ye-entity kuhlulekile
root-list-entities = #root: uluhlu lwe-entity
entity-created = I-entity yenziwe
entity-reloaded = I-plugin ye-entity ilayishwe kwakhona
entity-deleted = I-entity icinyiwe
entity-states-saving = Igcina iimeko ze-entity kwi-IPFS
entity-state-saving = Igcina imeko ye-entity
entity-state-saved = Imeko ye-entity igcinwe
entity-state-empty = I-plugin ibuyise imeko engenanto, ukugcina kwagxothwa
entity-states-saved = Iimeko ze-entity zigcinwe

# Ukuqala kwesihlandlo sokuqala / auto-init

# Ubumnini
runtime-claimed = I-runtime ibhaliswe.

# Izinto zengcambu ezikhusiweyo
refuse-delete-root = Ndiyala ngokuqinileyo ukucima into yengcambu efunekayo
runtime-claim-persisted = Umninimzi ubhalwe kumalungiselelo.


# Namespace creation (:create)
crud-message-received = Umyalezo we-CRUD ufunyenwe
crud-acl-updated = I-ACL yothutho lwe-root ibuyekeziwe

# CRUD validation errors
cidv1-required = ixabiso kufuneka libe yiCIDv1 enjani (iqala ngo-'b'; CIDv0 'Qm…' ayamukeleki)
config-key-protected = isitshixo se-config '%key%' sikhuselelwe
config-key-no-delete = isitshixo se-config se-daemon '%key%' asinakufinywa
config-key-not-manifest = isitshixo se-config '%key%' asiyositshixo se-manifest config esaziwa
wrong-crud-protocol = iphrothokholi ye-CRUD engalunganga: %type%
entity-name-invalid = igama le-entity kufuneka libe yi-UTF-8 enokuncinwa
reserved-entity-name = igama le-entity '%name%' ligciniwe
genesis-kind-owner-only = Ngumninimzi we-runtime kuphela onokwenza i-entity yohlobo lwe-genesis
routing-prefix-invalid = Isimaphambili sendlela asivumelekanga; sebenzisa umtya ongenanto ngaphandle kwe-'#', '/' okanye isithuba

# IPv6 config
ipv6-enabled = IPv6 iyasebenza — ibophezelela IPv4 ne IPv6 zombini
ipv6-disabled = I-IPv6 ivaliwe — i-IPv4 kuphela ixhunyiwe (kufuneka restart ukuze ivulwe kwakhona)
ipv6-enable-restart-required = Kugciniwe. Kufuneka restart ukuze le nguqulelo isebenze.
ipv6-enable-unchanged = I-ipv6_enable sele imiselwe kulelo xabiso — akukho nguqulelo.

entity-reload-skipped = Ukumilayisha i-entity kuyeke ngenxa yesango lokumilayisha elivaliwe
entity-reload-started = Ukumilayisha i-entity kuqalile
entity-reload-kind-lookup-failed = Ayikwazanga ukulayisha i-manifest ukufunana i-kind ngexesha lokumilayisha i-entity
entity-reload-kind-missing = I-kind ayifumaneki kwi-manifest; ayikwazi ukumilayisha i-entity
entity-reload-kind-fetch-failed = Ayikwazanga ukufumana i-kind node ngexesha lokumilayisha i-entity
entity-reload-kind-extends-failed = Ayikwazanga ukusombulula uxholo lwe-kind extends ngexesha lokumilayisha i-entity
entity-reload-manifest-state-update-failed = Ayikwazanga ukuhlaziya i-manifest ngemeko yangoku ngaphambi kwemilayisho; igcina i-plugin yangoku
entity-reload-state-persist-failed = Ayikwazanga ukugcina imeko yangoku ngaphambi kwemilayisho; igcina i-plugin yangoku
entity-reload-current-node-load-failed = Ayikwazanga ukulayisha i-entity node yangoku ngaphambi kwemilayisho; igcina i-plugin yangoku
entity-reload-failed = I-entity ihlulekile ukumilayisha; iyakhishwa de kufike umilayisho okulandelayo
entity-reload-state-produced-failed = Ayikwazanga ukugcina imeko ekhiqizwe ngexesha lokumilayisha
entity-reloaded-manifest-updated = I-entity emilayishiwe ihlaziwe kwi-manifest
entity-reloaded-manifest-update-failed = Ayikwazanga ukuhlaziya i-entity emilayishiwe kwi-manifest
bootstrap-remote-root-pin-misconfigured = I-remote root pinning imiselwe ngendlela engafanelekanga
bootstrap-remote-root-pin-confirmed = I-remote root pin iqinisekisiwe
bootstrap-kinds-tree-published = I-runtime kinds tree ipapashiwe
bootstrap-kinds-overlay-pin-update-failed = I-pin/update ihlulekile emva kwe-kinds overlay
bootstrap-kinds-overlay-published = I-runtime manifest ipapashiwe emva kwe-kinds overlay
bootstrap-runtime-manifest-published = I-runtime root manifest ipapashiwe
bootstrap-root-pin-replacement-failed = Iyaqhubeka emva kokuba ukutshintsha i-remote root pin kuhlulekile
bootstrap-root-pin-update-failed = I-pin/update ihlulekile emva kwe-bootstrap
bootstrap-kind-published = I-kind node ipapashiwe
bootstrap-entity-registering-prepublished = Ibhalisa i-entity epapashwe ngaphambili
bootstrap-entity-published = I-entity node ipapashiwe
bootstrap-acl-published = I-ACL node ipapashiwe
bootstrap-group-published = I-group node ipapashiwe
bootstrap-root-acl-published = I-root transport-gate ACL ipapashiwe
bootstrap-kind-registry-hydrated = I-kind registry izalisiwe kwi-manifest
bootstrap-lifecycle-manifest-pin-update-failed = I-pin/update ihlulekile emva kokugcina i-lifecycle
bootstrap-lifecycle-manifest-published = I-manifest ehlaziweyo ipapashiwe emva kwenguqu ze-lifecycle
bootstrap-lifecycle-manifest-publish-failed = Ayikwazanga ukupapasha i-manifest emva kwenguqu ze-lifecycle
bootstrap-entity-lifecycle-updated = I-entity lifecycle ihlaziwe kwi-IPFS
bootstrap-entity-lifecycle-update-failed = Ayikwazanga ukubhala uhlaziyo lwe-entity lifecycle kwi-IPFS
bootstrap-entity-node-shutdown-updated = I-entity node ihlaziwe xa ivalwa
bootstrap-entity-registry-not-in-manifest = I-entity ikwi-registry kodwa ayikho kwi-manifest; iyasuka
plugin-outbox-drain-limit = Isabelomali sokukhipha i-plugin outbox siphelile; iienvelope eziseleyo zirheleswa
plugin-outbox-congested = I-plugin outbox igxobhile; iienvelop zingalahlwa ukuba umjelo uzale
plugin-envelope-local-gate-closed = I-plugin envelope: isango lokuthumela kwindawo yasekuhlaleni livaliwe
plugin-envelope-local-timeout = I-plugin envelope: ukuthumela kwindawo yasekuhlaleni kuphelile ixesha
plugin-envelope-recipient-invalid = I-plugin envelope: i-DID yomamkeli ayifaneleki; iyanyulelwa
plugin-envelope-build-failed = I-plugin envelope: ayikwazanga ukwakha umyalezo; iyanyulelwa
plugin-envelope-remote-limit = I-plugin envelope: umda wokunikezela okukude ufikiwe; i-envelope ilahlwe
scheduled-dispatch-error = Impazamo yokuthumela okumiselweyo
scheduled-dispatch-manifest-writer-unavailable = Ukuthumela okumiselweyo: umbhali we-manifest akakulungele; imeko ye-entity isalinda
manifest-pin-update-failed = I-manifest pin_update ihlulekile
bootstrap-kind-registry-fetch-log-failed = Ayikwazanga ukufumana i-kind node ye-registry
bootstrap-entity-state-update-fetch-failed = Ayikwazanga ukufumana i-entity node ukuze uhlaziwe imeko
schedule-stale-dispatch-skipped = Ukuthumela okumiselweyo kuyeke: umiselo omdala
schedule-random-reschedule-failed = Ayikwazanga ukumisela kwakhona umsebenzi wokungahlelekanga
schedule-random-create-failed = Ayikwazanga ukwenza umsebenzi olandelayo wokungahlelekanga
schedule-random-chain-stopped = Umxholo wokumisela ngokungahlelekanga uyekile: ufakwe endaweni yenkcazo entsha
schedule-entity-not-found = Ukuthumela okumiselweyo: i-entity ayifumanekanga
schedule-dispatch-firing = Ukuthumela okumiselweyo kuyaqala
bootstrap-kind-registry-extends-failed = Ayikwazanga ukusombulula uxholo lwe-kind extends ye-registry
bootstrap-entity-registry-fetch-failed = Ayikwazanga ukufumana i-entity node
bootstrap-entity-registry-kind-missing = I-kind ayifumaneki kwi-manifest; iyasuka i-entity
bootstrap-entity-registry-kind-fetch-failed = Ayikwazanga ukufumana i-kind node
bootstrap-entity-registry-kind-extends-failed = Ayikwazanga ukusombulula uxholo lwe-kind extends
bootstrap-manifest-fetch-failed = Ayikwazanga ukufumana i-runtime manifest
bootstrap-minimal-manifest-failed = Ayikwazanga ukuqalisa i-manifest encinci
bootstrap-entity-state-save-failed = Ayikwazanga ukugcina iimeko ze-entity
bootstrap-entity-state-shutdown-aborted = Ukuvalwa kurhoxisiwe; i-runtime isasebenza ukuze imeko igcinwe xa kuvalwa okulandelayo
bootstrap-root-cid-shutdown-persist-failed = Ayikwazanga ukugcina i-root_cid ngexesha lokuvala
bootstrap-root-cid-shutdown-publish-succeeded = Ukupapasha i-runtime_ipns ngexesha lokuvala kuphumelele
bootstrap-root-cid-shutdown-publish-failed = Ukupapasha i-runtime_ipns ngexesha lokuvala kuhlulekile
bootstrap-root-cid-shutdown-publish-timeout = Ukupapasha i-runtime_ipns ngexesha lokuvala kuphelile ixesha
bootstrap-endpoint-close-timeout = Ukuvala i-endpoint kuphelile ixesha emva kwemizuzwana emihlanu; kuphathwa ngenkani ukuphuma
bootstrap-endpoint-close-stuck = I-endpoint ibanjiwe yimisebenzi esindayo emva kwemizuzwana elishumi; ilahlwe ngaphandle kokuvala ngobubele
bootstrap-envelope-delivery-failed = Ukuhambisa i-plugin envelope kuhlulekile; i-envelope ilahlwe
bootstrap-envelope-open-failed = I-plugin envelope: ukuvula i-outbox kuhlulekile; i-envelope ilahlwe
boot-minimal-manifest-not-found = Akukho runtime root CID kwi-IPNS; iqalisa i-manifest encinci
boot-minimal-manifest-bootstrapped = I-manifest encinci iqalisiwe
boot-kinds-overlay-no-change = I-kinds overlay ayiguqulanga i-manifest
boot-kinds-overlay-applied = I-kinds overlay isebenzisiwe
boot-load-manifest-for-acl-cache-failed = Ayikwazanga ukulayisha i-manifest ukuzalisa i-ACL cache
boot-root-acl-loaded-from-manifest = I-root transport-gate ACL ilayishiwe kwi-manifest
boot-root-acl-load-failed = Ayikwazanga ukulayisha i-root ACL kwi-manifest
boot-group-loaded-into-cache = Iqela lilayishiwe kwi-cache
boot-group-load-failed = Ayikwazanga ukulayisha iqela xa uqala
boot-root-acl-loaded-into-cache = I-root ACL ilayishiwe kwi-cache
boot-root-acl-load-cache-failed = Ayikwazanga ukulayisha i-root ACL xa uqala
boot-reconciled-owners-persist-failed = Ayikwazanga ukugcina abanini abaxolelelanisiweyo kwi-config.yaml
boot-reconciled-owners-published = Abanini baxolelelanisiwe ukusuka kwi-config.yaml/--owner kwi-manifest xa uqala
boot-reconciled-owners-manifest-failed = Ayikwazanga ukwenza iingcaciso zabanini kwi-manifest xa uqala
boot-no-root-entity = Akukho root entity ebhalisiweyo ye-default config root
boot-default-root-config-populated = I-default config root izalisiwe
boot-default-root-config-populate-failed = Ayikwazanga ukuzalisa i-default config root
boot-entity-load-processed = I-plugin ye-entity ilayishire
plugin-envelope-local-recipient-unknown = I-plugin envelope: umamkeli wendawo yasekuhlaleni akaziwayo; iyanyulelwa
plugin-envelope-local-dispatch-start = I-plugin envelope: ukuthumela kwindawo yasekuhlaleni kuqalile
plugin-envelope-local-dispatch-finish = I-plugin envelope: ukuthumela kwindawo yasekuhlaleni kuphelile
plugin-envelope-local-dispatch-failed = I-plugin envelope: ukuthumela kwindawo yasekuhlaleni kuhlulekile
plugin-envelope-create-requests-ignored = I-plugin envelope: izicelo zokwenza ziyalelwa ngaphandle kwemeko ye-side-effect
ma-create-entity-already-exists = ma_create_entity: i-entity isekhona; igcina i-entity yangoku
ma-create-entity-kind-missing = ma_create_entity: i-kind ayikho kwi-registry; siyanyulelwa
ma-create-entity-invalid-behaviour = ma_create_entity: isalathiso se-behaviour asifaneleki; siyanyulelwa
crud-message-rejected = Umyalezo we-CRUD wenqatshiwe
inbox-message-rejected = Umyalezo we-inbox wenqatshiwe

runtime-root-published = Ingcambu ye-runtime ipapashwe kwi-IPNS
runtime-root-publish-failed = Ukupapasha ingcambu ye-runtime kwi-IPNS kuhlulekile
runtime-root-publish-timeout = Ukupapasha ingcambu ye-runtime kwi-IPNS kuphelile ixesha
root-cid-persist-failed = Ayikwazanga ukugcina i-root_cid kwi-config
