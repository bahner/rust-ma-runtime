# ma-runtime – Dansk
lang-name = Dansk

own-did-published = Eget DID-dokument publiceret på IPNS
own-did-publish-failed = Publicering af eget DID-dokument mislykkedes
own-did-publish-timeout = Publicering af eget DID-dokument udløb efter 2 minutter
started = ma runtime startet
shutdown-requested = Nedlukning anmodet
closing-endpoint = Lukker iroh-slutpunkt...
shutdown-complete = Nedlukning fuldført
status-listening = Statusserver lytter
ipfs-message-rejected = IPFS-besked afvist
ctrlc-handler-failed = Ctrl-C-håndtering mislykkedes
node-connected = Node tilsluttet protokol
received-encrypted-ma-msg = Krypteret ma-besked modtaget på /ma/ipfs/0.0.1
ping-received = :ping modtaget, sender :pong
did-publish-request-received = Anmodning om publicering af DID-dokument modtaget
document-published = Dokument publiceret
did-publish-cid-reply-sent = CID-svar sendt for DID-publicering
did-publish-resolve-failed = Kunne ikke opløse afsender for at levere ipfs-publish-svar
ipfs-store-request-received = IPFS-lagringsanmodning modtaget
ipfs-stored = Indhold gemt på IPFS
ipfs-store-cid-reply-sent = CID-svar sendt
ipfs-store-resolve-failed = Kunne ikke opløse afsender for at levere ipfs-store-svar

# Enhedsafsendelse
bootstrap-complete = Bootstrap fuldført
entity-loaded = Enhedsplugin indlæst
entity-load-failed = Indlæsning af enhedsplugin mislykkedes
root-list-entities = #root: list enheder
entity-created = Enhed oprettet
entity-reloaded = Enhedsplugin genindlæst
entity-deleted = Enhed slettet
entity-states-saving = Gemmer enhedstilstande til IPFS
entity-state-saving = Gemmer enhedstilstand
entity-state-saved = Enhedstilstand gemt
entity-state-empty = Plugin returnerede tom tilstand, gemning springes over
entity-states-saved = Enhedstilstande gemt

# Første start / auto-init

# Ejerskab
runtime-claimed = Runtime registreret.

# Beskyttede rodelementer
refuse-delete-root = Nægter bestemt at slette et påkrævet rodelement
runtime-claim-persisted = Ejer skrevet til konfiguration.


# Namespace creation (:create)
crud-message-received = CRUD-besked modtaget
crud-acl-updated = Root-transport-ACL opdateret

# CRUD validation errors
cidv1-required = værdien skal være en ren CIDv1 (starter med 'b'; CIDv0 'Qm…' accepteres ikke)
config-key-protected = konfigurationsnøglen '%key%' er beskyttet
config-key-no-delete = daemon-konfigurationsnøglen '%key%' kan ikke slettes
config-key-not-manifest = konfigurationsnøglen '%key%' er ikke en kendt manifest config-nøgle
wrong-crud-protocol = forkert CRUD-protokoll: %type%
entity-name-invalid = entity-navn skal være udskrivbart UTF-8
reserved-entity-name = entity-navn '%name%' er reserveret
genesis-kind-owner-only = Kun en runtime-ejer må oprette en entity af typen genesis
routing-prefix-invalid = Ugyldigt routing-præfiks; brug en ikke-tom streng uden '#', '/' eller mellemrum

# IPv6 config
ipv6-enabled = IPv6 aktiveret — binder til både IPv4 og IPv6
ipv6-disabled = IPv6 er deaktiveret — binder kun IPv4 (restart er nødvendig for at genaktivere)
ipv6-enable-restart-required = Gemt. Restart er nødvendig, for at ændringen træder i kraft.
ipv6-enable-unchanged = ipv6_enable er allerede sat til den værdi — ingen ændring.

