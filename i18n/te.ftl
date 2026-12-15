# ma-runtime – తెలుగు
lang-name = తెలుగు

own-did-published = స్వంత DID పత్రం IPNS కు ప్రచురించబడింది
own-did-publish-failed = స్వంత DID పత్రాన్ని ప్రచురించడం విఫలమైంది
own-did-publish-timeout = స్వంత DID పత్ర ప్రచురణ 2 నిమిషాల తర్వాత గడువు మించింది
started = ma runtime ప్రారంభమైంది
shutdown-requested = షట్‌డౌన్ అభ్యర్థించబడింది
closing-endpoint = iroh endpoint మూసివేస్తోంది...
shutdown-complete = షట్‌డౌన్ పూర్తయింది
status-listening = స్టేటస్ సర్వర్ వింటోంది
ipfs-message-rejected = IPFS సందేశం తిరస్కరించబడింది
ctrlc-handler-failed = Ctrl-C హ్యాండ్లర్ విఫలమైంది
node-connected = నోడ్ ప్రోటోకాల్‌కు కనెక్ట్ అయింది
received-encrypted-ma-msg = /ma/ipfs/0.0.1 వద్ద ఎన్‌క్రిప్టెడ్ ma సందేశం అందింది
ping-received = :ping అందింది, :pong పంపిస్తోంది
did-publish-request-received = DID పత్ర ప్రచురణ అభ్యర్థన అందింది
document-published = పత్రం ప్రచురించబడింది
did-publish-cid-reply-sent = DID ప్రచురణకు CID ప్రత్యుత్తరం పంపబడింది
did-publish-resolve-failed = ipfs-publish ప్రత్యుత్తరం అందించడానికి పంపిన వారిని పరిష్కరించడం విఫలమైంది
ipfs-store-request-received = IPFS నిల్వ అభ్యర్థన అందింది
ipfs-stored = కంటెంట్ IPFS లో నిల్వ చేయబడింది
ipfs-store-cid-reply-sent = CID ప్రత్యుత్తరం పంపబడింది
ipfs-store-resolve-failed = ipfs-store ప్రత్యుత్తరం అందించడానికి పంపిన వారిని పరిష్కరించడం విఫలమైంది

# నత్తి పంపిణీ
bootstrap-complete = Bootstrap పూర్తయింది
entity-loaded = నత్తి ప్లగిన్ లోడ్ చేయబడింది
entity-load-failed = నత్తి ప్లగిన్ లోడ్ చేయడం విఫలమైంది
root-list-entities = #root: నత్తుల జాబితా
entity-created = నత్తి సృష్టించబడింది
entity-reloaded = నత్తి ప్లగిన్ మళ్లీ లోడ్ చేయబడింది
entity-deleted = నత్తి తొలగించబడింది
entity-states-saving = IPFS కు నత్తి స్థితులు సేవ్ చేస్తోంది
entity-state-saving = నత్తి స్థితి సేవ్ చేస్తోంది
entity-state-saved = నత్తి స్థితి సేవ్ చేయబడింది
entity-state-empty = ప్లగిన్ ఖాళీ స్థితిని తిరిగి ఇచ్చింది, సేవ్ దాటవేయబడింది
entity-states-saved = నత్తి స్థితులు సేవ్ చేయబడ్డాయి

# మొదటి ప్రారంభం / స్వయంచాలక ప్రారంభీకరణ

# యాజమాన్యం
runtime-claimed = Runtime నమోదు చేయబడింది.

# రక్షిత రూట్ మూలకాలు
refuse-delete-root = అవసరమైన రూట్ మూలకాన్ని తొలగించడానికి దృఢంగా నిరాకరిస్తోంది
runtime-claim-persisted = యజమాని కాన్ఫిగరేషన్‌లో వ్రాయబడ్డారు.


# Namespace creation (:create)
crud-message-received = CRUD సందేశం అందుకోబడింది
crud-acl-updated = రూట్ ట్రాన్స్‌పోర్ట్ ACL నవీకరించబడింది

