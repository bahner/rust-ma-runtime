# ma-runtime – Suomi
lang-name = Suomi

own-did-published = Oma DID-asiakirja julkaistu IPNS:ään
own-did-publish-failed = Oman DID-asiakirjan julkaisu epäonnistui
own-did-publish-timeout = Oman DID-asiakirjan julkaisu aikakatkaistiin 2 min jälkeen
started = ma runtime käynnistetty
shutdown-requested = Sammutus pyydetty
closing-endpoint = Suljetaan iroh-päätepistettä...
shutdown-complete = Sammutus valmis
status-listening = Tilapalvelin kuuntelee
ipfs-message-rejected = IPFS-viesti hylätty
ctrlc-handler-failed = Ctrl-C-käsittelijä epäonnistui
node-connected = Solmu yhdistetty protokollaan
received-encrypted-ma-msg = Salattu ma-viesti vastaanotettu osoitteessa /ma/ipfs/0.0.1
ping-received = :ping vastaanotettu, lähetetään :pong
did-publish-request-received = DID-asiakirjan julkaisupyyntö vastaanotettu
document-published = Asiakirja julkaistu
did-publish-cid-reply-sent = CID-vastaus lähetetty DID-julkaisua varten
did-publish-resolve-failed = Lähettäjän selvittäminen epäonnistui ipfs-publish-vastauksen toimittamiseksi
ipfs-store-request-received = IPFS-tallennuspyyntö vastaanotettu
ipfs-stored = Sisältö tallennettu IPFS:ään
ipfs-store-cid-reply-sent = CID-vastaus lähetetty
ipfs-store-resolve-failed = Lähettäjän selvittäminen epäonnistui ipfs-store-vastauksen toimittamiseksi

# Entiteettien välitys
bootstrap-complete = Bootstrap valmis
entity-loaded = Entiteetin laajennus ladattu
entity-load-failed = Entiteetin laajennuksen lataus epäonnistui
root-list-entities = #root: entiteettien luettelo
entity-created = Entiteetti luotu
entity-reloaded = Entiteetin laajennus ladattu uudelleen
entity-deleted = Entiteetti poistettu
entity-states-saving = Tallennetaan entiteettien tiloja IPFS:ään
entity-state-saving = Tallennetaan entiteetin tilaa
entity-state-saved = Entiteetin tila tallennettu
entity-state-empty = Laajennus palautti tyhjän tilan, tallennus ohitettu
entity-states-saved = Entiteettien tilat tallennettu

# Ensimmäinen käynnistys / auto-init

# Omistajuus
runtime-claimed = Runtime rekisteröity.

# Suojatut juurielementit
refuse-delete-root = Kieltäydyn ehdottomasti poistamasta vaadittua juurielementtiä
runtime-claim-persisted = Omistaja kirjoitettu konfiguraatioon.


# Namespace creation (:create)
crud-message-received = CRUD-viesti vastaanotettu
crud-acl-updated = Juuri-kuljetuksen ACL päivitetty

# CRUD validation errors
cidv1-required = arvo täytyy olla puhdas CIDv1 (alkaa 'b':llä; CIDv0 'Qm…' ei hyväksytä)
config-key-protected = config-avain '%key%' on suojattu
config-key-no-delete = daemon-config-avainta '%key%' ei voi poistaa
config-key-not-manifest = config-avain '%key%' ei ole tunnettu manifest config -avain
wrong-crud-protocol = väärä CRUD-protokolla: %type%
entity-name-invalid = entity-nimen täytyy olla tulostettavaa UTF-8
reserved-entity-name = entity-nimi '%name%' on varattu
genesis-kind-owner-only = Vain runtime-omistaja voi luoda genesis-tyyppisen entityn
routing-prefix-invalid = Virheellinen reititysesisäliite; käytä ei-tyhjää merkkijonoa ilman '#', '/' tai välilyöntejä

