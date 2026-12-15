# ma-runtime – Lietuvių
lang-name = Lietuvių

own-did-published = Savo DID dokumentas paskelbtas IPNS
own-did-publish-failed = Nepavyko paskelbti savo DID dokumento
own-did-publish-timeout = Savo DID dokumento skelbimas baigė laiką po 2 min.
started = ma runtime paleistas
shutdown-requested = Išjungimas paprašytas
closing-endpoint = Uždaromas iroh galinis taškas...
shutdown-complete = Išjungimas baigtas
status-listening = Būsenos serveris klauso
ipfs-message-rejected = IPFS žinutė atmesta
ctrlc-handler-failed = Ctrl-C tvarkytuvas nepavyko
node-connected = Mazgas prisijungė prie protokolo
received-encrypted-ma-msg = Gauta užšifruota ma žinutė /ma/ipfs/0.0.1
ping-received = Gautas :ping, siunčiu :pong
did-publish-request-received = Gauta DID dokumento skelbimo užklausa
document-published = Dokumentas paskelbtas
did-publish-cid-reply-sent = CID atsakymas išsiųstas DID skelbimui
did-publish-resolve-failed = Nepavyko išspręsti siuntėjo ipfs-publish atsakymui įteikti
ipfs-store-request-received = Gauta IPFS saugojimo užklausa
ipfs-stored = Turinys išsaugotas IPFS
ipfs-store-cid-reply-sent = CID atsakymas išsiųstas
ipfs-store-resolve-failed = Nepavyko išspręsti siuntėjo ipfs-store atsakymui įteikti

# Subjektų siuntimas
bootstrap-complete = Bootstrap baigtas
entity-loaded = Subjekto papildinys įkeltas
entity-load-failed = Nepavyko įkelti subjekto papildinio
root-list-entities = #root: subjektų sąrašas
entity-created = Subjektas sukurtas
entity-reloaded = Subjekto papildinys įkeltas iš naujo
entity-deleted = Subjektas ištrintas
entity-states-saving = Subjektų būsenų išsaugojimas į IPFS
entity-state-saving = Subjekto būsenos išsaugojimas
entity-state-saved = Subjekto būsena išsaugota
entity-state-empty = Papildinys grąžino tuščią būseną, saugojimas praleistas
entity-states-saved = Subjektų būsenos išsaugotos

# Pirmas paleidimas / auto-init

# Nuosavybė
runtime-claimed = Runtime užregistruotas.

# Apsaugoti šakniniai elementai
refuse-delete-root = Ryžtingai atsisakau ištrinti reikiamą šakninį elementą
runtime-claim-persisted = Savininkas įrašytas į konfigūraciją.


# Namespace creation (:create)
crud-message-received = Gauta CRUD žinutė
crud-acl-updated = Šakninis transporto ACL atnaujintas

# CRUD validation errors
cidv1-required = reikšmė turi būti gryna CIDv1 (prasideda 'b'; CIDv0 'Qm…' nepriimamas)
config-key-protected = konfigūracijos raktas '%key%' yra apsaugotas
config-key-no-delete = daemon konfigūracijos rakto '%key%' negalima ištrinti
config-key-not-manifest = konfigūracijos raktas '%key%' nėra žinomas manifest config raktas
wrong-crud-protocol = neteisingas CRUD protokolas: %type%
entity-name-invalid = entity pavadinimas turi būti spausdinamas UTF-8
reserved-entity-name = entity pavadinimas '%name%' yra rezervuotas
genesis-kind-owner-only = Tik runtime savininkas gali sukurti genesis tipo entity
routing-prefix-invalid = Neteisingas maršrutizavimo priešdėlis; naudokite netuščią eilutę be '#', '/' ar tarpų

# IPv6 config
ipv6-enabled = IPv6 įjungtas — susieta su IPv4 ir IPv6
ipv6-disabled = IPv6 išjungtas — siejamas tik IPv4 (norint vėl įjungti, reikalingas restart)
ipv6-enable-restart-required = Išsaugota. Norint, kad šis pakeitimas įsigaliotų, reikalingas restart.
ipv6-enable-unchanged = ipv6_enable jau nustatytas į tą reikšmę — jokių pakeitimų.

