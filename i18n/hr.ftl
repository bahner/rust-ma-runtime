# ma-runtime – Hrvatski
lang-name = Hrvatski

own-did-published = Vlastiti DID dokument objavljen na IPNS
own-did-publish-failed = Objavljivanje vlastitog DID dokumenta nije uspjelo
own-did-publish-timeout = Objavljivanje vlastitog DID dokumenta isteklo nakon 2 minute
started = ma runtime pokrenut
shutdown-requested = Zatvaranje zatraženo
closing-endpoint = Zatvaranje iroh krajnje točke...
shutdown-complete = Zatvaranje dovršeno
status-listening = Statusni poslužitelj sluša
ipfs-message-rejected = IPFS poruka odbijena
ctrlc-handler-failed = Upravljač Ctrl-C nije uspio
node-connected = Čvor spojen na protokol
received-encrypted-ma-msg = Primljena šifrirana ma poruka na /ma/ipfs/0.0.1
ping-received = Primljen :ping, šaljem :pong
did-publish-request-received = Primljen zahtjev za objavu DID dokumenta
document-published = Dokument objavljen
did-publish-cid-reply-sent = Poslan CID odgovor za objavu DID
did-publish-resolve-failed = Nije moguće razriješiti pošiljatelja za dostavu odgovora ipfs-publish
ipfs-store-request-received = Primljen zahtjev za pohranu IPFS
ipfs-stored = Sadržaj pohranjen na IPFS
ipfs-store-cid-reply-sent = CID odgovor poslan
ipfs-store-resolve-failed = Nije moguće razriješiti pošiljatelja za dostavu odgovora ipfs-store

# Slanje entiteta
bootstrap-complete = Bootstrap dovršen
entity-loaded = Dodatak entiteta učitan
entity-load-failed = Učitavanje dodatka entiteta nije uspjelo
root-list-entities = #root: popis entiteta
entity-created = Entitet stvoren
entity-reloaded = Dodatak entiteta ponovno učitan
entity-deleted = Entitet obrisan
entity-states-saving = Spremanje stanja entiteta u IPFS
entity-state-saving = Spremanje stanja entiteta
entity-state-saved = Stanje entiteta spremljeno
entity-state-empty = Dodatak vratio prazno stanje, spremanje preskočeno
entity-states-saved = Stanja entiteta spremljena

# Prvo pokretanje / auto-init

# Vlasništvo
runtime-claimed = Runtime registriran.

# Zaštićeni korijenski elementi
refuse-delete-root = Odlučno odbijam brisanje obveznog korijenskog elementa
runtime-claim-persisted = Vlasnik zapisan u konfiguraciju.


# Namespace creation (:create)
crud-message-received = Primljena CRUD poruka
crud-acl-updated = Korijenski transportni ACL ažuriran

# CRUD validation errors
cidv1-required = vrijednost mora biti goli CIDv1 (počinje s 'b'; CIDv0 'Qm…' nije prihvaćen)
config-key-protected = config ključ '%key%' je zaštićen
config-key-no-delete = daemon config ključ '%key%' ne može se brisati
config-key-not-manifest = config ključ '%key%' nije poznati manifest config ključ
wrong-crud-protocol = pogrešan CRUD protokol: %type%
entity-name-invalid = naziv entity mora biti ispisivi UTF-8
reserved-entity-name = naziv entity '%name%' je rezerviran
genesis-kind-owner-only = Samo vlasnik runtimea može stvoriti entity vrste genesis
routing-prefix-invalid = Neispravan prefiks usmjeravanja; upotrijebite neprazan niz bez '#', '/' ili razmaka

# IPv6 config
ipv6-enabled = IPv6 omogućen — vezuje IPv4 i IPv6 istovremeno
ipv6-disabled = IPv6 je onemogućen — veže se samo IPv4 (restart je potreban za ponovnu aktivaciju)
ipv6-enable-restart-required = Spremljeno. Potreban je restart kako bi ova promjena stupila na snagu.
ipv6-enable-unchanged = ipv6_enable je već postavljeno na tu vrijednost — nema promjene.