# CRUD validation errors
cidv1-required = విలువ తప్పనిసరిగా శుద్ధమైన CIDv1 అయి ఉండాలి ('b' తో ప్రారంభమవుతుంది; CIDv0 'Qm…' ఆమోదించబడదు)
config-key-protected = config కీ '%key%' రక్షితమైనది
config-key-no-delete = daemon config కీ '%key%' తొలగించడం సాధ్యం కాదు
config-key-not-manifest = config కీ '%key%' తెలిసిన manifest config కీ కాదు
wrong-crud-protocol = తప్పు CRUD ప్రోటోకాల్: %type%
entity-name-invalid = entity పేరు ముద్రించదగిన UTF-8 అయి ఉండాలి
reserved-entity-name = entity పేరు '%name%' రిజర్వు చేయబడింది
genesis-kind-owner-only = runtime యజమాని మాత్రమే genesis రకం entity‌ను సృష్టించగలరు
routing-prefix-invalid = రూటింగ్ ప్రిఫిక్స్ చెల్లదు; '#', '/' లేదా ఖాళీలు లేకుండా ఖాళీ కాని స్ట్రింగ్‌ను ఉపయోగించండి

# IPv6 config
ipv6-enabled = IPv6 ప్రారంభించబడింది — IPv4 మరియు IPv6 రెండింటికీ బైండ్ చేయబడుతోంది
ipv6-disabled = IPv6 నిష్క్రియం చేయబడింది — IPv4 మాత్రమే బైండ్ అవుతోంది (మళ్ళీ ప్రారంభించడానికి restart అవసరం)
ipv6-enable-restart-required = సేవ్ చేయబడింది. ఈ మార్పు అమలుకు restart అవసరం.
ipv6-enable-unchanged = ipv6_enable ఇప్పటికే ఆ విలువకు సెట్ చేయబడింది — మార్పు లేదు.

