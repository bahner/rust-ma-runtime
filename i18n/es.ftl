# ma-runtime – Español
lang-name = Español

own-did-published = Documento DID propio publicado en IPNS
own-did-publish-failed = Error al publicar el documento DID propio
own-did-publish-timeout = La publicación del documento DID propio expiró después de 2 minutos
started = ma runtime iniciado
shutdown-requested = Apagado solicitado
closing-endpoint = Cerrando punto de conexión iroh...
shutdown-complete = Apagado completado
status-listening = Servidor de estado escuchando
ipfs-message-rejected = Mensaje IPFS rechazado
ctrlc-handler-failed = Error en el manejador Ctrl-C
node-connected = Nodo conectado al protocolo
received-encrypted-ma-msg = Mensaje ma cifrado recibido en /ma/ipfs/0.0.1
ping-received = :ping recibido, enviando :pong
did-publish-request-received = Solicitud de publicación de documento DID recibida
document-published = Documento publicado
did-publish-cid-reply-sent = Respuesta CID enviada para publicación DID
did-publish-resolve-failed = No se pudo resolver el remitente para entregar la respuesta ipfs-publish
ipfs-store-request-received = Solicitud de almacenamiento IPFS recibida
ipfs-stored = Contenido almacenado en IPFS
ipfs-store-cid-reply-sent = Respuesta CID enviada
ipfs-store-resolve-failed = No se pudo resolver el remitente para entregar la respuesta ipfs-store

# Despacho de entidades
bootstrap-complete = Bootstrap completado
entity-loaded = Plugin de entidad cargado
entity-load-failed = Error al cargar el plugin de entidad
root-list-entities = #root: listar entidades
entity-created = Entidad creada
entity-reloaded = Plugin de entidad recargado
entity-deleted = Entidad eliminada
entity-states-saving = Guardando estados de entidades en IPFS
entity-state-saving = Guardando estado de entidad
entity-state-saved = Estado de entidad guardado
entity-state-empty = El plugin devolvió estado vacío, omitiendo persistencia
entity-states-saved = Estados de entidades guardados

# Primer inicio / auto-init

# Propiedad
runtime-claimed = Runtime registrado.

# Elementos raíz protegidos
refuse-delete-root = Me niego firmemente a eliminar un elemento raíz requerido
runtime-claim-persisted = Propietario escrito en la configuración.


# Namespace creation (:create)
crud-message-received = Mensaje CRUD recibido
crud-acl-updated = ACL de transporte raíz actualizada

# CRUD validation errors
cidv1-required = el valor debe ser un CIDv1 puro (comienza con 'b'; CIDv0 'Qm…' no aceptado)
config-key-protected = la clave de config '%key%' está protegida
config-key-no-delete = la clave de config '%key%' del daemon no puede eliminarse
config-key-not-manifest = la clave de config '%key%' no es una clave de manifest config conocida
wrong-crud-protocol = protocolo CRUD incorrecto: %type%
entity-name-invalid = el nombre de entity debe ser UTF-8 imprimible
reserved-entity-name = el nombre de entity '%name%' está reservado
genesis-kind-owner-only = Solo un propietario del runtime puede crear un entity de tipo genesis
routing-prefix-invalid = Prefijo de enrutamiento no válido; use una cadena no vacía sin '#', '/' ni espacios

# IPv6 config
ipv6-enabled = IPv6 habilitado — vinculando tanto IPv4 como IPv6
ipv6-disabled = IPv6 deshabilitado — vinculando solo IPv4 (se requiere reinicio para volver a habilitar)
ipv6-enable-restart-required = Guardado. Se requiere reinicio para que este cambio surta efecto.
ipv6-enable-unchanged = ipv6_enable ya está establecido en ese valor — sin cambios.