boot-default-root-config-populate-failed = Numatytosios šakninės konfigūracijos užpildymas nepavyko
boot-default-root-config-populated = Numatytoji šakninė konfigūracija užpildyta
boot-entity-load-processed = Objektų įskiepiai įkelti
boot-group-load-failed = Grupės įkėlimas paleidžiant nepavyko
boot-group-loaded-into-cache = Grupė įkelta į talpyklą
boot-kinds-overlay-applied = Kinds perdanga pritaikyta
boot-kinds-overlay-no-change = Kinds perdanga manifesto nepakeitė
boot-load-manifest-for-acl-cache-failed = Manifesto įkėlimas ACL talpyklai užpildyti nepavyko
boot-minimal-manifest-bootstrapped = Minimalus manifestas inicializuotas
boot-minimal-manifest-not-found = Vykdymo aplinkos šakninio CID nerasta IPNS; inicializuojamas minimalus manifestas
boot-no-root-entity = Numatytajai šakninei konfigūracijai neregistruotas šakninis objektas
boot-reconciled-owners-manifest-failed = Savininkų suderinimas manifeste paleidžiant nepavyko
boot-reconciled-owners-persist-failed = Suderintų savininkų išsaugojimas config.yaml nepavyko
boot-reconciled-owners-published = Savininkai suderinti iš config.yaml/--owner į manifestą paleidimo metu
boot-root-acl-load-cache-failed = Šakninio ACL įkėlimas paleidžiant nepavyko
boot-root-acl-load-failed = Šakninio ACL įkėlimas iš manifesto nepavyko
boot-root-acl-loaded-from-manifest = Šakninio transporto ACL įkeltas iš manifesto
boot-root-acl-loaded-into-cache = Šakninis ACL įkeltas į talpyklą
bootstrap-acl-published = ACL mazgas paskelbtas
bootstrap-endpoint-close-stuck = Galutinis taškas vis dar laikomas vykdomų užduočių po 10 s; priverstinis uždarymas
bootstrap-endpoint-close-timeout = Galutinio taško uždarymo laikas baigėsi po 5 s; priverstinis nutraukimas
bootstrap-entity-lifecycle-update-failed = Atnaujinto objekto gyvavimo ciklo įrašymas į IPFS nepavyko
bootstrap-entity-lifecycle-updated = Objekto gyvavimo ciklas atnaujintas IPFS
bootstrap-entity-node-shutdown-updated = Objekto mazgas atnaujintas išjungimo metu
bootstrap-entity-published = Objekto mazgas paskelbtas
bootstrap-entity-registering-prepublished = Iš anksto paskelbto objekto registravimas
bootstrap-entity-registry-fetch-failed = Objekto mazgo gavimas nepavyko
bootstrap-entity-registry-kind-extends-failed = Kind plėtinių grandinės išsprendimas nepavyko
bootstrap-entity-registry-kind-fetch-failed = Kind mazgo gavimas nepavyko
bootstrap-entity-registry-kind-missing = Kind nerastas manifeste; objektas praleistas
bootstrap-entity-registry-not-in-manifest = Objektas registre, bet ne manifeste; praleistas
bootstrap-entity-state-save-failed = Objektų būsenų išsaugojimas nepavyko
bootstrap-entity-state-shutdown-aborted = Išjungimas atšauktas; vykdymo aplinka lieka aktyvi, kad būtų galima išsaugoti būseną kitą kartą išjungiant
bootstrap-entity-state-update-fetch-failed = Objekto mazgo gavimas būsenai atnaujinti nepavyko
bootstrap-envelope-delivery-failed = Įskiepio voko pristatymas nepavyko; vokas išmestas
bootstrap-envelope-open-failed = Įskiepio vokas: siunčiamų laiškų dėžutės atidarymas nepavyko; vokas išmestas
bootstrap-group-published = Grupės mazgas paskelbtas
bootstrap-kind-published = Kind mazgas paskelbtas
bootstrap-kind-registry-extends-failed = Kind plėtinių grandinės išsprendimas registrui nepavyko
bootstrap-kind-registry-fetch-log-failed = Kind mazgo gavimas registrui nepavyko
bootstrap-kind-registry-hydrated = Kinds registras užpildytas iš manifesto
bootstrap-kinds-overlay-pin-update-failed = Prisegimas/atnaujinimas nepavyko po kinds perdangos
bootstrap-kinds-overlay-published = Vykdymo aplinkos manifestas paskelbtas po kinds perdangos
bootstrap-kinds-tree-published = Vykdymo aplinkos kinds medis paskelbtas
bootstrap-lifecycle-manifest-pin-update-failed = Prisegimas/atnaujinimas nepavyko po gyvavimo ciklo išsaugojimo
bootstrap-lifecycle-manifest-publish-failed = Manifesto paskelbimas po gyvavimo ciklo perėjimų nepavyko
bootstrap-lifecycle-manifest-published = Atnaujintas manifestas paskelbtas po gyvavimo ciklo perėjimų
bootstrap-manifest-fetch-failed = Vykdymo aplinkos manifesto gavimas nepavyko
bootstrap-minimal-manifest-failed = Minimalaus manifesto inicijavimas nepavyko
bootstrap-remote-root-pin-confirmed = Nuotolinis šakninis prisegimas patvirtintas
bootstrap-remote-root-pin-misconfigured = Nuotolinis šakninis prisegimas netinkamai sukonfigūruotas
bootstrap-root-acl-published = Šakninio transporto ACL paskelbtas
bootstrap-root-cid-shutdown-persist-failed = root_cid išsaugojimas išjungimo metu nepavyko
bootstrap-root-cid-shutdown-publish-failed = runtime_ipns paskelbimas išjungimo metu nepavyko
bootstrap-root-cid-shutdown-publish-succeeded = runtime_ipns paskelbimas išjungimo metu pavyko
bootstrap-root-cid-shutdown-publish-timeout = runtime_ipns paskelbimo laikas baigėsi išjungimo metu
bootstrap-root-pin-replacement-failed = Tęsiama po nuotolinio šakninio prisegimo pakeitimo klaidos
bootstrap-root-pin-update-failed = Prisegimas/atnaujinimas nepavyko po paleidimo
bootstrap-runtime-manifest-published = Vykdymo aplinkos šakninis manifestas paskelbtas
crud-message-rejected = CRUD žinutė atmesta
entity-reload-current-node-load-failed = Dabartinio objekto mazgo gavimas prieš perkrovimą nepavyko; dabartinis įskiepis išsaugotas
entity-reload-failed = Objekto perkrovimas nepavyko; išjungtas iki kito perkrovimo
entity-reload-kind-extends-failed = Kind plėtinių grandinės išsprendimas perkraunant objektą nepavyko
entity-reload-kind-fetch-failed = Kind mazgo gavimas perkraunant objektą nepavyko
entity-reload-kind-lookup-failed = Manifesto gavimas kind paieškai perkraunant objektą nepavyko
entity-reload-kind-missing = Kind nerastas manifeste; objektas negali būti perkrautas
entity-reload-manifest-state-update-failed = Manifesto atnaujinimas dabartine būsena prieš perkrovimą nepavyko; dabartinis įskiepis išsaugotas
entity-reload-skipped = Objekto perkrovimas praleistas, nes perkrovimo vartai uždaryti
entity-reload-started = Objekto perkrovimas pradėtas
entity-reload-state-persist-failed = Dabartinės būsenos išsaugojimas prieš perkrovimą nepavyko; dabartinis įskiepis išsaugotas
entity-reload-state-produced-failed = Perkrovimo metu sukurtos būsenos išsaugojimas nepavyko
entity-reloaded-manifest-update-failed = Perkrauto objekto atnaujinimas manifeste nepavyko
entity-reloaded-manifest-updated = Perkrautas objektas atnaujintas manifeste
inbox-message-rejected = Gaunamųjų laiškų žinutė atmesta
ma-create-entity-already-exists = ma_create_entity: objektas jau egzistuoja; dabartinis objektas išsaugotas
ma-create-entity-invalid-behaviour = ma_create_entity: neteisinga elgsenos nuoroda; praleista
ma-create-entity-kind-missing = ma_create_entity: kind trūksta registre; praleista
manifest-pin-update-failed = Manifesto pin_update nepavyko
plugin-envelope-build-failed = Įskiepio vokas: žinutės kūrimas nepavyko; praleista
plugin-envelope-create-requests-ignored = Įskiepio vokas: kūrimo užklausos ignoruojamos be šalutinio poveikio konteksto
plugin-envelope-local-dispatch-failed = Įskiepio vokas: vietinis siuntimas nepavyko
plugin-envelope-local-dispatch-finish = Įskiepio vokas: vietinis siuntimas baigtas
plugin-envelope-local-dispatch-start = Įskiepio vokas: vietinis siuntimas pradėtas
plugin-envelope-local-gate-closed = Įskiepio vokas: vietinio siuntimo vartai uždaryti
plugin-envelope-local-recipient-unknown = Įskiepio vokas: nežinomas vietinis gavėjas; praleista
plugin-envelope-local-timeout = Įskiepio vokas: vietinis siuntimas baigė laiką
plugin-envelope-recipient-invalid = Įskiepio vokas: neteisingas gavėjo DID; praleista
plugin-envelope-remote-limit = Įskiepio vokas: pasiekta nuotolinio pristatymo riba; vokas išmestas
plugin-outbox-congested = Įskiepio siunčiamų laiškų dėžutė perpildyta; vokai gali būti išmesti, jei kanalas prisipildys
plugin-outbox-drain-limit = Įskiepio siunčiamų laiškų dėžutės ištuštinimo biudžetas išeikvotas; likę vokai atidėti
schedule-dispatch-firing = Suplanuotas siuntimas vyksta
schedule-entity-not-found = Suplanuotas siuntimas: objektas nerastas
schedule-random-chain-stopped = Atsitiktinė suplanuota grandinė sustabdyta: pakeista naujesne apibrėžtimi
schedule-random-create-failed = Kitos atsitiktinės užduoties kūrimas nepavyko
schedule-random-reschedule-failed = Atsitiktinės užduoties persplanavimas nepavyko
schedule-stale-dispatch-skipped = Suplanuotas siuntimas praleistas: pasenęs grafikas
scheduled-dispatch-error = Klaida suplanuoto siuntimo metu
scheduled-dispatch-manifest-writer-unavailable = Suplanuotas siuntimas: manifesto rašytojas neparengtas; objekto būsena laukia

runtime-root-published = runtime šaknis paskelbta IPNS
runtime-root-publish-failed = runtime šaknies paskelbimas IPNS nepavyko
runtime-root-publish-timeout = runtime šaknies paskelbimo IPNS laikas baigėsi
root-cid-persist-failed = root_cid išsaugojimas config nepavyko
