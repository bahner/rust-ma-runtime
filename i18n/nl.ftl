# ma-runtime – Nederlands
lang-name = Nederlands

own-did-published = Eigen DID-document gepubliceerd op IPNS
own-did-publish-failed = Publicatie van eigen DID-document mislukt
own-did-publish-timeout = Publicatie van eigen DID-document verlopen na 2 minuten
started = ma runtime gestart
shutdown-requested = Afsluiting verzocht
closing-endpoint = iroh-eindpunt wordt gesloten...
shutdown-complete = Afsluiting voltooid
status-listening = Statusserver luistert
ipfs-message-rejected = IPFS-bericht geweigerd
ctrlc-handler-failed = Ctrl-C-handler mislukt
node-connected = Knooppunt verbonden met protocol
received-encrypted-ma-msg = Versleuteld ma-bericht ontvangen op /ma/ipfs/0.0.1
ping-received = :ping ontvangen, stuur :pong
did-publish-request-received = Verzoek tot publicatie van DID-document ontvangen
document-published = Document gepubliceerd
did-publish-cid-reply-sent = CID-antwoord verzonden voor DID-publicatie
did-publish-resolve-failed = Kon afzender niet oplossen voor levering van ipfs-publish-antwoord
ipfs-store-request-received = IPFS-opslagverzoek ontvangen
ipfs-stored = Inhoud opgeslagen op IPFS
ipfs-store-cid-reply-sent = CID-antwoord verzonden
ipfs-store-resolve-failed = Kon afzender niet oplossen voor levering van ipfs-store-antwoord

# Entiteitsverwerking
bootstrap-complete = Bootstrap voltooid
entity-loaded = Entiteitsplugin geladen
entity-load-failed = Laden van entiteitsplugin mislukt
root-list-entities = #root: entiteiten weergeven
entity-created = Entiteit aangemaakt
entity-reloaded = Entiteitsplugin opnieuw geladen
entity-deleted = Entiteit verwijderd
entity-states-saving = Entiteitstoestanden worden opgeslagen op IPFS
entity-state-saving = Entiteitstoestand wordt opgeslagen
entity-state-saved = Entiteitstoestand opgeslagen
entity-state-empty = Plugin gaf lege toestand terug, opslaan overgeslagen
entity-states-saved = Entiteitstoestanden opgeslagen

# Eerste start / auto-init

# Eigendom
runtime-claimed = Runtime geregistreerd.

# Beschermde rootelementen
refuse-delete-root = Weiger beslist een vereist rootelement te verwijderen
runtime-claim-persisted = Eigenaar geschreven naar configuratie.


# Namespace creation (:create)
crud-message-received = CRUD-bericht ontvangen
crud-acl-updated = Root-transport-ACL bijgewerkt

# CRUD validation errors
cidv1-required = de waarde moet een kale CIDv1 zijn (begint met 'b'; CIDv0 'Qm…' niet geaccepteerd)
config-key-protected = config-sleutel '%key%' is beveiligd
config-key-no-delete = daemon-config-sleutel '%key%' kan niet worden verwijderd
config-key-not-manifest = config-sleutel '%key%' is geen bekende manifest config-sleutel
wrong-crud-protocol = verkeerd CRUD-protocol: %type%
entity-name-invalid = entity-naam moet afdrukbare UTF-8 zijn
reserved-entity-name = entity-naam '%name%' is gereserveerd
genesis-kind-owner-only = Alleen een runtime-eigenaar mag een entity van het type genesis aanmaken
routing-prefix-invalid = Ongeldig routing-prefix; gebruik een niet-lege tekenreeks zonder '#', '/' of spaties

# IPv6 config
ipv6-enabled = IPv6 ingeschakeld — bindt zowel IPv4 als IPv6
ipv6-disabled = IPv6 uitgeschakeld — bindt alleen IPv4 (herstart vereist om opnieuw in te schakelen)
ipv6-enable-restart-required = Opgeslagen. Herstart vereist om deze wijziging door te voeren.
ipv6-enable-unchanged = ipv6_enable is al ingesteld op die waarde — geen wijziging.