boot-default-root-config-populate-failed = Kunne ikke udfylde standard-konfigurationsroden
boot-default-root-config-populated = Standard-konfigurationsroden udfyldt
boot-entity-load-processed = Enhedsplugins indlæst
boot-group-load-failed = Kunne ikke indlæse gruppe ved opstart
boot-group-loaded-into-cache = Gruppe indlæst i cache
boot-kinds-overlay-applied = Kinds-overlay anvendt
boot-kinds-overlay-no-change = Kinds-overlay foretog ingen ændringer i manifestet
boot-load-manifest-for-acl-cache-failed = Kunne ikke indlæse manifest til ACL-cache-udfyldning
boot-minimal-manifest-bootstrapped = Minimalt manifest initialiseret
boot-minimal-manifest-not-found = Ingen runtime-rod-CID fundet i IPNS; initialiserer minimalt manifest
boot-no-root-entity = Ingen rodentitet registreret for standard-konfigurationsroden
boot-reconciled-owners-manifest-failed = Kunne ikke afstemme ejere i manifest ved opstart
boot-reconciled-owners-persist-failed = Kunne ikke gemme afstemte ejere i config.yaml
boot-reconciled-owners-published = Ejere afstemt fra config.yaml/--owner i manifest ved opstart
boot-root-acl-load-cache-failed = Kunne ikke indlæse rod-ACL ved opstart
boot-root-acl-load-failed = Kunne ikke indlæse rod-ACL fra manifest
boot-root-acl-loaded-from-manifest = Rod-transport-ACL indlæst fra manifest
boot-root-acl-loaded-into-cache = Rod-ACL indlæst i cache
bootstrap-acl-published = ACL-knude offentliggjort
bootstrap-endpoint-close-stuck = Endpoint holdes stadig af kørende opgaver efter 10 s; tvungen lukning
bootstrap-endpoint-close-timeout = Lukning af endpoint udløb efter 5 s; tvungen afslutning
bootstrap-entity-lifecycle-update-failed = Kunne ikke skrive opdateret enhedslivscyklus til IPFS
bootstrap-entity-lifecycle-updated = Enhedslivscyklus opdateret i IPFS
bootstrap-entity-node-shutdown-updated = Enhedsknude opdateret ved nedlukning
bootstrap-entity-published = Enhedsknude offentliggjort
bootstrap-entity-registering-prepublished = Registrerer forudoffentliggjort enhed
bootstrap-entity-registry-fetch-failed = Kunne ikke hente enhedsknude
bootstrap-entity-registry-kind-extends-failed = Kunne ikke opløse kind-udvidelseskæden
bootstrap-entity-registry-kind-fetch-failed = Kunne ikke hente kind-knude
bootstrap-entity-registry-kind-missing = Kind ikke fundet i manifest; springer enhed over
bootstrap-entity-registry-not-in-manifest = Enhed i registret men ikke i manifest, springes over
bootstrap-entity-state-save-failed = Kunne ikke gemme enhedstilstande
bootstrap-entity-state-shutdown-aborted = Nedlukning afbrudt; runtime forbliver aktiv så tilstanden kan gemmes ved næste nedlukningsforsøg
bootstrap-entity-state-update-fetch-failed = Kunne ikke hente enhedsknude til tilstandsopdatering
bootstrap-envelope-delivery-failed = Plugin-konvolutlevering mislykkedes; konvolut kasseret
bootstrap-envelope-open-failed = Plugin-konvolut: åbning af udbakke mislykkedes; konvolut kasseret
bootstrap-group-published = Gruppeknude offentliggjort
bootstrap-kind-published = Kind-knude offentliggjort
bootstrap-kind-registry-extends-failed = Kunne ikke opløse kind-udvidelseskæden for registret
bootstrap-kind-registry-fetch-log-failed = Kunne ikke hente kind-knude for registret
bootstrap-kind-registry-hydrated = Kind-registret hydreret fra manifest
bootstrap-kinds-overlay-pin-update-failed = Pin/opdatering mislykkedes efter kinds-overlay
bootstrap-kinds-overlay-published = Runtime-manifest offentliggjort efter kinds-overlay
bootstrap-kinds-tree-published = Runtime kinds-træ offentliggjort
bootstrap-lifecycle-manifest-pin-update-failed = Pin/opdatering mislykkedes efter livscyklusspersistering
bootstrap-lifecycle-manifest-publish-failed = Kunne ikke offentliggøre manifest efter livscyklusovergange
bootstrap-lifecycle-manifest-published = Opdateret manifest offentliggjort efter livscyklusovergange
bootstrap-manifest-fetch-failed = Kunne ikke hente runtime-manifest
bootstrap-minimal-manifest-failed = Kunne ikke initialisere minimalt manifest
bootstrap-remote-root-pin-confirmed = Ekstern rod-pin bekræftet
bootstrap-remote-root-pin-misconfigured = Ekstern rod-pinning er fejlkonfigureret
bootstrap-root-acl-published = Rod-transport-ACL offentliggjort
bootstrap-root-cid-shutdown-persist-failed = Kunne ikke persistere root_cid ved nedlukning
bootstrap-root-cid-shutdown-publish-failed = runtime_ipns-publicering ved nedlukning mislykkedes
bootstrap-root-cid-shutdown-publish-succeeded = runtime_ipns-publicering ved nedlukning lykkedes
bootstrap-root-cid-shutdown-publish-timeout = runtime_ipns-publicering ved nedlukning udløb
bootstrap-root-pin-replacement-failed = Fortsætter efter fejl ved erstatning af ekstern rod-pin
bootstrap-root-pin-update-failed = Pin/opdatering mislykkedes efter bootstrap
bootstrap-runtime-manifest-published = Runtime rod-manifest offentliggjort
crud-message-rejected = CRUD-besked afvist
entity-reload-current-node-load-failed = Kunne ikke indlæse nuværende enhedsknude før genindlæsning; beholder nuværende plugin
entity-reload-failed = Enhed kunne ikke genindlæses; deaktiveres indtil næste genindlæsning
entity-reload-kind-extends-failed = Kunne ikke opløse kind-udvidelseskæden under enhedsgenindlæsning
entity-reload-kind-fetch-failed = Kunne ikke hente kind-knude under enhedsgenindlæsning
entity-reload-kind-lookup-failed = Kunne ikke indlæse manifest til kind-opslag under enhedsgenindlæsning
entity-reload-kind-missing = Kind ikke fundet i manifest; kan ikke genindlæse enhed
entity-reload-manifest-state-update-failed = Kunne ikke opdatere manifest med nuværende tilstand før genindlæsning; beholder nuværende plugin
entity-reload-skipped = Enhedsgenindlæsning sprunget over da genindlæsningsporten er lukket
entity-reload-started = Enhedsgenindlæsning startet
entity-reload-state-persist-failed = Kunne ikke persistere nuværende tilstand før genindlæsning; beholder nuværende plugin
entity-reload-state-produced-failed = Kunne ikke persistere tilstand produceret under genindlæsning
entity-reloaded-manifest-update-failed = Kunne ikke opdatere genindlæst enhed i manifest
entity-reloaded-manifest-updated = Genindlæst enhed opdateret i manifest
inbox-message-rejected = Indbakkebesked afvist
ma-create-entity-already-exists = ma_create_entity: enhed eksisterer allerede; beholder nuværende enhed
ma-create-entity-invalid-behaviour = ma_create_entity: ugyldig behaviour-reference; sprunget over
ma-create-entity-kind-missing = ma_create_entity: kind ikke i registret; sprunget over
manifest-pin-update-failed = Manifest pin_update mislykkedes
plugin-envelope-build-failed = Plugin-konvolut: kunne ikke bygge besked; sprunget over
plugin-envelope-create-requests-ignored = Plugin-konvolut: oprettelsesforespørgsler ignoreret uden sideeffekt-kontekst
plugin-envelope-local-dispatch-failed = Plugin-konvolut: lokal dispatch mislykkedes
plugin-envelope-local-dispatch-finish = Plugin-konvolut: lokal dispatch afsluttet
plugin-envelope-local-dispatch-start = Plugin-konvolut: lokal dispatch startet
plugin-envelope-local-gate-closed = Plugin-konvolut: lokal dispatch-port lukket
plugin-envelope-local-recipient-unknown = Plugin-konvolut: ukendt lokal modtager; sprunget over
plugin-envelope-local-timeout = Plugin-konvolut: lokal dispatch udløb
plugin-envelope-recipient-invalid = Plugin-konvolut: ugyldig modtager-DID; sprunget over
plugin-envelope-remote-limit = Plugin-konvolut: ekstern leveringsgrænse nået; konvolut kasseret
plugin-outbox-congested = Plugin-udbakke overbelastet; konvolutter kan kasseres hvis kanalen fyldes
plugin-outbox-drain-limit = Plugin-udbakke tømningsbudget opbrugt; resterende konvolutter udsat
schedule-dispatch-firing = Planlagt dispatch udføres
schedule-entity-not-found = Planlagt dispatch: enhed ikke fundet
schedule-random-chain-stopped = Tilfældig tidsplan-kæde stoppet: erstattet af nyere definition
schedule-random-create-failed = Kunne ikke oprette næste tilfældige job
schedule-random-reschedule-failed = Kunne ikke omplanlægge tilfældig job
schedule-stale-dispatch-skipped = Planlagt dispatch sprunget over: forældet tidsplan
scheduled-dispatch-error = Fejl ved planlagt dispatch
scheduled-dispatch-manifest-writer-unavailable = Planlagt dispatch: manifest-skribent er ikke klar; enhedstilstand afventer

runtime-root-published = runtime-roden er publiceret til IPNS
runtime-root-publish-failed = publicering af runtime-roden til IPNS mislykkedes
runtime-root-publish-timeout = publicering af runtime-roden til IPNS udløb
root-cid-persist-failed = kunne ikke gemme root_cid i config