boot-default-root-config-populate-failed = డిఫాల్ట్ రూట్ కాన్ఫిగురేషన్ నింపడంలో వైఫల్యం
boot-default-root-config-populated = డిఫాల్ట్ రూట్ కాన్ఫిగురేషన్ నింపబడింది
boot-entity-load-processed = ఎంటిటీ ప్లగిన్లు లోడ్ చేయబడ్డాయి
boot-group-load-failed = బూట్ సమయంలో గ్రూప్ లోడ్ చేయడంలో వైఫల్యం
boot-group-loaded-into-cache = గ్రూప్ కాష్‌లో లోడ్ చేయబడింది
boot-kinds-overlay-applied = Kinds ఓవర్లే వర్తించబడింది
boot-kinds-overlay-no-change = Kinds ఓవర్లే మ్యానిఫెస్ట్‌లో ఏ మార్పూ చేయలేదు
boot-load-manifest-for-acl-cache-failed = ACL కాష్ నింపడానికి మ్యానిఫెస్ట్ లోడ్ చేయడంలో వైఫల్యం
boot-minimal-manifest-bootstrapped = కనీస మ్యానిఫెస్ట్ బూట్‌స్ట్రాప్ చేయబడింది
boot-minimal-manifest-not-found = IPNS లో రన్‌టైమ్ రూట్ CID కనుగొనబడలేదు; కనీస మ్యానిఫెస్ట్ బూట్‌స్ట్రాప్ చేస్తోంది
boot-no-root-entity = డిఫాల్ట్ రూట్ కాన్ఫిగురేషన్ కోసం రూట్ ఎంటిటీ నమోదు కాలేదు
boot-reconciled-owners-manifest-failed = బూట్ సమయంలో మ్యానిఫెస్ట్‌లో యజమానులను సమన్వయం చేయడంలో వైఫల్యం
boot-reconciled-owners-persist-failed = సమన్వయం చేయబడిన యజమానులను config.yaml లో సేవ్ చేయడంలో వైఫల్యం
boot-reconciled-owners-published = బూట్ సమయంలో config.yaml/--owner నుండి మ్యానిఫెస్ట్‌లో యజమానులు సమన్వయం చేయబడ్డారు
boot-root-acl-load-cache-failed = బూట్ సమయంలో రూట్ ACL లోడ్ చేయడంలో వైఫల్యం
boot-root-acl-load-failed = మ్యానిఫెస్ట్ నుండి రూట్ ACL లోడ్ చేయడంలో వైఫల్యం
boot-root-acl-loaded-from-manifest = రూట్ ట్రాన్స్‌పోర్ట్ ACL మ్యానిఫెస్ట్ నుండి లోడ్ చేయబడింది
boot-root-acl-loaded-into-cache = రూట్ ACL కాష్‌లో లోడ్ చేయబడింది
bootstrap-acl-published = ACL నోడ్ ప్రచురించబడింది
bootstrap-endpoint-close-stuck = 10 సె తర్వాత కూడా ఎండ్‌పాయింట్ అమలులో ఉన్న టాస్క్‌లచే నిరోధించబడింది; బలవంతంగా మూసివేత
bootstrap-endpoint-close-timeout = ఎండ్‌పాయింట్ మూసివేత 5 సె తర్వాత టైమ్‌అవుట్ అయింది; బలవంతంగా ముగింపు
bootstrap-entity-lifecycle-update-failed = ఎంటిటీ నవీకరించబడిన జీవిత చక్రాన్ని IPFS లో వ్రాయడంలో వైఫల్యం
bootstrap-entity-lifecycle-updated = ఎంటిటీ జీవిత చక్రం IPFS లో నవీకరించబడింది
bootstrap-entity-node-shutdown-updated = షట్‌డౌన్ సమయంలో ఎంటిటీ నోడ్ నవీకరించబడింది
bootstrap-entity-published = ఎంటిటీ నోడ్ ప్రచురించబడింది
bootstrap-entity-registering-prepublished = ముందుగా ప్రచురించిన ఎంటిటీని నమోదు చేస్తోంది
bootstrap-entity-registry-fetch-failed = ఎంటిటీ నోడ్ తీసుకోవడంలో వైఫల్యం
bootstrap-entity-registry-kind-extends-failed = Kind పొడిగింపు గొలుసు పరిష్కరించడంలో వైఫల్యం
bootstrap-entity-registry-kind-fetch-failed = Kind నోడ్ తీసుకోవడంలో వైఫల్యం
bootstrap-entity-registry-kind-missing = మ్యానిఫెస్ట్‌లో Kind కనుగొనబడలేదు; ఎంటిటీ దాటివేయబడింది
bootstrap-entity-registry-not-in-manifest = ఎంటిటీ రిజిస్ట్రీలో ఉంది కానీ మ్యానిఫెస్ట్‌లో లేదు; దాటివేయబడింది
bootstrap-entity-state-save-failed = ఎంటిటీ స్థితులు సేవ్ చేయడంలో వైఫల్యం
bootstrap-entity-state-shutdown-aborted = షట్‌డౌన్ రద్దు చేయబడింది; తదుపరి షట్‌డౌన్‌లో స్థితి సేవ్ చేయడానికి రన్‌టైమ్ సక్రియంగా ఉంది
bootstrap-entity-state-update-fetch-failed = స్థితి నవీకరణ కోసం ఎంటిటీ నోడ్ తీసుకోవడంలో వైఫల్యం
bootstrap-envelope-delivery-failed = ప్లగిన్ ఎన్వలప్ డెలివరీ విఫలమైంది; ఎన్వలప్ తొలగించబడింది
bootstrap-envelope-open-failed = ప్లగిన్ ఎన్వలప్: అవుట్‌గోయింగ్ మెయిల్‌బాక్స్ తెరవడంలో వైఫల్యం; ఎన్వలప్ తొలగించబడింది
bootstrap-group-published = గ్రూప్ నోడ్ ప్రచురించబడింది
bootstrap-kind-published = Kind నోడ్ ప్రచురించబడింది
bootstrap-kind-registry-extends-failed = రిజిస్ట్రీ కోసం Kind పొడిగింపు గొలుసు పరిష్కరించడంలో వైఫల్యం
bootstrap-kind-registry-fetch-log-failed = రిజిస్ట్రీ కోసం Kind నోడ్ తీసుకోవడంలో వైఫల్యం
bootstrap-kind-registry-hydrated = Kinds రిజిస్ట్రీ మ్యానిఫెస్ట్ నుండి నింపబడింది
bootstrap-kinds-overlay-pin-update-failed = Kinds ఓవర్లే తర్వాత పిన్/అప్‌డేట్ విఫలమైంది
bootstrap-kinds-overlay-published = Kinds ఓవర్లే తర్వాత రన్‌టైమ్ మ్యానిఫెస్ట్ ప్రచురించబడింది
bootstrap-kinds-tree-published = రన్‌టైమ్ Kinds చెట్టు ప్రచురించబడింది
bootstrap-lifecycle-manifest-pin-update-failed = జీవిత చక్రం నిలకడ తర్వాత పిన్/అప్‌డేట్ విఫలమైంది
bootstrap-lifecycle-manifest-publish-failed = జీవిత చక్రం పరివర్తన తర్వాత మ్యానిఫెస్ట్ ప్రచురించడంలో వైఫల్యం
bootstrap-lifecycle-manifest-published = జీవిత చక్రం పరివర్తన తర్వాత నవీకరించిన మ్యానిఫెస్ట్ ప్రచురించబడింది
bootstrap-manifest-fetch-failed = రన్‌టైమ్ మ్యానిఫెస్ట్ తీసుకోవడంలో వైఫల్యం
bootstrap-minimal-manifest-failed = కనీస మ్యానిఫెస్ట్ బూట్‌స్ట్రాప్ చేయడంలో వైఫల్యం
bootstrap-remote-root-pin-confirmed = రిమోట్ రూట్ పిన్నింగ్ నిర్ధారించబడింది
bootstrap-remote-root-pin-misconfigured = రిమోట్ రూట్ పిన్నింగ్ తప్పుగా కాన్ఫిగర్ చేయబడింది
bootstrap-root-acl-published = రూట్ ట్రాన్స్‌పోర్ట్ ACL ప్రచురించబడింది
bootstrap-root-cid-shutdown-persist-failed = షట్‌డౌన్ సమయంలో root_cid సేవ్ చేయడంలో వైఫల్యం
bootstrap-root-cid-shutdown-publish-failed = షట్‌డౌన్ సమయంలో runtime_ipns ప్రచురించడంలో వైఫల్యం
bootstrap-root-cid-shutdown-publish-succeeded = షట్‌డౌన్ సమయంలో runtime_ipns ప్రచురణ విజయవంతమైంది
bootstrap-root-cid-shutdown-publish-timeout = షట్‌డౌన్ సమయంలో runtime_ipns ప్రచురణ టైమ్‌అవుట్ అయింది
bootstrap-root-pin-replacement-failed = రిమోట్ రూట్ పిన్ రీప్లేస్‌మెంట్ వైఫల్యం తర్వాత కొనసాగుతోంది
bootstrap-root-pin-update-failed = బూట్‌స్ట్రాప్ తర్వాత పిన్/అప్‌డేట్ విఫలమైంది
bootstrap-runtime-manifest-published = రన్‌టైమ్ రూట్ మ్యానిఫెస్ట్ ప్రచురించబడింది
crud-message-rejected = CRUD సందేశం తిరస్కరించబడింది
entity-reload-current-node-load-failed = రీలోడ్‌కు ముందు ప్రస్తుత ఎంటిటీ నోడ్ తీసుకోవడంలో వైఫల్యం; ప్రస్తుత ప్లగిన్ నిలుపుకోబడింది
entity-reload-failed = ఎంటిటీ రీలోడ్ విఫలమైంది; తదుపరి రీలోడ్ వరకు నిలిపివేయబడింది
entity-reload-kind-extends-failed = ఎంటిటీ రీలోడ్ సమయంలో Kind పొడిగింపు గొలుసు పరిష్కరించడంలో వైఫల్యం
entity-reload-kind-fetch-failed = ఎంటిటీ రీలోడ్ సమయంలో Kind నోడ్ తీసుకోవడంలో వైఫల్యం
entity-reload-kind-lookup-failed = ఎంటిటీ రీలోడ్ సమయంలో Kind శోధన కోసం మ్యానిఫెస్ట్ తీసుకోవడంలో వైఫల్యం
entity-reload-kind-missing = మ్యానిఫెస్ట్‌లో Kind కనుగొనబడలేదు; ఎంటిటీ రీలోడ్ చేయడం సాధ్యం కాదు
entity-reload-manifest-state-update-failed = రీలోడ్‌కు ముందు ప్రస్తుత స్థితితో మ్యానిఫెస్ట్ నవీకరించడంలో వైఫల్యం; ప్రస్తుత ప్లగిన్ నిలుపుకోబడింది
entity-reload-skipped = రీలోడ్ గేట్ మూసివేయబడినందున ఎంటిటీ రీలోడ్ దాటివేయబడింది
entity-reload-started = ఎంటిటీ రీలోడ్ ప్రారంభమైంది
entity-reload-state-persist-failed = రీలోడ్‌కు ముందు ప్రస్తుత స్థితి సేవ్ చేయడంలో వైఫల్యం; ప్రస్తుత ప్లగిన్ నిలుపుకోబడింది
entity-reload-state-produced-failed = రీలోడ్ సమయంలో ఉత్పత్తి చేయబడిన స్థితి సేవ్ చేయడంలో వైఫల్యం
entity-reloaded-manifest-update-failed = మ్యానిఫెస్ట్‌లో రీలోడ్ చేయబడిన ఎంటిటీ నవీకరించడంలో వైఫల్యం
entity-reloaded-manifest-updated = రీలోడ్ చేయబడిన ఎంటిటీ మ్యానిఫెస్ట్‌లో నవీకరించబడింది
inbox-message-rejected = ఇన్‌బాక్స్ సందేశం తిరస్కరించబడింది
ma-create-entity-already-exists = ma_create_entity: ఎంటిటీ ఇప్పటికే ఉంది; ప్రస్తుత ఎంటిటీ నిలుపుకోబడింది
ma-create-entity-invalid-behaviour = ma_create_entity: చెల్లని ప్రవర్తన సూచన; దాటివేయబడింది
ma-create-entity-kind-missing = ma_create_entity: రిజిస్ట్రీలో Kind లేదు; దాటివేయబడింది
manifest-pin-update-failed = మ్యానిఫెస్ట్ pin_update విఫలమైంది
plugin-envelope-build-failed = ప్లగిన్ ఎన్వలప్: సందేశం నిర్మించడంలో వైఫల్యం; దాటివేయబడింది
plugin-envelope-create-requests-ignored = ప్లగిన్ ఎన్వలప్: సైడ్-ఎఫెక్ట్ సందర్భం లేకుండా సృష్టి అభ్యర్థనలు విస్మరించబడ్డాయి
plugin-envelope-local-dispatch-failed = ప్లగిన్ ఎన్వలప్: స్థానిక డిస్పాచ్ విఫలమైంది
plugin-envelope-local-dispatch-finish = ప్లగిన్ ఎన్వలప్: స్థానిక డిస్పాచ్ పూర్తైంది
plugin-envelope-local-dispatch-start = ప్లగిన్ ఎన్వలప్: స్థానిక డిస్పాచ్ ప్రారంభమైంది
plugin-envelope-local-gate-closed = ప్లగిన్ ఎన్వలప్: స్థానిక డిస్పాచ్ గేట్ మూసివేయబడింది
plugin-envelope-local-recipient-unknown = ప్లగిన్ ఎన్వలప్: తెలియని స్థానిక గ్రహీత; దాటివేయబడింది
plugin-envelope-local-timeout = ప్లగిన్ ఎన్వలప్: స్థానిక డిస్పాచ్ టైమ్‌అవుట్ అయింది
plugin-envelope-recipient-invalid = ప్లగిన్ ఎన్వలప్: చెల్లని గ్రహీత DID; దాటివేయబడింది
plugin-envelope-remote-limit = ప్లగిన్ ఎన్వలప్: రిమోట్ డెలివరీ పరిమితి చేరుకుంది; ఎన్వలప్ తొలగించబడింది
plugin-outbox-congested = ప్లగిన్ అవుట్‌బాక్స్ కిక్కిరిసింది; చానెల్ నిండిపోతే ఎన్వలప్‌లు తొలగించబడవచ్చు
plugin-outbox-drain-limit = ప్లగిన్ అవుట్‌బాక్స్ డ్రెయిన్ బడ్జెట్ అయిపోయింది; మిగిలిన ఎన్వలప్‌లు వాయిదా వేయబడ్డాయి
schedule-dispatch-firing = షెడ్యూల్ చేయబడిన డిస్పాచ్ జరుగుతోంది
schedule-entity-not-found = షెడ్యూల్ చేయబడిన డిస్పాచ్: ఎంటిటీ కనుగొనబడలేదు
schedule-random-chain-stopped = యాదృచ్ఛిక షెడ్యూల్ గొలుసు ఆగిపోయింది: కొత్త నిర్వచనంతో భర్తీ చేయబడింది
schedule-random-create-failed = తదుపరి యాదృచ్ఛిక టాస్క్ సృష్టించడంలో వైఫల్యం
schedule-random-reschedule-failed = యాదృచ్ఛిక టాస్క్ తిరిగి షెడ్యూల్ చేయడంలో వైఫల్యం
schedule-stale-dispatch-skipped = షెడ్యూల్ చేయబడిన డిస్పాచ్ దాటివేయబడింది: పాత షెడ్యూల్
scheduled-dispatch-error = షెడ్యూల్ చేయబడిన డిస్పాచ్‌లో లోపం
scheduled-dispatch-manifest-writer-unavailable = షెడ్యూల్ చేయబడిన డిస్పాచ్: మ్యానిఫెస్ట్ రైటర్ సిద్ధంగా లేదు; ఎంటిటీ స్థితి వేచి ఉంది

runtime-root-published = రన్‌టైమ్ రూట్ IPNSకి ప్రచురించబడింది
runtime-root-publish-failed = రన్‌టైమ్ రూట్‌ను IPNSకి ప్రచురించడంలో వైఫల్యం
runtime-root-publish-timeout = రన్‌టైమ్ రూట్ IPNS ప్రచురణ టైమ్‌అవుట్ అయింది
root-cid-persist-failed = configలో root_cid సేవ్ చేయడంలో వైఫల్యం
