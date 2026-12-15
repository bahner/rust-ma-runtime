# ma-runtime – Íslenska
lang-name = Íslenska

own-did-published = Eigið DID-skjal birt á IPNS
own-did-publish-failed = Tókst ekki að birta eigið DID-skjal
own-did-publish-timeout = Birting eigins DID-skjals rann út eftir 2 mínútur
started = ma runtime ræst
shutdown-requested = Lokun beðin
closing-endpoint = Loka iroh-endapunkti...
shutdown-complete = Lokun lokið
status-listening = Stöðuþjónn hlustandi
ipfs-message-rejected = IPFS-skilaboð hafnað
ctrlc-handler-failed = Ctrl-C-meðhöndlun mistókst
node-connected = Hnútur tengdur við samskiptareglu
received-encrypted-ma-msg = Dulkóðuð ma-skilaboð móttekin á /ma/ipfs/0.0.1
ping-received = :ping móttekin, sendi :pong
did-publish-request-received = Beiðni um birtingu DID-skjals móttekin
document-published = Skjal birt
did-publish-cid-reply-sent = CID-svar sent fyrir DID-birtingu
did-publish-resolve-failed = Tókst ekki að leysa upp sendanda til að afhenda ipfs-publish-svar
ipfs-store-request-received = IPFS-geymslu beiðni móttekin
ipfs-stored = Efni geymt á IPFS
ipfs-store-cid-reply-sent = CID-svar sent
ipfs-store-resolve-failed = Tókst ekki að leysa upp sendanda til að afhenda ipfs-store-svar

# Sending eininga
bootstrap-complete = Bootstrap lokið
entity-loaded = Einingaviðbót hlaðin
entity-load-failed = Hlöðun einingaviðbótar mistókst
root-list-entities = #root: listi yfir einingar
entity-created = Eining búin til
entity-reloaded = Einingaviðbót endurhlaðin
entity-deleted = Eining eyðilögð
entity-states-saving = Vista stöður eininga í IPFS
entity-state-saving = Vista stöðu einingar
entity-state-saved = Staða einingar vistuð
entity-state-empty = Viðbót skilaði tómri stöðu, vistun sleppt
entity-states-saved = Stöður eininga vistaðar

# Fyrsta keyrsla / sjálfvirk uppsetning

# Eignarréttur
runtime-claimed = Runtime skráð.

# Vernduð rótareiningar
refuse-delete-root = Neitaði eindregið að eyða nauðsynlegri rótareiningu
runtime-claim-persisted = Eigandi skrifaður í stillingar.


# Namespace creation (:create)
crud-message-received = CRUD skilaboð móttekin
crud-acl-updated = Rót-flutnings-ACL uppfærð

# CRUD validation errors
cidv1-required = gildið verður að vera hreint CIDv1 (byrjar á 'b'; CIDv0 'Qm…' er ekki samþykkt)
config-key-protected = stillingarlykillinn '%key%' er varinn
config-key-no-delete = ekki er hægt að eyða stillingarlykli '%key%' þjónustunnar
config-key-not-manifest = stillingarlykillinn '%key%' er ekki þekktur manifest-stillingarlykill
wrong-crud-protocol = rangur CRUD-samskiptaregla: %type%
entity-name-invalid = entity-nafnið verður að vera prentanlegt UTF-8
reserved-entity-name = entity-nafnið '%name%' er frátekið
genesis-kind-owner-only = Aðeins eigandi runtime má búa til entity af tegundinni genesis
routing-prefix-invalid = Ógildt leiðarpóstfesta; notaðu ótóman streng án '#', '/' eða bila

# IPv6 config
ipv6-enabled = IPv6 virkjað — bindar bæði IPv4 og IPv6
ipv6-disabled = IPv6 er óvirkt — bindur aðeins IPv4 (restart er nauðsynlegt til að virkja aftur)
ipv6-enable-restart-required = Vistað. Restart er nauðsynlegt til að þessi breyting taki gildi.
ipv6-enable-unchanged = ipv6_enable er þegar stillt á þetta gildi — engar breytingar.