boot-default-root-config-populate-failed = Kan standaardconfiguratieroot niet vullen
boot-default-root-config-populated = Standaardconfiguratieroot gevuld
boot-entity-load-processed = Entiteitsplug-ins geladen
boot-group-load-failed = Kan groep niet laden bij opstarten
boot-group-loaded-into-cache = Groep geladen in cache
boot-kinds-overlay-applied = Kinds-overlay toegepast
boot-kinds-overlay-no-change = Kinds-overlay heeft geen wijzigingen aangebracht in het manifest
boot-load-manifest-for-acl-cache-failed = Kan manifest niet laden voor ACL-cachevulling
boot-minimal-manifest-bootstrapped = Minimaal manifest geïnitialiseerd
boot-minimal-manifest-not-found = Geen runtime-root-CID gevonden in IPNS; minimaal manifest initialiseren
boot-no-root-entity = Geen rootentiteit geregistreerd voor standaardconfiguratieroot
boot-reconciled-owners-manifest-failed = Kan eigenaren niet reconciliëren in manifest bij opstarten
boot-reconciled-owners-persist-failed = Kan gereconcilieerde eigenaren niet opslaan in config.yaml
boot-reconciled-owners-published = Eigenaren gereconcilieerd van config.yaml/--owner in manifest bij opstarten
boot-root-acl-load-cache-failed = Kan root-ACL niet laden bij opstarten
boot-root-acl-load-failed = Kan root-ACL niet laden uit manifest
boot-root-acl-loaded-from-manifest = Root-transport-ACL geladen uit manifest
boot-root-acl-loaded-into-cache = Root-ACL geladen in cache
bootstrap-acl-published = ACL-knooppunt gepubliceerd
bootstrap-endpoint-close-stuck = Endpoint wordt nog steeds vastgehouden door actieve taken na 10 s; geforceerde afsluiting
bootstrap-endpoint-close-timeout = Afsluiting van endpoint verlopen na 5 s; geforceerde beëindiging
bootstrap-entity-lifecycle-update-failed = Kan bijgewerkte entiteitslevenscyclus niet naar IPFS schrijven
bootstrap-entity-lifecycle-updated = Entiteitslevenscyclus bijgewerkt in IPFS
bootstrap-entity-node-shutdown-updated = Entiteitsknooppunt bijgewerkt bij afsluiting
bootstrap-entity-published = Entiteitsknooppunt gepubliceerd
bootstrap-entity-registering-prepublished = Vooraf gepubliceerde entiteit registreren
bootstrap-entity-registry-fetch-failed = Kan entiteitsknooppunt niet ophalen
bootstrap-entity-registry-kind-extends-failed = Kan kinds-uitbreidingsketen niet oplossen
bootstrap-entity-registry-kind-fetch-failed = Kan kinds-knooppunt niet ophalen
bootstrap-entity-registry-kind-missing = Kind niet gevonden in manifest; entiteit overgeslagen
bootstrap-entity-registry-not-in-manifest = Entiteit in register maar niet in manifest, overgeslagen
bootstrap-entity-state-save-failed = Kan entiteitstoestanden niet opslaan
bootstrap-entity-state-shutdown-aborted = Afsluiting afgebroken; runtime blijft actief zodat de toestand bij de volgende afsluitingspoging kan worden opgeslagen
bootstrap-entity-state-update-fetch-failed = Kan entiteitsknooppunt niet ophalen voor toestandsupdate
bootstrap-envelope-delivery-failed = Plug-in-envelopleveransfout; envelop verworpen
bootstrap-envelope-open-failed = Plug-in-envelop: openen van uitvak mislukt; envelop verworpen
bootstrap-group-published = Groepsknooppunt gepubliceerd
bootstrap-kind-published = Kinds-knooppunt gepubliceerd
bootstrap-kind-registry-extends-failed = Kan kinds-uitbreidingsketen niet oplossen voor register
bootstrap-kind-registry-fetch-log-failed = Kan kinds-knooppunt niet ophalen voor register
bootstrap-kind-registry-hydrated = Kinds-register gehydrateerd uit manifest
bootstrap-kinds-overlay-pin-update-failed = Pin/update mislukt na kinds-overlay
bootstrap-kinds-overlay-published = Runtime-manifest gepubliceerd na kinds-overlay
bootstrap-kinds-tree-published = Runtime kinds-boom gepubliceerd
bootstrap-lifecycle-manifest-pin-update-failed = Pin/update mislukt na levenscycluspersistentie
bootstrap-lifecycle-manifest-publish-failed = Kan manifest niet publiceren na levenscyclusovergangen
bootstrap-lifecycle-manifest-published = Bijgewerkt manifest gepubliceerd na levenscyclusovergangen
bootstrap-manifest-fetch-failed = Kan runtime-manifest niet ophalen
bootstrap-minimal-manifest-failed = Kan minimaal manifest niet initialiseren
bootstrap-remote-root-pin-confirmed = Externe root-pin bevestigd
bootstrap-remote-root-pin-misconfigured = Externe root-pinning is onjuist geconfigureerd
bootstrap-root-acl-published = Root-transport-ACL gepubliceerd
bootstrap-root-cid-shutdown-persist-failed = Kan root_cid niet persisteren tijdens afsluiting
bootstrap-root-cid-shutdown-publish-failed = runtime_ipns-publicatie tijdens afsluiting mislukt
bootstrap-root-cid-shutdown-publish-succeeded = runtime_ipns-publicatie tijdens afsluiting geslaagd
bootstrap-root-cid-shutdown-publish-timeout = runtime_ipns-publicatie tijdens afsluiting verlopen
bootstrap-root-pin-replacement-failed = Doorgaan na fout bij vervanging van externe root-pin
bootstrap-root-pin-update-failed = Pin/update mislukt na bootstrap
bootstrap-runtime-manifest-published = Runtime root-manifest gepubliceerd
crud-message-rejected = CRUD-bericht geweigerd
entity-reload-current-node-load-failed = Kan huidig entiteitsknooppunt niet laden voor herladen; huidig plug-in behouden
entity-reload-failed = Entiteit kon niet herladen worden; uitgeschakeld tot volgende herladen
entity-reload-kind-extends-failed = Kan kinds-uitbreidingsketen niet oplossen bij entiteitsherladen
entity-reload-kind-fetch-failed = Kan kinds-knooppunt niet ophalen bij entiteitsherladen
entity-reload-kind-lookup-failed = Kan manifest niet laden voor kinds-zoekopdracht bij entiteitsherladen
entity-reload-kind-missing = Kind niet gevonden in manifest; kan entiteit niet herladen
entity-reload-manifest-state-update-failed = Kan manifest niet bijwerken met huidige toestand voor herladen; huidig plug-in behouden
entity-reload-skipped = Entiteitsherladen overgeslagen omdat herlaadpoort gesloten is
entity-reload-started = Entiteitsherladen gestart
entity-reload-state-persist-failed = Kan huidige toestand niet persisteren voor herladen; huidig plug-in behouden
entity-reload-state-produced-failed = Kan toestand geproduceerd tijdens herladen niet persisteren
entity-reloaded-manifest-update-failed = Kan hergeladen entiteit niet bijwerken in manifest
entity-reloaded-manifest-updated = Hergeladen entiteit bijgewerkt in manifest
inbox-message-rejected = Postvak in-bericht geweigerd
ma-create-entity-already-exists = ma_create_entity: entiteit bestaat al; huidige entiteit behouden
ma-create-entity-invalid-behaviour = ma_create_entity: ongeldige behaviour-referentie; overgeslagen
ma-create-entity-kind-missing = ma_create_entity: kind niet in register; overgeslagen
manifest-pin-update-failed = Manifest pin_update mislukt
plugin-envelope-build-failed = Plug-in-envelop: kan bericht niet bouwen; overgeslagen
plugin-envelope-create-requests-ignored = Plug-in-envelop: aanmaakverzoeken genegeerd zonder neveneffectcontext
plugin-envelope-local-dispatch-failed = Plug-in-envelop: lokale dispatch mislukt
plugin-envelope-local-dispatch-finish = Plug-in-envelop: lokale dispatch voltooid
plugin-envelope-local-dispatch-start = Plug-in-envelop: lokale dispatch gestart
plugin-envelope-local-gate-closed = Plug-in-envelop: lokale dispatch-poort gesloten
plugin-envelope-local-recipient-unknown = Plug-in-envelop: onbekende lokale ontvanger; overgeslagen
plugin-envelope-local-timeout = Plug-in-envelop: lokale dispatch verlopen
plugin-envelope-recipient-invalid = Plug-in-envelop: ongeldige ontvanger-DID; overgeslagen
plugin-envelope-remote-limit = Plug-in-envelop: externe bezorglimiet bereikt; envelop verworpen
plugin-outbox-congested = Plug-in-uitvak overbelast; enveloppen kunnen worden verworpen als kanaal vol raakt
plugin-outbox-drain-limit = Plug-in-uitvak leegloopbudget uitgeput; resterende enveloppen uitgesteld
schedule-dispatch-firing = Geplande dispatch wordt uitgevoerd
schedule-entity-not-found = Geplande dispatch: entiteit niet gevonden
schedule-random-chain-stopped = Willekeurige planning-keten gestopt: vervangen door nieuwere definitie
schedule-random-create-failed = Kan volgende willekeurige taak niet aanmaken
schedule-random-reschedule-failed = Kan willekeurige taak niet opnieuw plannen
schedule-stale-dispatch-skipped = Geplande dispatch overgeslagen: verouderde planning
scheduled-dispatch-error = Fout bij geplande dispatch
scheduled-dispatch-manifest-writer-unavailable = Geplande dispatch: manifestschrijver is niet gereed; entiteitstoestand in behandeling

runtime-root-published = runtime-root gepubliceerd naar IPNS
runtime-root-publish-failed = runtime-root-publicatie naar IPNS mislukt
runtime-root-publish-timeout = runtime-root-publicatie naar IPNS verlopen
root-cid-persist-failed = Kan root_cid niet opslaan in config
