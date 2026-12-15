# ma-runtime – Slovenčina
lang-name = Slovenčina

own-did-published = Vlastný DID dokument publikovaný na IPNS
own-did-publish-failed = Publikovanie vlastného DID dokumentu zlyhalo
own-did-publish-timeout = Publikovanie vlastného DID dokumentu vypršalo po 2 minútach
started = ma runtime spustený
shutdown-requested = Vypnutie požadované
closing-endpoint = Zatváranie iroh endpointu...
shutdown-complete = Vypnutie dokončené
status-listening = Stavový server počúva
ipfs-message-rejected = IPFS správa odmietnutá
ctrlc-handler-failed = Obsluha Ctrl-C zlyhala
node-connected = Uzol pripojený k protokolu
received-encrypted-ma-msg = Prijatá šifrovaná ma správa na /ma/ipfs/0.0.1
ping-received = Prijatý :ping, odosielam :pong
did-publish-request-received = Prijatá žiadosť o publikovanie DID dokumentu
document-published = Dokument publikovaný
did-publish-cid-reply-sent = Odoslaná CID odpoveď pre publikovanie DID
did-publish-resolve-failed = Nepodarilo sa preložiť odosielateľa na doručenie odpovede ipfs-publish
ipfs-store-request-received = Prijatá žiadosť o uloženie IPFS
ipfs-stored = Obsah uložený na IPFS
ipfs-store-cid-reply-sent = CID odpoveď odoslaná
ipfs-store-resolve-failed = Nepodarilo sa preložiť odosielateľa na doručenie odpovede ipfs-store

# Odosielanie entít
bootstrap-complete = Bootstrap dokončený
entity-loaded = Plugin entity načítaný
entity-load-failed = Načítanie pluginu entity zlyhalo
root-list-entities = #root: zoznam entít
entity-created = Entita vytvorená
entity-reloaded = Plugin entity znovu načítaný
entity-deleted = Entita zmazaná
entity-states-saving = Ukladanie stavov entít do IPFS
entity-state-saving = Ukladanie stavu entity
entity-state-saved = Stav entity uložený
entity-state-empty = Plugin vrátil prázdny stav, ukladanie preskočené
entity-states-saved = Stavy entít uložené

# Prvé spustenie / auto-init

# Vlastníctvo
runtime-claimed = Runtime registrovaný.

# Chránené koreňové prvky
refuse-delete-root = Dôrazne odmietam zmazať požadovaný koreňový prvok
runtime-claim-persisted = Vlastník zapísaný do konfigurácie.


# Namespace creation (:create)
crud-message-received = Prijatá správa CRUD
crud-acl-updated = Koreňový transportný ACL aktualizovaný

# CRUD validation errors
cidv1-required = hodnota musí byť holý CIDv1 (začína 'b'; CIDv0 'Qm…' nie je prijatý)
config-key-protected = konfiguračný kľúč '%key%' je chránený
config-key-no-delete = konfiguračný kľúč '%key%' démona nie je možné odstrániť
config-key-not-manifest = konfiguračný kľúč '%key%' nie je známym kľúčom manifest config
wrong-crud-protocol = nesprávny protokol CRUD: %type%
entity-name-invalid = názov entity musí byť tlačiteľné UTF-8
reserved-entity-name = názov entity '%name%' je rezervovaný
genesis-kind-owner-only = Iba vlastník runtime môže vytvoriť entity typu genesis
routing-prefix-invalid = Neplatný prefix smerovania; použite neprázdny reťazec bez '#', '/' alebo medzier

# IPv6 config
ipv6-enabled = IPv6 povolené — viaže sa na IPv4 aj IPv6
ipv6-disabled = IPv6 je zakázané — viaže sa iba IPv4 (na opätovné povolenie je potrebný restart)
ipv6-enable-restart-required = Uložené. Na uplatnenie tejto zmeny je potrebný restart.
ipv6-enable-unchanged = ipv6_enable je už nastavené na túto hodnotu — žiadna zmena.