boot-default-root-config-populate-failed = Popunjavanje zadane korijenske konfiguracije nije uspjelo
boot-default-root-config-populated = Zadana korijenska konfiguracija popunjena
boot-entity-load-processed = Priključci entiteta učitani
boot-group-load-failed = Učitavanje grupe pri pokretanju nije uspjelo
boot-group-loaded-into-cache = Grupa učitana u predmemoriju
boot-kinds-overlay-applied = Preklapanje kinds primijenjeno
boot-kinds-overlay-no-change = Preklapanje kinds nije promijenilo manifest
boot-load-manifest-for-acl-cache-failed = Učitavanje manifesta za popunjavanje predmemorije ACL nije uspjelo
boot-minimal-manifest-bootstrapped = Minimalni manifest inicijaliziran
boot-minimal-manifest-not-found = Korijenska CID okoline izvođenja nije pronađena u IPNS; inicijalizacija minimalnog manifesta
boot-no-root-entity = Nijedna korijenska entiteta nije registrirana za zadanu korijensku konfiguraciju
boot-reconciled-owners-manifest-failed = Usklađivanje vlasnika u manifestu pri pokretanju nije uspjelo
boot-reconciled-owners-persist-failed = Spremanje usklađenih vlasnika u config.yaml nije uspjelo
boot-reconciled-owners-published = Vlasnici usklađeni iz config.yaml/--owner u manifest pri pokretanju
boot-root-acl-load-cache-failed = Učitavanje korijenske ACL pri pokretanju nije uspjelo
boot-root-acl-load-failed = Učitavanje korijenske ACL iz manifesta nije uspjelo
boot-root-acl-loaded-from-manifest = Korijenski transportni ACL učitan iz manifesta
boot-root-acl-loaded-into-cache = Korijenski ACL učitan u predmemoriju
bootstrap-acl-published = Čvor ACL objavljen
bootstrap-endpoint-close-stuck = Krajnja točka još je zadržana tekućim zadacima nakon 10 s; prisilno zatvaranje
bootstrap-endpoint-close-timeout = Zatvaranje krajnje točke isteklo je nakon 5 s; prisilni prekid
bootstrap-entity-lifecycle-update-failed = Pisanje ažuriranog životnog ciklusa entitete u IPFS nije uspjelo
bootstrap-entity-lifecycle-updated = Životni ciklus entitete ažuriran u IPFS
bootstrap-entity-node-shutdown-updated = Čvor entitete ažuriran pri gašenju
bootstrap-entity-published = Čvor entitete objavljen
bootstrap-entity-registering-prepublished = Registracija unaprijed objavljene entitete
bootstrap-entity-registry-fetch-failed = Dohvaćanje čvora entitete nije uspjelo
bootstrap-entity-registry-kind-extends-failed = Razrješavanje lanca proširenja kind nije uspjelo
bootstrap-entity-registry-kind-fetch-failed = Dohvaćanje čvora kind nije uspjelo
bootstrap-entity-registry-kind-missing = Kind nije pronađen u manifestu; entiteta preskočena
bootstrap-entity-registry-not-in-manifest = Entiteta u registru ali ne u manifestu; preskočena
bootstrap-entity-state-save-failed = Spremanje stanja entiteta nije uspjelo
bootstrap-entity-state-shutdown-aborted = Gašenje prekinuto; okolina ostaje aktivna za spremanje stanja pri sljedećem gašenju
bootstrap-entity-state-update-fetch-failed = Dohvaćanje čvora entitete za ažuriranje stanja nije uspjelo
bootstrap-envelope-delivery-failed = Dostava omotnice priključka nije uspjela; omotnica odbačena
bootstrap-envelope-open-failed = Omotnica priključka: otvaranje odlaznog sandučića nije uspjelo; omotnica odbačena
bootstrap-group-published = Čvor grupe objavljen
bootstrap-kind-published = Čvor kind objavljen
bootstrap-kind-registry-extends-failed = Razrješavanje lanca proširenja kind za registar nije uspjelo
bootstrap-kind-registry-fetch-log-failed = Dohvaćanje čvora kind za registar nije uspjelo
bootstrap-kind-registry-hydrated = Registar kinds popunjen iz manifesta
bootstrap-kinds-overlay-pin-update-failed = Prikvačivanje/ažuriranje nije uspjelo nakon preklapanja kinds
bootstrap-kinds-overlay-published = Manifest okoline objavljen nakon preklapanja kinds
bootstrap-kinds-tree-published = Stablo kinds okoline objavljeno
bootstrap-lifecycle-manifest-pin-update-failed = Prikvačivanje/ažuriranje nije uspjelo nakon pohrane životnog ciklusa
bootstrap-lifecycle-manifest-publish-failed = Objavljivanje manifesta nakon tranzicija životnog ciklusa nije uspjelo
bootstrap-lifecycle-manifest-published = Ažurirani manifest objavljen nakon tranzicija životnog ciklusa
bootstrap-manifest-fetch-failed = Dohvaćanje manifesta okoline nije uspjelo
bootstrap-minimal-manifest-failed = Inicijalizacija minimalnog manifesta nije uspjela
bootstrap-remote-root-pin-confirmed = Udaljeno korijenko prikvačivanje potvrđeno
bootstrap-remote-root-pin-misconfigured = Udaljeno korijenko prikvačivanje je pogrešno konfigurirano
bootstrap-root-acl-published = Korijenski transportni ACL objavljen
bootstrap-root-cid-shutdown-persist-failed = Pohrana root_cid pri gašenju nije uspjela
bootstrap-root-cid-shutdown-publish-failed = Objavljivanje runtime_ipns pri gašenju nije uspjelo
bootstrap-root-cid-shutdown-publish-succeeded = Objavljivanje runtime_ipns pri gašenju uspjelo
bootstrap-root-cid-shutdown-publish-timeout = Objavljivanje runtime_ipns pri gašenju isteklo
bootstrap-root-pin-replacement-failed = Nastavak nakon greške zamjene udaljenog korijenjog prikvačivanja
bootstrap-root-pin-update-failed = Prikvačivanje/ažuriranje nije uspjelo nakon pokretanja
bootstrap-runtime-manifest-published = Korijenski manifest okoline objavljen
crud-message-rejected = CRUD poruka odbijena
entity-reload-current-node-load-failed = Dohvaćanje trenutnog čvora entitete prije ponovnog učitavanja nije uspjelo; trenutni priključak zadržan
entity-reload-failed = Ponovno učitavanje entitete nije uspjelo; onemogućena do sljedećeg ponovnog učitavanja
entity-reload-kind-extends-failed = Razrješavanje lanca proširenja kind pri ponovnom učitavanju entitete nije uspjelo
entity-reload-kind-fetch-failed = Dohvaćanje čvora kind pri ponovnom učitavanju entitete nije uspjelo
entity-reload-kind-lookup-failed = Dohvaćanje manifesta za traženje kind pri ponovnom učitavanju entitete nije uspjelo
entity-reload-kind-missing = Kind nije pronađen u manifestu; entiteta se ne može ponovno učitati
entity-reload-manifest-state-update-failed = Ažuriranje manifesta s trenutnim stanjem prije ponovnog učitavanja nije uspjelo; trenutni priključak zadržan
entity-reload-skipped = Ponovno učitavanje entitete preskočeno jer je vrata ponovnog učitavanja zatvorena
entity-reload-started = Ponovno učitavanje entitete započelo
entity-reload-state-persist-failed = Pohrana trenutnog stanja prije ponovnog učitavanja nije uspjela; trenutni priključak zadržan
entity-reload-state-produced-failed = Pohrana stanja nastalog ponovnim učitavanjem nije uspjela
entity-reloaded-manifest-update-failed = Ažuriranje ponovo učitane entitete u manifestu nije uspjelo
entity-reloaded-manifest-updated = Ponovo učitana entiteta ažurirana u manifestu
inbox-message-rejected = Poruka sandučića odbijena
ma-create-entity-already-exists = ma_create_entity: entiteta već postoji; trenutna entiteta zadržana
ma-create-entity-invalid-behaviour = ma_create_entity: nevaljana referenca na ponašanje; preskočeno
ma-create-entity-kind-missing = ma_create_entity: kind nedostaje u registru; preskočeno
manifest-pin-update-failed = pin_update manifesta nije uspio
plugin-envelope-build-failed = Omotnica priključka: izgradnja poruke nije uspjela; preskočeno
plugin-envelope-create-requests-ignored = Omotnica priključka: zahtjevi za stvaranje zanemareni bez konteksta nuspojave
plugin-envelope-local-dispatch-failed = Omotnica priključka: lokalno slanje nije uspjelo
plugin-envelope-local-dispatch-finish = Omotnica priključka: lokalno slanje završeno
plugin-envelope-local-dispatch-start = Omotnica priključka: lokalno slanje započelo
plugin-envelope-local-gate-closed = Omotnica priključka: vrata lokalnog slanja su zatvorena
plugin-envelope-local-recipient-unknown = Omotnica priključka: nepoznati lokalni primatelj; preskočeno
plugin-envelope-local-timeout = Omotnica priključka: lokalno slanje isteklo
plugin-envelope-recipient-invalid = Omotnica priključka: nevaljani DID primatelja; preskočeno
plugin-envelope-remote-limit = Omotnica priključka: dostignut limit udaljene dostave; omotnica odbačena
plugin-outbox-congested = Odlazni sandučić priključka zagušen; omotnice se mogu odbaciti ako se kanal ispuni
plugin-outbox-drain-limit = Proračun pražnjenja odlaznog sandučića priključka iscrpljen; preostale omotnice odgođene
schedule-dispatch-firing = Zakazano slanje u tijeku
schedule-entity-not-found = Zakazano slanje: entiteta nije pronađena
schedule-random-chain-stopped = Nasumični zakazani lanac zaustavljen: zamijenjen novijom definicijom
schedule-random-create-failed = Stvaranje sljedećeg nasumičnog zadatka nije uspjelo
schedule-random-reschedule-failed = Preraspoređivanje nasumičnog zadatka nije uspjelo
schedule-stale-dispatch-skipped = Zakazano slanje preskočeno: zastarjeli raspored
scheduled-dispatch-error = Greška pri zakazanom slanju
scheduled-dispatch-manifest-writer-unavailable = Zakazano slanje: pisac manifesta nije spreman; stanje entitete čeka

runtime-root-published = Korijen runtimea objavljen na IPNS
runtime-root-publish-failed = Objavljivanje korijena runtimea na IPNS nije uspjelo
runtime-root-publish-timeout = Objavljivanje korijena runtimea na IPNS isteklo
root-cid-persist-failed = Pohrana root_cid u config nije uspjela