# IPv6 config
ipv6-enabled = IPv6 käytössä — sitoo sekä IPv4:n että IPv6:n
ipv6-disabled = IPv6 on poistettu käytöstä — sidotaan vain IPv4 (uudelleenkäynnistys vaaditaan uudelleenaktivointiin)
ipv6-enable-restart-required = Tallennettu. Muutoksen voimaantulo vaatii uudelleenkäynnistyksen.
ipv6-enable-unchanged = ipv6_enable on jo asetettu siihen arvoon — ei muutosta.

boot-default-root-config-populate-failed = Oletusjuurikonfiguraation täyttäminen epäonnistui
boot-default-root-config-populated = Oletusjuurikonfiguraatio täytetty
boot-entity-load-processed = Entiteettilisäosat ladattu
boot-group-load-failed = Ryhmän lataaminen käynnistyksen aikana epäonnistui
boot-group-loaded-into-cache = Ryhmä ladattu välimuistiin
boot-kinds-overlay-applied = Kinds-päällekkäisyys sovellettu
boot-kinds-overlay-no-change = Kinds-päällekkäisyys ei muuttanut manifestia
boot-load-manifest-for-acl-cache-failed = Manifestin lataaminen ACL-välimuistin täyttämiseksi epäonnistui
boot-minimal-manifest-bootstrapped = Minimimanifesti alustettu
boot-minimal-manifest-not-found = Suoritusympäristön juurta CID:tä ei löydy IPNS:stä; alustetaan minimimanifesti
boot-no-root-entity = Oletusarvoiseen juurikonfiguraatioon ei ole rekisteröityä juurientiteettiä
boot-reconciled-owners-manifest-failed = Omistajien yhteensovittaminen manifestissa käynnistyksen aikana epäonnistui
boot-reconciled-owners-persist-failed = Yhteensovitettujen omistajien tallentaminen config.yaml-tiedostoon epäonnistui
boot-reconciled-owners-published = Omistajat yhteensovitettu config.yaml/--owner-lähteistä manifestiin käynnistyksen aikana
boot-root-acl-load-cache-failed = Juuriasetuksen ACL:n lataaminen käynnistyksen aikana epäonnistui
boot-root-acl-load-failed = Juuri-ACL:n lataaminen manifestista epäonnistui
boot-root-acl-loaded-from-manifest = Juurisiirron ACL ladattu manifestista
boot-root-acl-loaded-into-cache = Juuri-ACL ladattu välimuistiin
bootstrap-acl-published = ACL-solmu julkaistu
bootstrap-endpoint-close-stuck = Päätepiste on edelleen kesken 10 s jälkeen; pakotettu sulkeminen
bootstrap-endpoint-close-timeout = Päätepisteen sulkeminen aikakatkaistiin 5 s jälkeen; pakotettu lopetus
bootstrap-entity-lifecycle-update-failed = Entiteetin päivitetyn elinkaaritiedon kirjoittaminen IPFS:ään epäonnistui
bootstrap-entity-lifecycle-updated = Entiteetin elinkaari päivitetty IPFS:ään
bootstrap-entity-node-shutdown-updated = Entiteettisolmu päivitetty sammutuksen yhteydessä
bootstrap-entity-published = Entiteettisolmu julkaistu
bootstrap-entity-registering-prepublished = Rekisteröidään ennakkoon julkaistua entiteettiä
bootstrap-entity-registry-fetch-failed = Entiteettisolmun haku epäonnistui
bootstrap-entity-registry-kind-extends-failed = Kind-laajennusketjun ratkaiseminen epäonnistui
bootstrap-entity-registry-kind-fetch-failed = Kind-solmun haku epäonnistui
bootstrap-entity-registry-kind-missing = Kindiä ei löydy manifestista; entiteetti ohitettu
bootstrap-entity-registry-not-in-manifest = Entiteetti rekisterissä mutta ei manifestissa; ohitettu
bootstrap-entity-state-save-failed = Entiteettitilojen tallentaminen epäonnistui
bootstrap-entity-state-shutdown-aborted = Sammutus peruutettu; suoritusympäristö pysyy aktiivisena tilan tallentamiseksi seuraavalla sammutuksella
bootstrap-entity-state-update-fetch-failed = Entiteettisolmun haku tilan päivitystä varten epäonnistui
bootstrap-envelope-delivery-failed = Lisäosan kirjeen toimitus epäonnistui; kirje hylätty
bootstrap-envelope-open-failed = Lisäosan kirje: lähtevän postilaatikon avaaminen epäonnistui; kirje hylätty
bootstrap-group-published = Ryhmäsolmu julkaistu
bootstrap-kind-published = Kind-solmu julkaistu
bootstrap-kind-registry-extends-failed = Kind-laajennusketjun ratkaiseminen rekisteriä varten epäonnistui
bootstrap-kind-registry-fetch-log-failed = Kind-solmun haku rekisteriä varten epäonnistui
bootstrap-kind-registry-hydrated = Kinds-rekisteri täytetty manifestista
bootstrap-kinds-overlay-pin-update-failed = Kiinnitys/päivitys epäonnistui kinds-päällekkäisyyden jälkeen
bootstrap-kinds-overlay-published = Suoritusympäristön manifesti julkaistu kinds-päällekkäisyyden jälkeen
bootstrap-kinds-tree-published = Suoritusympäristön kinds-puu julkaistu
bootstrap-lifecycle-manifest-pin-update-failed = Kiinnitys/päivitys epäonnistui elinkaaren tallennuksen jälkeen
bootstrap-lifecycle-manifest-publish-failed = Manifestin julkaisu elinkaarisiirtymien jälkeen epäonnistui
bootstrap-lifecycle-manifest-published = Päivitetty manifesti julkaistu elinkaarisiirtymien jälkeen
bootstrap-manifest-fetch-failed = Suoritusympäristön manifestin haku epäonnistui
bootstrap-minimal-manifest-failed = Minimimanifestin alustaminen epäonnistui
bootstrap-remote-root-pin-confirmed = Etäjuurikiinnitys vahvistettu
bootstrap-remote-root-pin-misconfigured = Etäjuurikiinnitys on väärin määritetty
bootstrap-root-acl-published = Juurisiirron ACL julkaistu
bootstrap-root-cid-shutdown-persist-failed = root_cid:n tallentaminen sammutuksen yhteydessä epäonnistui
bootstrap-root-cid-shutdown-publish-failed = runtime_ipns:n julkaisu sammutuksen yhteydessä epäonnistui
bootstrap-root-cid-shutdown-publish-succeeded = runtime_ipns:n julkaisu sammutuksen yhteydessä onnistui
bootstrap-root-cid-shutdown-publish-timeout = runtime_ipns:n julkaisu sammutuksen yhteydessä aikakatkaistiin
bootstrap-root-pin-replacement-failed = Jatketaan etäjuurikiinnityksen korvaamisvirheen jälkeen
bootstrap-root-pin-update-failed = Kiinnitys/päivitys epäonnistui käynnistyksen jälkeen
bootstrap-runtime-manifest-published = Suoritusympäristön juuri-manifesti julkaistu
crud-message-rejected = CRUD-viesti hylätty
entity-reload-current-node-load-failed = Nykyisen entiteettisolmun haku ennen uudelleenlatausta epäonnistui; nykyinen lisäosa säilytetty
entity-reload-failed = Entiteetin uudelleenlataus epäonnistui; poistettu käytöstä seuraavaan uudelleenlataukseen asti
entity-reload-kind-extends-failed = Kind-laajennusketjun ratkaiseminen entiteetin uudelleenlatauksen yhteydessä epäonnistui
entity-reload-kind-fetch-failed = Kind-solmun haku entiteetin uudelleenlatauksen yhteydessä epäonnistui
entity-reload-kind-lookup-failed = Manifestin haku kind-hakua varten entiteetin uudelleenlatauksen yhteydessä epäonnistui
entity-reload-kind-missing = Kindiä ei löydy manifestista; entiteettiä ei voi ladata uudelleen
entity-reload-manifest-state-update-failed = Manifestin päivittäminen nykyisellä tilalla ennen uudelleenlatausta epäonnistui; nykyinen lisäosa säilytetty
entity-reload-skipped = Entiteetin uudelleenlataus ohitettu, koska uudelleenlatausportti on suljettu
entity-reload-started = Entiteetin uudelleenlataus aloitettu
entity-reload-state-persist-failed = Nykyisen tilan tallentaminen ennen uudelleenlatausta epäonnistui; nykyinen lisäosa säilytetty
entity-reload-state-produced-failed = Uudelleenlatauksen tuottaman tilan tallentaminen epäonnistui
entity-reloaded-manifest-update-failed = Uudelleenladatun entiteetin päivittäminen manifestissa epäonnistui
entity-reloaded-manifest-updated = Uudelleenladattu entiteetti päivitetty manifestissa
inbox-message-rejected = Saapuneen postilaatikon viesti hylätty
ma-create-entity-already-exists = ma_create_entity: entiteetti on jo olemassa; nykyinen entiteetti säilytetty
ma-create-entity-invalid-behaviour = ma_create_entity: virheellinen käyttäytymisviittaus; ohitettu
ma-create-entity-kind-missing = ma_create_entity: kind puuttuu rekisteristä; ohitettu
manifest-pin-update-failed = Manifestin pin_update epäonnistui
plugin-envelope-build-failed = Lisäosan kirje: viestin rakentaminen epäonnistui; ohitettu
plugin-envelope-create-requests-ignored = Lisäosan kirje: luontipyynnöt ohitettu ilman sivuvaikutuskontekstia
plugin-envelope-local-dispatch-failed = Lisäosan kirje: paikallinen lähetys epäonnistui
plugin-envelope-local-dispatch-finish = Lisäosan kirje: paikallinen lähetys valmis
plugin-envelope-local-dispatch-start = Lisäosan kirje: paikallinen lähetys aloitettu
plugin-envelope-local-gate-closed = Lisäosan kirje: paikallisen lähetyksen portti suljettu
plugin-envelope-local-recipient-unknown = Lisäosan kirje: tuntematon paikallinen vastaanottaja; ohitettu
plugin-envelope-local-timeout = Lisäosan kirje: paikallinen lähetys aikakatkaistiin
plugin-envelope-recipient-invalid = Lisäosan kirje: virheellinen vastaanottajan DID; ohitettu
plugin-envelope-remote-limit = Lisäosan kirje: etätoimituslimit saavutettu; kirje hylätty
plugin-outbox-congested = Lisäosan lähtevä postilaatikko ruuhkautunut; kirjeitä saatetaan hylätä kanavan täyttyessä
plugin-outbox-drain-limit = Lisäosan lähtevän postilaatikon tyhjennysbudjetti käytetty; jäljellä olevat kirjeet lykätty
schedule-dispatch-firing = Ajoitettu lähetys käynnissä
schedule-entity-not-found = Ajoitettu lähetys: entiteettiä ei löydy
schedule-random-chain-stopped = Satunnainen ajoitusketju pysäytetty: korvattu uudemmalla määrittelyllä
schedule-random-create-failed = Seuraavan satunnaisen tehtävän luominen epäonnistui
schedule-random-reschedule-failed = Satunnaisen tehtävän uudelleenajoitus epäonnistui
schedule-stale-dispatch-skipped = Ajoitettu lähetys ohitettu: vanhentunut aikataulu
scheduled-dispatch-error = Virhe ajoitetussa lähetyksessä
scheduled-dispatch-manifest-writer-unavailable = Ajoitettu lähetys: manifesti-kirjoittaja ei ole valmis; entiteettitila odottaa

runtime-root-published = runtime-juuri julkaistiin IPNS:ään
runtime-root-publish-failed = runtime-juuren julkaisu IPNS:ään epäonnistui
runtime-root-publish-timeout = runtime-juuren julkaisu IPNS:ään aikakatkaistiin
root-cid-persist-failed = root_cid:n tallentaminen configiin epäonnistui