boot-default-root-config-populate-failed = Error al poblar la raíz de configuración por defecto
boot-default-root-config-populated = Raíz de configuración por defecto poblada
boot-entity-load-processed = Plugins de entidad cargados
boot-group-load-failed = Error al cargar el grupo en el arranque
boot-group-loaded-into-cache = Grupo cargado en caché
boot-kinds-overlay-applied = Capa de kinds aplicada
boot-kinds-overlay-no-change = La capa de kinds no realizó cambios en el manifiesto
boot-load-manifest-for-acl-cache-failed = Error al cargar el manifiesto para poblar el caché ACL
boot-minimal-manifest-bootstrapped = Manifiesto mínimo inicializado
boot-minimal-manifest-not-found = No se encontró CID raíz de runtime en IPNS; inicializando manifiesto mínimo
boot-no-root-entity = No hay entidad raíz registrada para la raíz de configuración por defecto
boot-reconciled-owners-manifest-failed = Error al reconciliar propietarios en el manifiesto durante el arranque
boot-reconciled-owners-persist-failed = Error al persistir propietarios reconciliados en config.yaml
boot-reconciled-owners-published = Propietarios reconciliados desde config.yaml/--owner en el manifiesto durante el arranque
boot-root-acl-load-cache-failed = Error al cargar la ACL raíz durante el arranque
boot-root-acl-load-failed = Error al cargar la ACL raíz desde el manifiesto
boot-root-acl-loaded-from-manifest = ACL de transporte raíz cargada desde el manifiesto
boot-root-acl-loaded-into-cache = ACL raíz cargada en caché
bootstrap-acl-published = Nodo ACL publicado
bootstrap-endpoint-close-stuck = El endpoint sigue siendo retenido por tareas en curso tras 10 s; cierre forzado
bootstrap-endpoint-close-timeout = Cierre del endpoint expirado tras 5 s; salida forzada
bootstrap-entity-lifecycle-update-failed = Error al escribir el ciclo de vida de entidad actualizado en IPFS
bootstrap-entity-lifecycle-updated = Ciclo de vida de entidad actualizado en IPFS
bootstrap-entity-node-shutdown-updated = Nodo de entidad actualizado en el apagado
bootstrap-entity-published = Nodo de entidad publicado
bootstrap-entity-registering-prepublished = Registrando entidad pre-publicada
bootstrap-entity-registry-fetch-failed = Error al obtener el nodo de entidad
bootstrap-entity-registry-kind-extends-failed = Error al resolver la cadena de extensión de kind
bootstrap-entity-registry-kind-fetch-failed = Error al obtener el nodo de kind
bootstrap-entity-registry-kind-missing = Kind no encontrado en el manifiesto; omitiendo entidad
bootstrap-entity-registry-not-in-manifest = Entidad en el registro pero no en el manifiesto, omitida
bootstrap-entity-state-save-failed = Error al guardar los estados de entidad
bootstrap-entity-state-shutdown-aborted = Apagado abortado; el runtime permanece activo para que el estado pueda guardarse en un intento posterior
bootstrap-entity-state-update-fetch-failed = Error al obtener el nodo de entidad para actualización de estado
bootstrap-envelope-delivery-failed = Error en la entrega del sobre de plugin; sobre descartado
bootstrap-envelope-open-failed = Sobre de plugin: error al abrir el outbox; sobre descartado
bootstrap-group-published = Nodo de grupo publicado
bootstrap-kind-published = Nodo de kind publicado
bootstrap-kind-registry-extends-failed = Error al resolver la cadena de extensión de kind para el registro
bootstrap-kind-registry-fetch-log-failed = Error al obtener el nodo de kind para el registro
bootstrap-kind-registry-hydrated = Registro de kinds hidratado desde el manifiesto
bootstrap-kinds-overlay-pin-update-failed = Error en pin/actualización tras la capa de kinds
bootstrap-kinds-overlay-published = Manifiesto de runtime publicado tras la capa de kinds
bootstrap-kinds-tree-published = Árbol de kinds de runtime publicado
bootstrap-lifecycle-manifest-pin-update-failed = Error en pin/actualización tras la persistencia del ciclo de vida
bootstrap-lifecycle-manifest-publish-failed = Error al publicar el manifiesto tras las transiciones del ciclo de vida
bootstrap-lifecycle-manifest-published = Manifiesto actualizado publicado tras las transiciones del ciclo de vida
bootstrap-manifest-fetch-failed = Error al obtener el manifiesto de runtime
bootstrap-minimal-manifest-failed = Error al inicializar el manifiesto mínimo
bootstrap-remote-root-pin-confirmed = Pin raíz remoto confirmado
bootstrap-remote-root-pin-misconfigured = El pinning raíz remoto está mal configurado
bootstrap-root-acl-published = ACL de transporte raíz publicada
bootstrap-root-cid-shutdown-persist-failed = Error al persistir root_cid durante el apagado
bootstrap-root-cid-shutdown-publish-failed = Publicación runtime_ipns durante el apagado fallida
bootstrap-root-cid-shutdown-publish-succeeded = Publicación runtime_ipns durante el apagado exitosa
bootstrap-root-cid-shutdown-publish-timeout = Publicación runtime_ipns durante el apagado expirada
bootstrap-root-pin-replacement-failed = Continuando tras un error de reemplazo del pin raíz remoto
bootstrap-root-pin-update-failed = Error en pin/actualización tras el bootstrap
bootstrap-runtime-manifest-published = Manifiesto raíz de runtime publicado
crud-message-rejected = Mensaje CRUD rechazado
entity-reload-current-node-load-failed = Error al cargar el nodo de entidad actual antes de recarga; plugin actual conservado
entity-reload-failed = Error al recargar la entidad; desactivada hasta la próxima recarga
entity-reload-kind-extends-failed = Error al resolver la cadena de extensión de kind durante la recarga
entity-reload-kind-fetch-failed = Error al obtener el nodo de kind durante la recarga
entity-reload-kind-lookup-failed = Error al cargar el manifiesto para búsqueda de kind durante la recarga
entity-reload-kind-missing = Kind no encontrado en el manifiesto; no se puede recargar la entidad
entity-reload-manifest-state-update-failed = Error al actualizar el manifiesto con el estado actual antes de recarga; plugin actual conservado
entity-reload-skipped = Recarga de entidad omitida porque la compuerta de recarga está cerrada
entity-reload-started = Recarga de entidad iniciada
entity-reload-state-persist-failed = Error al persistir el estado actual antes de recarga; plugin actual conservado
entity-reload-state-produced-failed = Error al persistir el estado producido durante la recarga
entity-reloaded-manifest-update-failed = Error al actualizar la entidad recargada en el manifiesto
entity-reloaded-manifest-updated = Entidad recargada actualizada en el manifiesto
inbox-message-rejected = Mensaje de inbox rechazado
ma-create-entity-already-exists = ma_create_entity: la entidad ya existe; entidad actual conservada
ma-create-entity-invalid-behaviour = ma_create_entity: referencia de behaviour inválida; omitido
ma-create-entity-kind-missing = ma_create_entity: kind ausente del registro; omitido
manifest-pin-update-failed = Error en pin_update del manifiesto
plugin-envelope-build-failed = Sobre de plugin: error al construir el mensaje; omitido
plugin-envelope-create-requests-ignored = Sobre de plugin: solicitudes de creación ignoradas sin contexto de efecto secundario
plugin-envelope-local-dispatch-failed = Sobre de plugin: despacho local fallido
plugin-envelope-local-dispatch-finish = Sobre de plugin: despacho local finalizado
plugin-envelope-local-dispatch-start = Sobre de plugin: despacho local iniciado
plugin-envelope-local-gate-closed = Sobre de plugin: compuerta de despacho local cerrada
plugin-envelope-local-recipient-unknown = Sobre de plugin: destinatario local desconocido; omitido
plugin-envelope-local-timeout = Sobre de plugin: despacho local expirado
plugin-envelope-recipient-invalid = Sobre de plugin: DID de destinatario inválido; omitido
plugin-envelope-remote-limit = Sobre de plugin: límite de entrega remota alcanzado; sobre descartado
plugin-outbox-congested = Outbox de plugin congestionado; los sobres pueden descartarse si el canal se llena
plugin-outbox-drain-limit = Presupuesto de drenaje del outbox de plugin agotado; sobres restantes diferidos
schedule-dispatch-firing = Disparando despacho programado
schedule-entity-not-found = Despacho programado: entidad no encontrada
schedule-random-chain-stopped = Cadena de programación aleatoria detenida: reemplazada por definición más reciente
schedule-random-create-failed = Error al crear el siguiente trabajo aleatorio
schedule-random-reschedule-failed = Error al reprogramar el trabajo aleatorio
schedule-stale-dispatch-skipped = Despacho programado omitido: programación obsoleta
scheduled-dispatch-error = Error en despacho programado
scheduled-dispatch-manifest-writer-unavailable = Despacho programado: el escritor de manifiesto no está listo; estado de entidad pendiente

runtime-root-published = Raíz de runtime publicada en IPNS
runtime-root-publish-failed = Publicación de la raíz de runtime en IPNS fallida
runtime-root-publish-timeout = Publicación de la raíz de runtime en IPNS expirada
root-cid-persist-failed = Error al persistir root_cid en config
