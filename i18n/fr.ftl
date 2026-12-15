# ma-runtime – Français
lang-name = Français

own-did-published = Document DID propre publié sur IPNS
own-did-publish-failed = Échec de la publication du document DID propre
own-did-publish-timeout = Publication du document DID propre expirée après 2 minutes
started = ma runtime démarré
shutdown-requested = Arrêt demandé
closing-endpoint = Fermeture du point de terminaison iroh...
shutdown-complete = Arrêt terminé
status-listening = Serveur de statut en écoute
ipfs-message-rejected = Message IPFS rejeté
ctrlc-handler-failed = Échec du gestionnaire Ctrl-C
node-connected = Nœud connecté au protocole
received-encrypted-ma-msg = Message ma chiffré reçu sur /ma/ipfs/0.0.1
ping-received = :ping reçu, envoi de :pong
did-publish-request-received = Demande de publication de document DID reçue
document-published = Document publié
did-publish-cid-reply-sent = Réponse CID envoyée pour la publication DID
did-publish-resolve-failed = Impossible de résoudre l'expéditeur pour livrer la réponse ipfs-publish
ipfs-store-request-received = Demande de stockage IPFS reçue
ipfs-stored = Contenu stocké sur IPFS
ipfs-store-cid-reply-sent = Réponse CID envoyée
ipfs-store-resolve-failed = Impossible de résoudre l'expéditeur pour livrer la réponse ipfs-store

# Distribution des entités
bootstrap-complete = Bootstrap terminé
entity-loaded = Plugin d'entité chargé
entity-load-failed = Échec du chargement du plugin d'entité
root-list-entities = #root : lister les entités
entity-created = Entité créée
entity-reloaded = Plugin d'entité rechargé
entity-deleted = Entité supprimée
entity-states-saving = Sauvegarde des états des entités sur IPFS
entity-state-saving = Sauvegarde de l'état de l'entité
entity-state-saved = État de l'entité sauvegardé
entity-state-empty = Le plugin a retourné un état vide, sauvegarde ignorée
entity-states-saved = États des entités sauvegardés

# Premier démarrage / auto-init

# Propriété
runtime-claimed = Runtime enregistré.

# Éléments racine protégés
refuse-delete-root = Refuse catégoriquement de supprimer un élément racine requis
runtime-claim-persisted = Propriétaire écrit dans la configuration.


# Namespace creation (:create)
crud-message-received = Message CRUD reçu
crud-acl-updated = ACL de transport racine mise à jour

# CRUD validation errors
cidv1-required = la valeur doit être un CIDv1 brut (commence par 'b' ; CIDv0 'Qm…' non accepté)
config-key-protected = la clé de config '%key%' est protégée
config-key-no-delete = la clé de config '%key%' du démon ne peut pas être supprimée
config-key-not-manifest = la clé de config '%key%' n'est pas une clé de manifest config connue
wrong-crud-protocol = mauvais protocole CRUD : %type%
entity-name-invalid = le nom d'entity doit être en UTF-8 imprimable
reserved-entity-name = le nom d'entity '%name%' est réservé
genesis-kind-owner-only = Seul un propriétaire du runtime peut créer un entity de type genesis
routing-prefix-invalid = Préfixe de routage non valide ; utilisez une chaîne non vide sans '#', '/' ni espace

# IPv6 config
ipv6-enabled = IPv6 activé — liaison IPv4 et IPv6 simultanée
ipv6-disabled = IPv6 désactivé — liaison IPv4 uniquement (redémarrage requis pour réactiver)
ipv6-enable-restart-required = Enregistré. Un redémarrage est requis pour que ce changement prenne effet.
ipv6-enable-unchanged = ipv6_enable est déjà défini sur cette valeur — aucune modification.

