# ma-runtime – Magyar
lang-name = Magyar

own-did-published = Saját DID dokumentum közzétéve az IPNS-ben
own-did-publish-failed = A saját DID dokumentum közzététele sikertelen
own-did-publish-timeout = A saját DID dokumentum közzététele 2 perc után időtúllépett
started = A ma runtime elindult
shutdown-requested = Leállás kérve
closing-endpoint = Az iroh végpont bezárása...
shutdown-complete = A leállás befejeződött
status-listening = Az állapotszerver figyel
ipfs-message-rejected = IPFS üzenet elutasítva
ctrlc-handler-failed = A Ctrl-C kezelő sikertelen volt
node-connected = Csomópont csatlakozott a protokollhoz
received-encrypted-ma-msg = Titkosított ma üzenet érkezett a /ma/ipfs/0.0.1 csatornán
ping-received = :ping érkezett, :pong küldése
did-publish-request-received = DID dokumentum közzétételi kérés érkezett
document-published = Dokumentum közzétéve
did-publish-cid-reply-sent = CID válasz elküldve a DID közzétételhez
did-publish-resolve-failed = A küldő feloldása sikertelen az ipfs-publish válasz kézbesítéséhez
ipfs-store-request-received = IPFS tárolási kérés érkezett
ipfs-stored = Tartalom eltárolva az IPFS-ben
ipfs-store-cid-reply-sent = CID válasz elküldve
ipfs-store-resolve-failed = A küldő feloldása sikertelen az ipfs-store válasz kézbesítéséhez

# Entitások kézbesítése
bootstrap-complete = Bootstrap kész
entity-loaded = Entitás bővítmény betöltve
entity-load-failed = Az entitás bővítmény betöltése sikertelen
root-list-entities = #root: entitások listája
entity-created = Entitás létrehozva
entity-reloaded = Entitás bővítmény újratöltve
entity-deleted = Entitás törölve
entity-states-saving = Entitásállapotok mentése az IPFS-be
entity-state-saving = Entitásállapot mentése
entity-state-saved = Entitásállapot mentve
entity-state-empty = A bővítmény üres állapotot adott vissza, mentés kihagyva
entity-states-saved = Entitásállapotok mentve

# Első indítás / auto-init

# Tulajdonjog
runtime-claimed = A runtime regisztrálva.

# Védett gyökérelemek
refuse-delete-root = Határozottan megtagadom a szükséges gyökérelem törlését
runtime-claim-persisted = A tulajdonos beírva a konfigurációba.


# Namespace creation (:create)
crud-message-received = CRUD üzenet érkezett
crud-acl-updated = Gyökér-átviteli ACL frissítve

# CRUD validation errors
cidv1-required = az értéknek egyszerű CIDv1-nek kell lennie ('b'-vel kezdődik; CIDv0 'Qm…' nem fogadható el)
config-key-protected = a '%key%' config kulcs védett
config-key-no-delete = a '%key%' daemon config kulcs nem törölhető
config-key-not-manifest = a '%key%' config kulcs nem ismert manifest config kulcs
wrong-crud-protocol = helytelen CRUD protokoll: %type%
entity-name-invalid = az entity neve nyomtatható UTF-8 legyen
reserved-entity-name = az entity neve '%name%' foglalt
genesis-kind-owner-only = Genesis típusú entity-t csak a runtime tulajdonosa hozhat létre
routing-prefix-invalid = Érvénytelen útválasztási előtag; használjon nem üres karakterláncot '#', '/' vagy szóköz nélkül

# IPv6 config
ipv6-enabled = IPv6 engedélyezve — IPv4 és IPv6 egyaránt kötve
ipv6-disabled = IPv6 letiltva — csak IPv4 kötődik (az újraengedélyezéshez restart szükséges)
ipv6-enable-restart-required = Mentve. A változtatás életbe lépéséhez restart szükséges.
ipv6-enable-unchanged = Az ipv6_enable már erre az értékre van beállítva — nincs változás.