boot-default-root-config-populate-failed = Mistókst að fylla út sjálfgefnar grunnstillingar rótarinnar
boot-default-root-config-populated = Sjálfgefnar grunnstillingar rótarinnar fylltar út
boot-entity-load-processed = Viðbætur eininga hlaðnar
boot-group-load-failed = Mistókst að hlaða hóp við ræsingu
boot-group-loaded-into-cache = Hópur hlaðinn í skyndiminni
boot-kinds-overlay-applied = Kinds-yfirlag beitt
boot-kinds-overlay-no-change = Kinds-yfirlag breytti ekki manifest
boot-load-manifest-for-acl-cache-failed = Mistókst að hlaða manifest til að fylla ACL-skyndiminni
boot-minimal-manifest-bootstrapped = Lágmarks-manifest frumstillt
boot-minimal-manifest-not-found = Rót-CID keyrslumhverfis fannst ekki í IPNS; frumstillir lágmarks-manifest
boot-no-root-entity = Engin rótareining skráð fyrir sjálfgefnar grunnstillingar rótarinnar
boot-reconciled-owners-manifest-failed = Mistókst að samræma eigendur í manifest við ræsingu
boot-reconciled-owners-persist-failed = Mistókst að geyma samræmda eigendur í config.yaml
boot-reconciled-owners-published = Eigendur samræmdir úr config.yaml/--owner í manifest við ræsingu
boot-root-acl-load-cache-failed = Mistókst að hlaða rót-ACL við ræsingu
boot-root-acl-load-failed = Mistókst að hlaða rót-ACL úr manifest
boot-root-acl-loaded-from-manifest = Rót-flutninga-ACL hlaðinn úr manifest
boot-root-acl-loaded-into-cache = Rót-ACL hlaðinn í skyndiminni
bootstrap-acl-published = ACL-hnútur birtur
bootstrap-endpoint-close-stuck = Endapunktur er enn í gangi vegna yfirstandandi verkefna eftir 10 s; þvinguð lokun
bootstrap-endpoint-close-timeout = Lokun endapunkts rann út eftir 5 s; þvinguð hætta
bootstrap-entity-lifecycle-update-failed = Mistókst að skrifa uppfærðan líftíma einingar í IPFS
bootstrap-entity-lifecycle-updated = Líftími einingar uppfærður í IPFS
bootstrap-entity-node-shutdown-updated = Hnútur einingar uppfærður við niðurlagningu
bootstrap-entity-published = Hnútur einingar birtur
bootstrap-entity-registering-prepublished = Skráning á fyrirfram birtri einingu
bootstrap-entity-registry-fetch-failed = Mistókst að sækja hnút einingar
bootstrap-entity-registry-kind-extends-failed = Mistókst að leysa kinds-viðbótarkeðju
bootstrap-entity-registry-kind-fetch-failed = Mistókst að sækja kinds-hnút
bootstrap-entity-registry-kind-missing = Kind fannst ekki í manifest; eining sleppt
bootstrap-entity-registry-not-in-manifest = Eining í skrá en ekki í manifest; sleppt
bootstrap-entity-state-save-failed = Mistókst að geyma stöður eininga
bootstrap-entity-state-shutdown-aborted = Niðurlagningu hætt við; keyrslumhverfið er áfram virkt til að geyma stöðu við næstu niðurlagningu
bootstrap-entity-state-update-fetch-failed = Mistókst að sækja hnút einingar til að uppfæra stöðu
bootstrap-envelope-delivery-failed = Mistókst að afhenda umslag viðbótar; umslag fargað
bootstrap-envelope-open-failed = Umslag viðbótar: mistókst að opna pósthólf; umslag fargað
bootstrap-group-published = Hnútur hóps birtur
bootstrap-kind-published = Kinds-hnútur birtur
bootstrap-kind-registry-extends-failed = Mistókst að leysa kinds-viðbótarkeðju fyrir skrá
bootstrap-kind-registry-fetch-log-failed = Mistókst að sækja kinds-hnút fyrir skrá
bootstrap-kind-registry-hydrated = Kinds-skrá fyllt úr manifest
bootstrap-kinds-overlay-pin-update-failed = Límdu/uppfærðu mistókst eftir kinds-yfirlag
bootstrap-kinds-overlay-published = Manifest keyrslumhverfis birt eftir kinds-yfirlag
bootstrap-kinds-tree-published = Kinds-tré keyrslumhverfis birt
bootstrap-lifecycle-manifest-pin-update-failed = Límdu/uppfærðu mistókst eftir varðveislu líftíma
bootstrap-lifecycle-manifest-publish-failed = Mistókst að birta manifest eftir líftímabreytingar
bootstrap-lifecycle-manifest-published = Uppfært manifest birt eftir líftímabreytingar
bootstrap-manifest-fetch-failed = Mistókst að sækja manifest keyrslumhverfis
bootstrap-minimal-manifest-failed = Mistókst að frumstilla lágmarks-manifest
bootstrap-remote-root-pin-confirmed = Staðfest fjarstýrt rót-límdu
bootstrap-remote-root-pin-misconfigured = Fjarstýrt rót-límdu er rangt stillt
bootstrap-root-acl-published = Rót-flutninga-ACL birt
bootstrap-root-cid-shutdown-persist-failed = Mistókst að geyma root_cid við niðurlagningu
bootstrap-root-cid-shutdown-publish-failed = Mistókst að birta runtime_ipns við niðurlagningu
bootstrap-root-cid-shutdown-publish-succeeded = Birting runtime_ipns við niðurlagningu tókst
bootstrap-root-cid-shutdown-publish-timeout = Birting runtime_ipns við niðurlagningu rann út
bootstrap-root-pin-replacement-failed = Heldur áfram eftir villa við skipti á fjarstýrðu rót-límdu
bootstrap-root-pin-update-failed = Límdu/uppfærðu mistókst eftir ræsingu
bootstrap-runtime-manifest-published = Rót-manifest keyrslumhverfis birt
crud-message-rejected = CRUD-skilaboð hafnað
entity-reload-current-node-load-failed = Mistókst að sækja núverandi hnút einingar fyrir endurhlöðun; núverandi viðbót varðveitt
entity-reload-failed = Endurhlöðun einingar mistókst; óvirk þar til næsta endurhlöðun
entity-reload-kind-extends-failed = Mistókst að leysa kinds-viðbótarkeðju við endurhlöðun einingar
entity-reload-kind-fetch-failed = Mistókst að sækja kinds-hnút við endurhlöðun einingar
entity-reload-kind-lookup-failed = Mistókst að sækja manifest fyrir kinds-leit við endurhlöðun einingar
entity-reload-kind-missing = Kind fannst ekki í manifest; eining getur ekki verið endurhlaðin
entity-reload-manifest-state-update-failed = Mistókst að uppfæra manifest með núverandi stöðu fyrir endurhlöðun; núverandi viðbót varðveitt
entity-reload-skipped = Endurhlöðun einingar sleppt þar sem endurhlöðunargátt er lokuð
entity-reload-started = Endurhlöðun einingar hafin
entity-reload-state-persist-failed = Mistókst að varðveita núverandi stöðu fyrir endurhlöðun; núverandi viðbót varðveitt
entity-reload-state-produced-failed = Mistókst að varðveita stöðu sem myndaðist við endurhlöðun
entity-reloaded-manifest-update-failed = Mistókst að uppfæra endurhlaðna einingu í manifest
entity-reloaded-manifest-updated = Endurhlaðin eining uppfærð í manifest
inbox-message-rejected = Skilaboð pósthólfs hafnað
ma-create-entity-already-exists = ma_create_entity: eining er þegar til; núverandi eining varðveitt
ma-create-entity-invalid-behaviour = ma_create_entity: ógildur hegðunartilvísun; sleppt
ma-create-entity-kind-missing = ma_create_entity: kinds vantar í skrá; sleppt
manifest-pin-update-failed = Manifest pin_update mistókst
plugin-envelope-build-failed = Umslag viðbótar: mistókst að smíða skilaboð; sleppt
plugin-envelope-create-requests-ignored = Umslag viðbótar: sköpunarbeiðnir hunsaðar án hliðarverkunar
plugin-envelope-local-dispatch-failed = Umslag viðbótar: staðbundin sending mistókst
plugin-envelope-local-dispatch-finish = Umslag viðbótar: staðbundin sending lokið
plugin-envelope-local-dispatch-start = Umslag viðbótar: staðbundin sending hafin
plugin-envelope-local-gate-closed = Umslag viðbótar: staðbundin sendingarhlið er lokuð
plugin-envelope-local-recipient-unknown = Umslag viðbótar: óþekktur staðbundinn móttakandi; sleppt
plugin-envelope-local-timeout = Umslag viðbótar: staðbundin sending rann út
plugin-envelope-recipient-invalid = Umslag viðbótar: ógildur DID móttakanda; sleppt
plugin-envelope-remote-limit = Umslag viðbótar: fjarlægar afhendingarhámark náð; umslag fargað
plugin-outbox-congested = Pósthólf viðbótar er ofhlaðið; umslög gætu verið fargað ef rásina fyllir upp
plugin-outbox-drain-limit = Tæmingarbúðskapur pósthólfs viðbótar uppurinn; eftirstandandi umslög frestað
schedule-dispatch-firing = Áætluð sending í gangi
schedule-entity-not-found = Áætluð sending: eining fannst ekki
schedule-random-chain-stopped = Handahófskennd áætluð keðja stöðvuð: skipt út fyrir nýrri skilgreiningu
schedule-random-create-failed = Mistókst að búa til næsta handahófskennda verkefni
schedule-random-reschedule-failed = Mistókst að enduráætla handahófskennt verkefni
schedule-stale-dispatch-skipped = Áætluð sending sleppt: úrelt áætlun
scheduled-dispatch-error = Villa við áætlaða sendingu
scheduled-dispatch-manifest-writer-unavailable = Áætluð sending: manifest-ritari er ekki tilbúinn; staða einingar bíður

runtime-root-published = Runtime-rót birt í IPNS
runtime-root-publish-failed = Mistókst að birta runtime-rót í IPNS
runtime-root-publish-timeout = Birting runtime-rótar í IPNS rann út
root-cid-persist-failed = Mistókst að geyma root_cid í config