boot-default-root-config-populate-failed = Échec du remplissage de la racine de configuration par défaut
boot-default-root-config-populated = Racine de configuration par défaut remplie
boot-entity-load-processed = Plugins d'entité chargés
boot-group-load-failed = Échec du chargement du groupe au démarrage
boot-group-loaded-into-cache = Groupe chargé dans le cache
boot-kinds-overlay-applied = Surcouche de kinds appliquée
boot-kinds-overlay-no-change = La surcouche de kinds n'a apporté aucune modification au manifeste
boot-load-manifest-for-acl-cache-failed = Échec du chargement du manifeste pour le remplissage du cache ACL
boot-minimal-manifest-bootstrapped = Manifeste minimal bootstrappé
boot-minimal-manifest-not-found = Aucun CID racine d'exécution trouvé dans IPNS ; bootstrap du manifeste minimal
boot-no-root-entity = Aucune entité racine enregistrée pour la racine de configuration par défaut
boot-reconciled-owners-manifest-failed = Échec de la réconciliation des propriétaires dans le manifeste au démarrage
boot-reconciled-owners-persist-failed = Échec de la persistance des propriétaires réconciliés dans config.yaml
boot-reconciled-owners-published = Propriétaires réconciliés depuis config.yaml/--owner dans le manifeste au démarrage
boot-root-acl-load-cache-failed = Échec du chargement de l'ACL racine au démarrage
boot-root-acl-load-failed = Échec du chargement de l'ACL racine depuis le manifeste
boot-root-acl-loaded-from-manifest = ACL de transport racine chargée depuis le manifeste
boot-root-acl-loaded-into-cache = ACL racine chargée dans le cache
bootstrap-acl-published = Nœud ACL publié
bootstrap-endpoint-close-stuck = L'endpoint est toujours retenu par des tâches en cours après 10 s ; fermeture forcée
bootstrap-endpoint-close-timeout = Fermeture de l'endpoint expirée après 5 s ; sortie forcée
bootstrap-entity-lifecycle-update-failed = Échec de l'écriture du cycle de vie de l'entité mis à jour dans IPFS
bootstrap-entity-lifecycle-updated = Cycle de vie de l'entité mis à jour dans IPFS
bootstrap-entity-node-shutdown-updated = Nœud d'entité mis à jour lors de l'arrêt
bootstrap-entity-published = Nœud d'entité publié
bootstrap-entity-registering-prepublished = Enregistrement de l'entité pré-publiée
bootstrap-entity-registry-fetch-failed = Échec de la récupération du nœud d'entité
bootstrap-entity-registry-kind-extends-failed = Échec de la résolution de la chaîne d'extension de kind
bootstrap-entity-registry-kind-fetch-failed = Échec de la récupération du nœud de kind
bootstrap-entity-registry-kind-missing = Kind introuvable dans le manifeste ; entité ignorée
bootstrap-entity-registry-not-in-manifest = Entité dans le registre mais pas dans le manifeste, ignorée
bootstrap-entity-state-save-failed = Échec de la sauvegarde des états d'entité
bootstrap-entity-state-shutdown-aborted = Arrêt abandonné ; l'exécution reste active pour que l'état puisse être sauvegardé lors d'une prochaine tentative
bootstrap-entity-state-update-fetch-failed = Échec de la récupération du nœud d'entité pour la mise à jour d'état
bootstrap-envelope-delivery-failed = Échec de la livraison de l'enveloppe de plugin ; enveloppe rejetée
bootstrap-envelope-open-failed = Enveloppe de plugin : échec d'ouverture de l'outbox ; enveloppe rejetée
bootstrap-group-published = Nœud de groupe publié
bootstrap-kind-published = Nœud de kind publié
bootstrap-kind-registry-extends-failed = Échec de la résolution de la chaîne d'extension de kind pour le registre
bootstrap-kind-registry-fetch-log-failed = Échec de la récupération du nœud de kind pour le registre
bootstrap-kind-registry-hydrated = Registre de kinds hydraté depuis le manifeste
bootstrap-kinds-overlay-pin-update-failed = Échec du pin/mise à jour après la surcouche de kinds
bootstrap-kinds-overlay-published = Manifeste d'exécution publié après la surcouche de kinds
bootstrap-kinds-tree-published = Arbre de kinds d'exécution publié
bootstrap-lifecycle-manifest-pin-update-failed = Échec du pin/mise à jour après la persistance du cycle de vie
bootstrap-lifecycle-manifest-publish-failed = Échec de la publication du manifeste après les transitions de cycle de vie
bootstrap-lifecycle-manifest-published = Manifeste mis à jour publié après les transitions de cycle de vie
bootstrap-manifest-fetch-failed = Échec de la récupération du manifeste d'exécution
bootstrap-minimal-manifest-failed = Échec du bootstrap du manifeste minimal
bootstrap-remote-root-pin-confirmed = Pin racine distant confirmé
bootstrap-remote-root-pin-misconfigured = Le pinning racine distant est mal configuré
bootstrap-root-acl-published = ACL de transport racine publiée
bootstrap-root-cid-shutdown-persist-failed = Échec de la persistance de root_cid lors de l'arrêt
bootstrap-root-cid-shutdown-publish-failed = Échec de la publication runtime_ipns lors de l'arrêt
bootstrap-root-cid-shutdown-publish-succeeded = Publication runtime_ipns lors de l'arrêt réussie
bootstrap-root-cid-shutdown-publish-timeout = Publication runtime_ipns lors de l'arrêt expirée
bootstrap-root-pin-replacement-failed = Continuation après un échec de remplacement du pin racine distant
bootstrap-root-pin-update-failed = Échec du pin/mise à jour après le bootstrap
bootstrap-runtime-manifest-published = Manifeste racine d'exécution publié
crud-message-rejected = Message CRUD rejeté
entity-reload-current-node-load-failed = Échec du chargement du nœud d'entité actuel avant rechargement ; plugin actuel conservé
entity-reload-failed = Échec du rechargement de l'entité ; désactivée jusqu'au prochain rechargement
entity-reload-kind-extends-failed = Échec de la résolution de la chaîne d'extension de kind lors du rechargement
entity-reload-kind-fetch-failed = Échec de la récupération du nœud de kind lors du rechargement
entity-reload-kind-lookup-failed = Échec du chargement du manifeste pour la recherche de kind lors du rechargement
entity-reload-kind-missing = Kind introuvable dans le manifeste ; impossible de recharger l'entité
entity-reload-manifest-state-update-failed = Échec de la mise à jour du manifeste avec l'état actuel avant rechargement ; plugin actuel conservé
entity-reload-skipped = Rechargement d'entité ignoré car le verrou de rechargement est fermé
entity-reload-started = Rechargement d'entité démarré
entity-reload-state-persist-failed = Échec de la persistance de l'état actuel avant rechargement ; plugin actuel conservé
entity-reload-state-produced-failed = Échec de la persistance de l'état produit lors du rechargement
entity-reloaded-manifest-update-failed = Échec de la mise à jour de l'entité rechargée dans le manifeste
entity-reloaded-manifest-updated = Entité rechargée mise à jour dans le manifeste
inbox-message-rejected = Message inbox rejeté
ma-create-entity-already-exists = ma_create_entity : l'entité existe déjà ; entité actuelle conservée
ma-create-entity-invalid-behaviour = ma_create_entity : référence de behaviour invalide ; ignorée
ma-create-entity-kind-missing = ma_create_entity : kind absent du registre ; ignoré
manifest-pin-update-failed = Échec du pin_update du manifeste
plugin-envelope-build-failed = Enveloppe de plugin : échec de construction du message ; ignoré
plugin-envelope-create-requests-ignored = Enveloppe de plugin : requêtes de création ignorées sans contexte d'effet secondaire
plugin-envelope-local-dispatch-failed = Enveloppe de plugin : échec du dispatch local
plugin-envelope-local-dispatch-finish = Enveloppe de plugin : dispatch local terminé
plugin-envelope-local-dispatch-start = Enveloppe de plugin : dispatch local démarré
plugin-envelope-local-gate-closed = Enveloppe de plugin : verrou de dispatch local fermé
plugin-envelope-local-recipient-unknown = Enveloppe de plugin : destinataire local inconnu ; ignoré
plugin-envelope-local-timeout = Enveloppe de plugin : dispatch local expiré
plugin-envelope-recipient-invalid = Enveloppe de plugin : DID de destinataire invalide ; ignoré
plugin-envelope-remote-limit = Enveloppe de plugin : limite de livraison distante atteinte ; enveloppe rejetée
plugin-outbox-congested = Outbox de plugin congestionnée ; les enveloppes peuvent être rejetées si le canal se remplit
plugin-outbox-drain-limit = Budget de vidange de l'outbox de plugin épuisé ; enveloppes restantes différées
schedule-dispatch-firing = Déclenchement du dispatch planifié
schedule-entity-not-found = Dispatch planifié : entité introuvable
schedule-random-chain-stopped = Chaîne de planification aléatoire arrêtée : remplacée par une définition plus récente
schedule-random-create-failed = Échec de la création du prochain job aléatoire
schedule-random-reschedule-failed = Échec de la replanification du job aléatoire
schedule-stale-dispatch-skipped = Dispatch planifié ignoré : planification périmée
scheduled-dispatch-error = Erreur lors du dispatch planifié
scheduled-dispatch-manifest-writer-unavailable = Dispatch planifié : le rédacteur de manifeste n'est pas prêt ; état de l'entité en attente

runtime-root-published = Racine runtime publiée sur IPNS
runtime-root-publish-failed = Échec de la publication de la racine runtime sur IPNS
runtime-root-publish-timeout = Publication de la racine runtime sur IPNS expirée
root-cid-persist-failed = Échec de la persistance de root_cid dans la config
