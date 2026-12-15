# ma-runtime – isiZulu
lang-name = isiZulu

own-did-published = Idokhumenti yami ye-DID ishicilelwe ku-IPNS
own-did-publish-failed = Ukushicilela idokhumenti ye-DID yami kwehlulekile
own-did-publish-timeout = Ukushicilela idokhumenti ye-DID yami kwaphela isikhathi ngemizuzu emi-2
started = I-ma runtime iqalile
shutdown-requested = Icelwe ukuvala
closing-endpoint = Iyavala i-iroh endpoint...
shutdown-complete = Ukuvala kuphelile
status-listening = Iseva yesimo iyasilalela
ipfs-message-rejected = Umlayezo we-IPFS wenqatshiwe
ctrlc-handler-failed = Umphathi we-Ctrl-C wehlulekile
node-connected = Inode ixhume ku-protocol
received-encrypted-ma-msg = Umlayezo we-ma obethelwe wamukelwe ku-/ma/ipfs/0.0.1
ping-received = I-:ping yamukelwe, ithunyelwa i-:pong
did-publish-request-received = Isicelo sokushicilela idokhumenti ye-DID samukelwe
document-published = Idokhumenti ishicilelwe
did-publish-cid-reply-sent = Impendulo ye-CID yokushicilela i-DID ithunyelwe
did-publish-resolve-failed = Yehlulekile ukuxazulula umthumeli ukuze kunikezwe impendulo ye-ipfs-publish
ipfs-store-request-received = Isicelo sokulondoloza i-IPFS samukelwe
ipfs-stored = Okuqukethwe kulondoloziwe ku-IPFS
ipfs-store-cid-reply-sent = Impendulo ye-CID ithunyelwe
ipfs-store-resolve-failed = Yehlulekile ukuxazulula umthumeli ukuze kunikezwe impendulo ye-ipfs-store

# Ukuthumela i-entity
bootstrap-complete = I-Bootstrap iphelile
entity-loaded = I-plugin ye-entity ilayishiwe
entity-load-failed = Ukulayisha i-plugin ye-entity kwehlulekile
root-list-entities = #root: uhlu lwe-entity
entity-created = I-entity idalwe
entity-reloaded = I-plugin ye-entity ilayishwe kabusha
entity-deleted = I-entity isuswe
entity-states-saving = Ilondoloza izimo ze-entity ku-IPFS
entity-state-saving = Ilondoloza isimo se-entity
entity-state-saved = Isimo se-entity silondoloziwe
entity-state-empty = I-plugin ibuyise isimo esingenalutho, ukulondoloza kushiyiwe
entity-states-saved = Izimo ze-entity zilondoloziwe

# Ukuqala okuqala / auto-init

# Ubumnini
runtime-claimed = I-runtime ibhalisiwe.

# Izinto zengcambu ezivikelekile
refuse-delete-root = Ngenqaba ngokuqinile ukususa into yengcambu efunekayo
runtime-claim-persisted = Umnikazi ubhaliwe ezisethingeni.


# Namespace creation (:create)
crud-message-received = Umyalezo we-CRUD utholakele
crud-acl-updated = I-ACL yokuthuthelwa kwe-root ibuyekeziwe

# CRUD validation errors
cidv1-required = inani kufanele libe i-CIDv1 nje ('b' iqala ngayo; CIDv0 'Qm…' ayamukeleki)
config-key-protected = ukhiye we-config '%key%' ukhuselelwe
config-key-no-delete = ukhiye we-config we-daemon '%key%' awukwazi ukususwa
config-key-not-manifest = ukhiye we-config '%key%' akuyona inqolobane ye-manifest config eyaziwa
wrong-crud-protocol = iphrothokholi ye-CRUD engalungile: %type%
entity-name-invalid = igama le-entity kufanele libe yi-UTF-8 elingashicilelwa
reserved-entity-name = igama le-entity '%name%' ligcinelwe
genesis-kind-owner-only = Ngumnikazi we-runtime kuphela ongadala i-entity ohlotsheni lwe-genesis
routing-prefix-invalid = I-prefix yomzila ayivumelekile; sebenzisa intambo engenalutho ngaphandle kwe-'#', '/' noma isikhala