boot-default-root-config-populate-failed = Nepodarilo sa naplniť predvolený koreň konfigurácie
boot-default-root-config-populated = Predvolený koreň konfigurácie naplnený
boot-entity-load-processed = Zásuvné moduly entít načítané
boot-group-load-failed = Nepodarilo sa načítať skupinu pri spustení
boot-group-loaded-into-cache = Skupina načítaná do vyrovnávacej pamäte
boot-kinds-overlay-applied = Prekrytie kinds aplikované
boot-kinds-overlay-no-change = Prekrytie kinds nevykonalo žiadne zmeny v manifeste
boot-load-manifest-for-acl-cache-failed = Nepodarilo sa načítať manifest pre naplnenie vyrovnávacej pamäte ACL
boot-minimal-manifest-bootstrapped = Minimálny manifest inicializovaný
boot-minimal-manifest-not-found = V IPNS sa nenašlo koreňové CID runtime; inicializácia minimálneho manifestu
boot-no-root-entity = Nie je registrovaná žiadna koreňová entita pre predvolený koreň konfigurácie
boot-reconciled-owners-manifest-failed = Nepodarilo sa odsúhlasiť vlastníkov v manifeste pri spustení
boot-reconciled-owners-persist-failed = Nepodarilo sa uložiť odsúhlasených vlastníkov do config.yaml
boot-reconciled-owners-published = Vlastníci odsúhlasení z config.yaml/--owner do manifestu pri spustení
boot-root-acl-load-cache-failed = Nepodarilo sa načítať koreňové ACL pri spustení
boot-root-acl-load-failed = Nepodarilo sa načítať koreňové ACL z manifestu
boot-root-acl-loaded-from-manifest = Koreňové prenosové ACL načítané z manifestu
boot-root-acl-loaded-into-cache = Koreňové ACL načítané do vyrovnávacej pamäte
bootstrap-acl-published = Uzol ACL publikovaný
bootstrap-endpoint-close-stuck = Endpoint je stále držaný bežiacimi úlohami po 10 s; vynútené zatvorenie
bootstrap-endpoint-close-timeout = Zatváranie endpointu vypršalo po 5 s; vynútené ukončenie
bootstrap-entity-lifecycle-update-failed = Nepodarilo sa zapísať aktualizovaný životný cyklus entity do IPFS
bootstrap-entity-lifecycle-updated = Životný cyklus entity aktualizovaný v IPFS
bootstrap-entity-node-shutdown-updated = Uzol entity aktualizovaný pri vypnutí
bootstrap-entity-published = Uzol entity publikovaný
bootstrap-entity-registering-prepublished = Registrácia vopred publikovanej entity
bootstrap-entity-registry-fetch-failed = Nepodarilo sa načítať uzol entity
bootstrap-entity-registry-kind-extends-failed = Nepodarilo sa preložiť reťazec rozšírení kind
bootstrap-entity-registry-kind-fetch-failed = Nepodarilo sa načítať uzol kind
bootstrap-entity-registry-kind-missing = Kind nenájdený v manifeste; entita preskočená
bootstrap-entity-registry-not-in-manifest = Entita v registri ale nie v manifeste, preskočená
bootstrap-entity-state-save-failed = Nepodarilo sa uložiť stavy entít
bootstrap-entity-state-shutdown-aborted = Vypnutie prerušené; runtime zostáva aktívny, aby bolo možné uložiť stav pri ďalšom pokuse o vypnutie
bootstrap-entity-state-update-fetch-failed = Nepodarilo sa načítať uzol entity pre aktualizáciu stavu
bootstrap-envelope-delivery-failed = Doručenie obálky zásuvného modulu zlyhalo; obálka zahodená
bootstrap-envelope-open-failed = Obálka zásuvného modulu: otvorenie odchádzajúcej pošty zlyhalo; obálka zahodená
bootstrap-group-published = Uzol skupiny publikovaný
bootstrap-kind-published = Uzol kind publikovaný
bootstrap-kind-registry-extends-failed = Nepodarilo sa preložiť reťazec rozšírení kind pre register
bootstrap-kind-registry-fetch-log-failed = Nepodarilo sa načítať uzol kind pre register
bootstrap-kind-registry-hydrated = Register kinds naplnený z manifestu
bootstrap-kinds-overlay-pin-update-failed = Pripnutie/aktualizácia zlyhalo po prekrytí kinds
bootstrap-kinds-overlay-published = Manifest runtime publikovaný po prekrytí kinds
bootstrap-kinds-tree-published = Strom kinds runtime publikovaný
bootstrap-lifecycle-manifest-pin-update-failed = Pripnutie/aktualizácia zlyhalo po perzistencii životného cyklu
bootstrap-lifecycle-manifest-publish-failed = Nepodarilo sa publikovať manifest po prechodoch životného cyklu
bootstrap-lifecycle-manifest-published = Aktualizovaný manifest publikovaný po prechodoch životného cyklu
bootstrap-manifest-fetch-failed = Nepodarilo sa načítať manifest runtime
bootstrap-minimal-manifest-failed = Nepodarilo sa inicializovať minimálny manifest
bootstrap-remote-root-pin-confirmed = Vzdialené koreňové pripnutie potvrdené
bootstrap-remote-root-pin-misconfigured = Vzdialené koreňové pripínanie je nesprávne nakonfigurované
bootstrap-root-acl-published = Koreňové prenosové ACL publikované
bootstrap-root-cid-shutdown-persist-failed = Nepodarilo sa perzistovať root_cid pri vypnutí
bootstrap-root-cid-shutdown-publish-failed = Publikácia runtime_ipns pri vypnutí zlyhala
bootstrap-root-cid-shutdown-publish-succeeded = Publikácia runtime_ipns pri vypnutí sa podarila
bootstrap-root-cid-shutdown-publish-timeout = Publikácia runtime_ipns pri vypnutí vypršala
bootstrap-root-pin-replacement-failed = Pokračovanie po chybe nahradenia vzdialeného koreňového pripnutia
bootstrap-root-pin-update-failed = Pripnutie/aktualizácia zlyhalo po bootstrape
bootstrap-runtime-manifest-published = Koreňový manifest runtime publikovaný
crud-message-rejected = Správa CRUD odmietnutá
entity-reload-current-node-load-failed = Nepodarilo sa načítať aktuálny uzol entity pred opätovným načítaním; aktuálny zásuvný modul zachovaný
entity-reload-failed = Opätovné načítanie entity zlyhalo; deaktivovaná do ďalšieho opätovného načítania
entity-reload-kind-extends-failed = Nepodarilo sa preložiť reťazec rozšírení kind pri opätovnom načítaní entity
entity-reload-kind-fetch-failed = Nepodarilo sa načítať uzol kind pri opätovnom načítaní entity
entity-reload-kind-lookup-failed = Nepodarilo sa načítať manifest pre vyhľadávanie kind pri opätovnom načítaní entity
entity-reload-kind-missing = Kind nenájdený v manifeste; entitu nie je možné znovu načítať
entity-reload-manifest-state-update-failed = Nepodarilo sa aktualizovať manifest s aktuálnym stavom pred opätovným načítaním; aktuálny zásuvný modul zachovaný
entity-reload-skipped = Opätovné načítanie entity preskočené, pretože brána opätovného načítania je zatvorená
entity-reload-started = Opätovné načítanie entity začalo
entity-reload-state-persist-failed = Nepodarilo sa perzistovať aktuálny stav pred opätovným načítaním; aktuálny zásuvný modul zachovaný
entity-reload-state-produced-failed = Nepodarilo sa perzistovať stav vzniklý pri opätovnom načítaní
entity-reloaded-manifest-update-failed = Nepodarilo sa aktualizovať opätovne načítanú entitu v manifeste
entity-reloaded-manifest-updated = Opätovne načítaná entita aktualizovaná v manifeste
inbox-message-rejected = Správa z doručenej pošty odmietnutá
ma-create-entity-already-exists = ma_create_entity: entita už existuje; aktuálna entita zachovaná
ma-create-entity-invalid-behaviour = ma_create_entity: neplatný odkaz na behaviour; preskočené
ma-create-entity-kind-missing = ma_create_entity: kind chýba v registri; preskočené
manifest-pin-update-failed = pin_update manifestu zlyhalo
plugin-envelope-build-failed = Obálka zásuvného modulu: zostavenie správy zlyhalo; preskočené
plugin-envelope-create-requests-ignored = Obálka zásuvného modulu: požiadavky na vytvorenie ignorované bez kontextu vedľajšieho efektu
plugin-envelope-local-dispatch-failed = Obálka zásuvného modulu: miestne odosielanie zlyhalo
plugin-envelope-local-dispatch-finish = Obálka zásuvného modulu: miestne odosielanie dokončené
plugin-envelope-local-dispatch-start = Obálka zásuvného modulu: miestne odosielanie začalo
plugin-envelope-local-gate-closed = Obálka zásuvného modulu: brána miestneho odosielania zatvorená
plugin-envelope-local-recipient-unknown = Obálka zásuvného modulu: neznámy miestny príjemca; preskočené
plugin-envelope-local-timeout = Obálka zásuvného modulu: miestne odosielanie vypršalo
plugin-envelope-recipient-invalid = Obálka zásuvného modulu: neplatné DID príjemcu; preskočené
plugin-envelope-remote-limit = Obálka zásuvného modulu: dosiahnutý limit vzdialeného doručovania; obálka zahodená
plugin-outbox-congested = Odchádzajúca pošta zásuvného modulu preťažená; obálky môžu byť zahodené ak sa kanál zaplní
plugin-outbox-drain-limit = Rozpočet vyprázdňovania odchádzajúcej pošty zásuvného modulu vyčerpaný; zostávajúce obálky odložené
schedule-dispatch-firing = Plánované odosielanie prebieha
schedule-entity-not-found = Plánované odosielanie: entita nenájdená
schedule-random-chain-stopped = Náhodný plánovaný reťazec zastavený: nahradený novšou definíciou
schedule-random-create-failed = Nepodarilo sa vytvoriť ďalšiu náhodnú úlohu
schedule-random-reschedule-failed = Nepodarilo sa preplánovat náhodnú úlohu
schedule-stale-dispatch-skipped = Plánované odosielanie preskočené: zastaraný plán
scheduled-dispatch-error = Chyba pri plánovanom odosielaní
scheduled-dispatch-manifest-writer-unavailable = Plánované odosielanie: zapisovač manifestu nie je pripravený; stav entity čaká

runtime-root-published = Koreň runtime bol publikovaný do IPNS
runtime-root-publish-failed = Publikácia koreňa runtime do IPNS zlyhala
runtime-root-publish-timeout = Publikácia koreňa runtime do IPNS vypršala
root-cid-persist-failed = Nepodarilo sa perzistovať root_cid do config