boot-default-root-config-populate-failed = Az alapértelmezett gyökérkonfiguráció feltöltése sikertelen
boot-default-root-config-populated = Az alapértelmezett gyökérkonfiguráció feltöltve
boot-entity-load-processed = Entitás bővítmények betöltve
boot-group-load-failed = Csoport betöltése sikertelen indításkor
boot-group-loaded-into-cache = Csoport betöltve a gyorsítótárba
boot-kinds-overlay-applied = Kinds átfedés alkalmazva
boot-kinds-overlay-no-change = A kinds átfedés nem módosította a manifestet
boot-load-manifest-for-acl-cache-failed = A manifest betöltése az ACL gyorsítótár feltöltéséhez sikertelen
boot-minimal-manifest-bootstrapped = Minimális manifest inicializálva
boot-minimal-manifest-not-found = A futtatókörnyezet gyökér CID-je nem található az IPNS-ben; minimális manifest inicializálása
boot-no-root-entity = Nincs gyökér entitás regisztrálva az alapértelmezett gyökérkonﬁgurációhoz
boot-reconciled-owners-manifest-failed = A tulajdonosok egyeztetése a manifestben indításkor sikertelen
boot-reconciled-owners-persist-failed = Az egyeztetett tulajdonosok mentése a config.yaml fájlba sikertelen
boot-reconciled-owners-published = Tulajdonosok egyeztetve a config.yaml/--owner fájlból a manifestbe indításkor
boot-root-acl-load-cache-failed = A gyökér ACL betöltése sikertelen indításkor
boot-root-acl-load-failed = A gyökér ACL betöltése a manifestből sikertelen
boot-root-acl-loaded-from-manifest = Gyökér átviteli ACL betöltve a manifestből
boot-root-acl-loaded-into-cache = Gyökér ACL betöltve a gyorsítótárba
bootstrap-acl-published = ACL csomópont közzétéve
bootstrap-endpoint-close-stuck = A végpont 10 mp elteltével is fut; kényszerített bezárás
bootstrap-endpoint-close-timeout = A végpont bezárása 5 mp után lejárt; kényszerített leállítás
bootstrap-entity-lifecycle-update-failed = A frissített entitás életciklus írása az IPFS-be sikertelen
bootstrap-entity-lifecycle-updated = Entitás életciklus frissítve az IPFS-ben
bootstrap-entity-node-shutdown-updated = Entitás csomópont frissítve leállításkor
bootstrap-entity-published = Entitás csomópont közzétéve
bootstrap-entity-registering-prepublished = Előre közzétett entitás regisztrálása
bootstrap-entity-registry-fetch-failed = Entitás csomópont lekérése sikertelen
bootstrap-entity-registry-kind-extends-failed = A kind kiterjesztési lánc feloldása sikertelen
bootstrap-entity-registry-kind-fetch-failed = Kind csomópont lekérése sikertelen
bootstrap-entity-registry-kind-missing = Kind nem található a manifestben; entitás kihagyva
bootstrap-entity-registry-not-in-manifest = Entitás a regiszterben de nem a manifestben; kihagyva
bootstrap-entity-state-save-failed = Entitásállapotok mentése sikertelen
bootstrap-entity-state-shutdown-aborted = Leállítás megszakítva; a futtatókörnyezet aktív marad az állapot mentéséhez a következő leállításkor
bootstrap-entity-state-update-fetch-failed = Entitás csomópont lekérése az állapot frissítéséhez sikertelen
bootstrap-envelope-delivery-failed = Bővítmény boríték kézbesítése sikertelen; boríték eldobva
bootstrap-envelope-open-failed = Bővítmény boríték: a kimenő postafiók megnyitása sikertelen; boríték eldobva
bootstrap-group-published = Csoport csomópont közzétéve
bootstrap-kind-published = Kind csomópont közzétéve
bootstrap-kind-registry-extends-failed = A kind kiterjesztési lánc feloldása a regiszterhez sikertelen
bootstrap-kind-registry-fetch-log-failed = Kind csomópont lekérése a regiszterhez sikertelen
bootstrap-kind-registry-hydrated = Kinds regiszter feltöltve a manifestből
bootstrap-kinds-overlay-pin-update-failed = Rögzítés/frissítés sikertelen a kinds átfedés után
bootstrap-kinds-overlay-published = Futtatókörnyezet manifest közzétéve a kinds átfedés után
bootstrap-kinds-tree-published = Futtatókörnyezet kinds fa közzétéve
bootstrap-lifecycle-manifest-pin-update-failed = Rögzítés/frissítés sikertelen az életciklus megőrzése után
bootstrap-lifecycle-manifest-publish-failed = A manifest közzététele az életciklus-átmenetek után sikertelen
bootstrap-lifecycle-manifest-published = Frissített manifest közzétéve az életciklus-átmenetek után
bootstrap-manifest-fetch-failed = Futtatókörnyezet manifest lekérése sikertelen
bootstrap-minimal-manifest-failed = Minimális manifest inicializálása sikertelen
bootstrap-remote-root-pin-confirmed = Távoli gyökér rögzítés megerősítve
bootstrap-remote-root-pin-misconfigured = A távoli gyökér rögzítés helytelenül van beállítva
bootstrap-root-acl-published = Gyökér átviteli ACL közzétéve
bootstrap-root-cid-shutdown-persist-failed = A root_cid megőrzése leállításkor sikertelen
bootstrap-root-cid-shutdown-publish-failed = A runtime_ipns közzététele leállításkor sikertelen
bootstrap-root-cid-shutdown-publish-succeeded = A runtime_ipns közzététele leállításkor sikeres
bootstrap-root-cid-shutdown-publish-timeout = A runtime_ipns közzétételének ideje lejárt leállításkor
bootstrap-root-pin-replacement-failed = Folytatás a távoli gyökér rögzítés csere hibája után
bootstrap-root-pin-update-failed = Rögzítés/frissítés sikertelen a bootstrap után
bootstrap-runtime-manifest-published = Futtatókörnyezet gyökér manifest közzétéve
crud-message-rejected = CRUD üzenet elutasítva
entity-reload-current-node-load-failed = Az aktuális entitás csomópont lekérése az újratöltés előtt sikertelen; az aktuális bővítmény megőrizve
entity-reload-failed = Entitás újratöltése sikertelen; letiltva a következő újratöltésig
entity-reload-kind-extends-failed = A kind kiterjesztési lánc feloldása az entitás újratöltésekor sikertelen
entity-reload-kind-fetch-failed = Kind csomópont lekérése az entitás újratöltésekor sikertelen
entity-reload-kind-lookup-failed = Manifest lekérése a kind kereséséhez az entitás újratöltésekor sikertelen
entity-reload-kind-missing = Kind nem található a manifestben; az entitás nem tölthető újra
entity-reload-manifest-state-update-failed = A manifest frissítése az aktuális állapottal az újratöltés előtt sikertelen; az aktuális bővítmény megőrizve
entity-reload-skipped = Entitás újratöltése kihagyva, mert az újratöltési kapu zárva van
entity-reload-started = Entitás újratöltése elkezdődött
entity-reload-state-persist-failed = Az aktuális állapot megőrzése az újratöltés előtt sikertelen; az aktuális bővítmény megőrizve
entity-reload-state-produced-failed = Az újratöltés során keletkezett állapot megőrzése sikertelen
entity-reloaded-manifest-update-failed = Az újratöltött entitás frissítése a manifestben sikertelen
entity-reloaded-manifest-updated = Újratöltött entitás frissítve a manifestben
inbox-message-rejected = Bejövő postafiók üzenete elutasítva
ma-create-entity-already-exists = ma_create_entity: az entitás már létezik; az aktuális entitás megőrizve
ma-create-entity-invalid-behaviour = ma_create_entity: érvénytelen viselkedés hivatkozás; kihagyva
ma-create-entity-kind-missing = ma_create_entity: kind hiányzik a regiszterből; kihagyva
manifest-pin-update-failed = Manifest pin_update sikertelen
plugin-envelope-build-failed = Bővítmény boríték: üzenet felépítése sikertelen; kihagyva
plugin-envelope-create-requests-ignored = Bővítmény boríték: létrehozási kérések figyelmen kívül hagyva mellékhatás-kontextus nélkül
plugin-envelope-local-dispatch-failed = Bővítmény boríték: helyi küldés sikertelen
plugin-envelope-local-dispatch-finish = Bővítmény boríték: helyi küldés befejezve
plugin-envelope-local-dispatch-start = Bővítmény boríték: helyi küldés elkezdődött
plugin-envelope-local-gate-closed = Bővítmény boríték: helyi küldési kapu zárva
plugin-envelope-local-recipient-unknown = Bővítmény boríték: ismeretlen helyi címzett; kihagyva
plugin-envelope-local-timeout = Bővítmény boríték: helyi küldés lejárt
plugin-envelope-recipient-invalid = Bővítmény boríték: érvénytelen DID-jű címzett; kihagyva
plugin-envelope-remote-limit = Bővítmény boríték: távoli kézbesítési korlát elérve; boríték eldobva
plugin-outbox-congested = Bővítmény kimenő postafiók túlterhelt; borítékok eldobhatók ha a csatorna megtelik
plugin-outbox-drain-limit = Bővítmény kimenő postafiók ürítési keret kimerült; maradék borítékok elhalasztva
schedule-dispatch-firing = Ütemezett küldés folyamatban
schedule-entity-not-found = Ütemezett küldés: entitás nem található
schedule-random-chain-stopped = Véletlen ütemezett lánc megállítva: újabb definíció váltotta fel
schedule-random-create-failed = Következő véletlen feladat létrehozása sikertelen
schedule-random-reschedule-failed = Véletlen feladat átütemezése sikertelen
schedule-stale-dispatch-skipped = Ütemezett küldés kihagyva: elavult ütemezés
scheduled-dispatch-error = Hiba az ütemezett küldésnél
scheduled-dispatch-manifest-writer-unavailable = Ütemezett küldés: manifest-író nem kész; entitásállapot vár

runtime-root-published = A runtime gyökere közzétéve az IPNS-en
runtime-root-publish-failed = A runtime gyökerének közzététele az IPNS-en sikertelen
runtime-root-publish-timeout = A runtime gyökere IPNS-közzétételének ideje lejárt
root-cid-persist-failed = A root_cid mentése a configba sikertelen