# IPv6 config
ipv6-enabled = IPv6 iyasebenza — ibophezela IPv4 ne IPv6 zombili
ipv6-disabled = I-IPv6 ivaliwe — i-IPv4 kuphela ixhunyiwe (restart iyadingeka ukuze ivulwe futhi)
ipv6-enable-restart-required = Kulondolozwe. Restart iyadingeka ukuze lo mguquko usebenze.
ipv6-enable-unchanged = I-ipv6_enable seyibekiwe kuleso sici — akukho nguquko.

entity-reload-skipped = Ukulayishwa kabusha kwe-entity kudluliwe ngenxa yesango lokulayisha kabusha elivaliwe
entity-reload-started = Ukulayishwa kabusha kwe-entity kuqalile
entity-reload-kind-lookup-failed = Yehlulekile ukuloda i-manifest ukuthola i-kind ngesikhathi sokulayishwa kabusha kwe-entity
entity-reload-kind-missing = I-kind ayitholakali kwi-manifest; ayikwazi ukulayisha kabusha i-entity
entity-reload-kind-fetch-failed = Yehlulekile ukuthola i-kind node ngesikhathi sokulayishwa kabusha kwe-entity
entity-reload-kind-extends-failed = Yehlulekile ukuxazulula uhlu lwe-kind extends ngesikhathi sokulayishwa kabusha kwe-entity
entity-reload-manifest-state-update-failed = Yehlulekile ukuhlaziwa i-manifest ngesimo sangalesi sikhathi ngaphambi kokulayisha kabusha; igcina i-plugin yangalesi sikhathi
entity-reload-state-persist-failed = Yehlulekile ukulondoloza isimo sangalesi sikhathi ngaphambi kokulayisha kabusha; igcina i-plugin yangalesi sikhathi
entity-reload-current-node-load-failed = Yehlulekile ukuloda i-entity node yangalesi sikhathi ngaphambi kokulayisha kabusha; igcina i-plugin yangalesi sikhathi
entity-reload-failed = I-entity yehlulekile ukulayishwa kabusha; iyakhishwa kuze kufike ukulayishwa kabusha okulandelayo
entity-reload-state-produced-failed = Yehlulekile ukulondoloza isimo esikhiqiziwe ngesikhathi sokulayisha kabusha
entity-reloaded-manifest-updated = I-entity elayishwe kabusha ihlaziwe kwi-manifest
entity-reloaded-manifest-update-failed = Yehlulekile ukuhlaziwa i-entity elayishwe kabusha kwi-manifest
bootstrap-remote-root-pin-misconfigured = I-remote root pinning isetwe ngendlela engafanele
bootstrap-remote-root-pin-confirmed = I-remote root pin iqinisekisiwe
bootstrap-kinds-tree-published = Isihlahla se-runtime kinds sishicilelwe
bootstrap-kinds-overlay-pin-update-failed = I-pin/update yehlulekile ngemva kwe-kinds overlay
bootstrap-kinds-overlay-published = I-runtime manifest ishicilelwe ngemva kwe-kinds overlay
bootstrap-runtime-manifest-published = I-runtime root manifest ishicilelwe
bootstrap-root-pin-replacement-failed = Iqhubeka ngemva kwesikhathi sokwehluleka ukushintshwa kwe-remote root pin
bootstrap-root-pin-update-failed = I-pin/update yehlulekile ngemva kwe-bootstrap
bootstrap-kind-published = I-kind node ishicilelwe
bootstrap-entity-registering-prepublished = Ibhalisa i-entity eshicilelwe ngaphambili
bootstrap-entity-published = I-entity node ishicilelwe
bootstrap-acl-published = I-ACL node ishicilelwe
bootstrap-group-published = I-group node ishicilelwe
bootstrap-root-acl-published = I-root transport-gate ACL ishicilelwe
bootstrap-kind-registry-hydrated = I-kind registry igcwaliswe kwi-manifest
bootstrap-lifecycle-manifest-pin-update-failed = I-pin/update yehlulekile ngemva kokulondolozwa kwe-lifecycle
bootstrap-lifecycle-manifest-published = I-manifest ehlaziwe ishicilelwe ngemva kwezinguquko ze-lifecycle
bootstrap-lifecycle-manifest-publish-failed = Yehlulekile ukushicilela i-manifest ngemva kwezinguquko ze-lifecycle
bootstrap-entity-lifecycle-updated = I-entity lifecycle ihlaziwe kwi-IPFS
bootstrap-entity-lifecycle-update-failed = Yehlulekile ukubhala uhlaziyo lwe-entity lifecycle kwi-IPFS
bootstrap-entity-node-shutdown-updated = I-entity node ihlaziwe lapho ivaliwe
bootstrap-entity-registry-not-in-manifest = I-entity ikwi-registry kodwa ayikho kwi-manifest; idlulisiwe
plugin-outbox-drain-limit = Isabelomali sokukhotha kwe-plugin outbox siphelile; kuhlehliswa iienvelops ezikhona
plugin-outbox-congested = I-plugin outbox igcwele; iienvelops zingalahlwa uma umjelo ugcwele
plugin-envelope-local-gate-closed = I-plugin envelope: isango lokuhambisa kwendawo yasekuhlaleni livaliwe
plugin-envelope-local-timeout = I-plugin envelope: ukuhambisa kwendawo yasekuhlaleni kuphelelwe isikhathi
plugin-envelope-recipient-invalid = I-plugin envelope: i-DID yomamukeli ayifanele; idluliwe
plugin-envelope-build-failed = I-plugin envelope: yehlulekile ukwakha umlayezo; idluliwe
plugin-envelope-remote-limit = I-plugin envelope: umkhawulo wokunikezela okukude ufikwe; i-envelope ilahlwe
scheduled-dispatch-error = Iphutha lokuhambisa okumiselwe
scheduled-dispatch-manifest-writer-unavailable = Ukuhambisa okumiselwe: umbhali we-manifest akulungele; isimo se-entity sisalinda
manifest-pin-update-failed = I-manifest pin_update yehlulekile
bootstrap-kind-registry-fetch-log-failed = Yehlulekile ukuthola i-kind node ye-registry
bootstrap-entity-state-update-fetch-failed = Yehlulekile ukuthola i-entity node ukuhlaziwa kwesimo
schedule-stale-dispatch-skipped = Ukuhambisa okumiselwe kudluliwe: uhlelo oludala
schedule-random-reschedule-failed = Yehlulekile ukumiselwa kabusha komsebenzi ongahlelekile
schedule-random-create-failed = Yehlulekile ukwakha umsebenzi olandelayo ongahlelekile
schedule-random-chain-stopped = Uhlu lokumiselwa okuhlukahlukaniswe kumisele; kushintshwe ngenkcazelo entsha
schedule-entity-not-found = Ukuhambisa okumiselwe: i-entity ayitholakali
schedule-dispatch-firing = Ukuhambisa okumiselwe kuqalile
bootstrap-kind-registry-extends-failed = Yehlulekile ukuxazulula uhlu lwe-kind extends ye-registry
bootstrap-entity-registry-fetch-failed = Yehlulekile ukuthola i-entity node
bootstrap-entity-registry-kind-missing = I-kind ayitholakali kwi-manifest; idlulisa i-entity
bootstrap-entity-registry-kind-fetch-failed = Yehlulekile ukuthola i-kind node
bootstrap-entity-registry-kind-extends-failed = Yehlulekile ukuxazulula uhlu lwe-kind extends
bootstrap-manifest-fetch-failed = Yehlulekile ukuthola i-runtime manifest
bootstrap-minimal-manifest-failed = Yehlulekile ukuqalisa i-manifest encane
bootstrap-entity-state-save-failed = Yehlulekile ukulondoloza izimo ze-entity
bootstrap-entity-state-shutdown-aborted = Ukuvala kurhoxisiwe; i-runtime isasebenza ukuze izimo zingalondolozwa lapho kuvaliwa okulandelayo
bootstrap-root-cid-shutdown-persist-failed = Yehlulekile ukulondoloza i-root_cid ngesikhathi sokuvala
bootstrap-root-cid-shutdown-publish-succeeded = Ukushicilela i-runtime_ipns ngesikhathi sokuvala kuphumelele
bootstrap-root-cid-shutdown-publish-failed = Ukushicilela i-runtime_ipns ngesikhathi sokuvala kwehlulekile
bootstrap-root-cid-shutdown-publish-timeout = Ukushicilela i-runtime_ipns ngesikhathi sokuvala kuphelelwe isikhathi
bootstrap-endpoint-close-timeout = Ukuvala i-endpoint kuphelelwe isikhathi ngemva kwemizuzwana emihlanu; kucindezela ukuphuma
bootstrap-endpoint-close-stuck = I-endpoint ibanjwe yimisebenzi endizayo ngemva kwemizuzwana eyishumi; ilahlwe ngaphandle kokuvala kahle
bootstrap-envelope-delivery-failed = Ukuhambisa i-plugin envelope kwehlulekile; i-envelope ilahlwe
bootstrap-envelope-open-failed = I-plugin envelope: ukuvula i-outbox kwehlulekile; i-envelope ilahlwe
boot-minimal-manifest-not-found = Ayikho i-runtime root CID kwi-IPNS; iqalisa i-manifest encane
boot-minimal-manifest-bootstrapped = I-manifest encane iqalisiwe
boot-kinds-overlay-no-change = I-kinds overlay ayiguqulanga i-manifest
boot-kinds-overlay-applied = I-kinds overlay isebenzisiwe
boot-load-manifest-for-acl-cache-failed = Yehlulekile ukuloda i-manifest ukugcwalisa i-ACL cache
boot-root-acl-loaded-from-manifest = I-root transport-gate ACL ilodiwe kwi-manifest
boot-root-acl-load-failed = Yehlulekile ukuloda i-root ACL kwi-manifest
boot-group-loaded-into-cache = Iqembu lilodiwe kwi-cache
boot-group-load-failed = Yehlulekile ukuloda iqembu lapho iqalisa
boot-root-acl-loaded-into-cache = I-root ACL ilodiwe kwi-cache
boot-root-acl-load-cache-failed = Yehlulekile ukuloda i-root ACL lapho iqalisa
boot-reconciled-owners-persist-failed = Yehlulekile ukulondoloza abanikazi abaxhunyiwe kwi-config.yaml
boot-reconciled-owners-published = Abanikazi baxhunyiwe kusuka kwi-config.yaml/--owner kwi-manifest lapho iqalisa
boot-reconciled-owners-manifest-failed = Yehlulekile ukwenza ukuxhumana kwabanikazi kwi-manifest lapho iqalisa
boot-no-root-entity = Ayikho i-root entity ebhalisiwe ye-default config root
boot-default-root-config-populated = I-default config root igcwaliswe
boot-default-root-config-populate-failed = Yehlulekile ukugcwalisa i-default config root
boot-entity-load-processed = I-plugin ye-entity ilodiwe
plugin-envelope-local-recipient-unknown = I-plugin envelope: umamukeli wendawo yasekuhlaleni akaziwayo; idluliwe
plugin-envelope-local-dispatch-start = I-plugin envelope: ukuhambisa kwendawo yasekuhlaleni kuqalile
plugin-envelope-local-dispatch-finish = I-plugin envelope: ukuhambisa kwendawo yasekuhlaleni kuphelile
plugin-envelope-local-dispatch-failed = I-plugin envelope: ukuhambisa kwendawo yasekuhlaleni kwehlulekile
plugin-envelope-create-requests-ignored = I-plugin envelope: izicelo zokwakha ziyaliwe ngaphandle komongo we-side-effect
ma-create-entity-already-exists = ma_create_entity: i-entity ikhona kakade; igcina i-entity yangalesi sikhathi
ma-create-entity-kind-missing = ma_create_entity: i-kind ayikho kwi-registry; sidluliwe
ma-create-entity-invalid-behaviour = ma_create_entity: isalathisi se-behaviour asifanele; sidluliwe
crud-message-rejected = Umlayezo we-CRUD wenqatshiwe
inbox-message-rejected = Umlayezo we-inbox wenqatshiwe

runtime-root-published = Impande ye-runtime ishicilelwe ku-IPNS
runtime-root-publish-failed = Ukushicilela impande ye-runtime ku-IPNS kwehlulekile
runtime-root-publish-timeout = Ukushicilela impande ye-runtime ku-IPNS kuphelelwe isikhathi
root-cid-persist-failed = Yehlulekile ukulondoloza i-root_cid ku-config
