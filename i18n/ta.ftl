# ma-runtime – தமிழ்
lang-name = தமிழ்

own-did-published = சொந்த DID ஆவணம் IPNS-ல் வெளியிடப்பட்டது
own-did-publish-failed = சொந்த DID ஆவணத்தை வெளியிட முடியவில்லை
own-did-publish-timeout = சொந்த DID ஆவண வெளியீடு 2 நிமிடங்களுக்குப் பிறகு காலாவதியானது
started = ma runtime தொடங்கியது
shutdown-requested = நிறுத்தம் கோரப்பட்டது
closing-endpoint = iroh endpoint மூடப்படுகிறது...
shutdown-complete = நிறுத்தம் நிறைவுற்றது
status-listening = நிலை சேவையகம் கேட்கிறது
ipfs-message-rejected = IPFS செய்தி நிராகரிக்கப்பட்டது
ctrlc-handler-failed = Ctrl-C கையாளுனர் தோல்வியுற்றது
node-connected = முனை நெறிமுறையுடன் இணைந்தது
received-encrypted-ma-msg = /ma/ipfs/0.0.1-ல் மறைகுறியாக்கப்பட்ட ma செய்தி பெறப்பட்டது
ping-received = :ping பெறப்பட்டது, :pong அனுப்புகிறது
did-publish-request-received = DID ஆவண வெளியீட்டு கோரிக்கை பெறப்பட்டது
document-published = ஆவணம் வெளியிடப்பட்டது
did-publish-cid-reply-sent = DID வெளியீட்டிற்கான CID பதில் அனுப்பப்பட்டது
did-publish-resolve-failed = ipfs-publish பதில் அனுப்புவதற்கு அனுப்புனரை தீர்க்க முடியவில்லை
ipfs-store-request-received = IPFS சேமிப்புக் கோரிக்கை பெறப்பட்டது
ipfs-stored = உள்ளடக்கம் IPFS-ல் சேமிக்கப்பட்டது
ipfs-store-cid-reply-sent = CID பதில் அனுப்பப்பட்டது
ipfs-store-resolve-failed = ipfs-store பதில் அனுப்புவதற்கு அனுப்புனரை தீர்க்க முடியவில்லை

# நிறுவனம் அனுப்புதல்
bootstrap-complete = Bootstrap நிறைவுற்றது
entity-loaded = நிறுவன செருகுநிரல் ஏற்றப்பட்டது
entity-load-failed = நிறுவன செருகுநிரலை ஏற்ற முடியவில்லை
root-list-entities = #root: நிறுவன பட்டியல்
entity-created = நிறுவனம் உருவாக்கப்பட்டது
entity-reloaded = நிறுவன செருகுநிரல் மீண்டும் ஏற்றப்பட்டது
entity-deleted = நிறுவனம் நீக்கப்பட்டது
entity-states-saving = IPFS-ல் நிறுவன நிலைகள் சேமிக்கப்படுகின்றன
entity-state-saving = நிறுவன நிலை சேமிக்கப்படுகிறது
entity-state-saved = நிறுவன நிலை சேமிக்கப்பட்டது
entity-state-empty = செருகுநிரல் காலி நிலையை திருப்பியது, சேமிப்பு தவிர்க்கப்பட்டது
entity-states-saved = நிறுவன நிலைகள் சேமிக்கப்பட்டன

# முதல் துவக்கம் / தானியங்கி தொடக்கம்

# உரிமை
runtime-claimed = Runtime பதிவு செய்யப்பட்டது.

# பாதுகாக்கப்பட்ட root உறுப்புகள்
refuse-delete-root = தேவையான root உறுப்பை நீக்குவதை உறுதியாக மறுக்கிறோம்
runtime-claim-persisted = உரிமையாளர் உள்ளமைவில் எழுதப்பட்டார்.


# Namespace creation (:create)
crud-message-received = CRUD செய்தி பெறப்பட்டது
crud-acl-updated = மூல போக்குவரத்து ACL புதுப்பிக்கப்பட்டது

# CRUD validation errors
cidv1-required = மதிப்பு ஒரு தூய CIDv1 ஆக இருக்க வேண்டும் ('b' இல் தொடங்கும்; CIDv0 'Qm…' ஏற்கப்படவில்லை)
config-key-protected = config திறவுகோல் '%key%' பாதுகாக்கப்பட்டுள்ளது
config-key-no-delete = daemon config திறவுகோல் '%key%' நீக்க முடியாது
config-key-not-manifest = config திறவுகோல் '%key%' ஒரு அறியப்பட்ட manifest config திறவுகோல் அல்ல
wrong-crud-protocol = தவறான CRUD நெறிமுறை: %type%
entity-name-invalid = entity பெயர் அச்சிடக்கூடிய UTF-8 ஆக இருக்க வேண்டும்
reserved-entity-name = entity பெயர் '%name%' ஒதுக்கப்பட்டுள்ளது
genesis-kind-owner-only = runtime உரிமையாளர் மட்டுமே genesis வகை entity-ஐ உருவாக்க முடியும்
routing-prefix-invalid = வழித்தட முன்னொட்டு செல்லாது; '#', '/' அல்லது இடைவெளி இல்லாத காலியாக இல்லாத சரத்தைப் பயன்படுத்தவும்

# IPv6 config
ipv6-enabled = IPv6 இயக்கப்பட்டது — IPv4 மற்றும் IPv6 இரண்டையும் பிணைக்கிறது
ipv6-disabled = IPv6 முடக்கப்பட்டது — IPv4 மட்டுமே பிணைக்கப்படுகிறது (மீண்டும் இயக்க restart தேவை)
ipv6-enable-restart-required = சேமிக்கப்பட்டது. இந்த மாற்றம் நடைமுறைக்கு வர restart தேவை.
ipv6-enable-unchanged = ipv6_enable ஏற்கனவே அந்த மதிப்பில் அமைக்கப்பட்டுள்ளது — மாற்றம் இல்லை.

boot-default-root-config-populate-failed = இயல்புநிலை ரூட் கட்டமைப்பை நிரப்புவதில் தோல்வி
boot-default-root-config-populated = இயல்புநிலை ரூட் கட்டமைப்பு நிரப்பப்பட்டது
boot-entity-load-processed = நிறுவன செருகுநிரல்கள் ஏற்றப்பட்டன
boot-group-load-failed = துவக்கத்தின்போது குழுவை ஏற்றுவதில் தோல்வி
boot-group-loaded-into-cache = குழு தற்காலிக சேமிப்பில் ஏற்றப்பட்டது
boot-kinds-overlay-applied = Kinds மேலடுக்கு பயன்படுத்தப்பட்டது
boot-kinds-overlay-no-change = Kinds மேலடுக்கு மேனிஃபெஸ்டை மாற்றவில்லை
boot-load-manifest-for-acl-cache-failed = ACL தற்காலிக சேமிப்பை நிரப்ப மேனிஃபெஸ்டை ஏற்றுவதில் தோல்வி
boot-minimal-manifest-bootstrapped = குறைந்தபட்ச மேனிஃபெஸ்ட் துவக்கப்பட்டது
boot-minimal-manifest-not-found = IPNS-ல் இயக்க நேர ரூட் CID காணவில்லை; குறைந்தபட்ச மேனிஃபெஸ்டை துவக்குகிறது
boot-no-root-entity = இயல்புநிலை ரூட் கட்டமைப்பிற்கு எந்த ரூட் நிறுவனமும் பதிவு செய்யப்படவில்லை
boot-reconciled-owners-manifest-failed = துவக்கத்தின்போது மேனிஃபெஸ்டில் உரிமையாளர்களை சமாதானப்படுத்துவதில் தோல்வி
boot-reconciled-owners-persist-failed = சமாதானப்படுத்தப்பட்ட உரிமையாளர்களை config.yaml-ல் சேமிப்பதில் தோல்வி
boot-reconciled-owners-published = துவக்கத்தின்போது config.yaml/--owner இலிருந்து மேனிஃபெஸ்டில் உரிமையாளர்கள் சமாதானப்படுத்தப்பட்டனர்
boot-root-acl-load-cache-failed = துவக்கத்தின்போது ரூட் ACL ஏற்றுவதில் தோல்வி
boot-root-acl-load-failed = மேனிஃபெஸ்டிலிருந்து ரூட் ACL ஏற்றுவதில் தோல்வி
boot-root-acl-loaded-from-manifest = ரூட் போக்குவரத்து ACL மேனிஃபெஸ்டிலிருந்து ஏற்றப்பட்டது
boot-root-acl-loaded-into-cache = ரூட் ACL தற்காலிக சேமிப்பில் ஏற்றப்பட்டது
bootstrap-acl-published = ACL முனை வெளியிடப்பட்டது
bootstrap-endpoint-close-stuck = இறுதிப்புள்ளி 10 வி-க்குப் பிறகும் நடந்துகொண்டிருக்கும் பணிகளால் தடுத்து நிறுத்தப்பட்டுள்ளது; கட்டாய மூடல்
bootstrap-endpoint-close-timeout = இறுதிப்புள்ளி மூடல் 5 வி-க்குப் பிறகு நேர முடிவடைந்தது; கட்டாய முடிவு
bootstrap-entity-lifecycle-update-failed = நிறுவனத்தின் புதுப்பிக்கப்பட்ட வாழ்க்கை சுழற்சியை IPFS-ல் எழுதுவதில் தோல்வி
bootstrap-entity-lifecycle-updated = நிறுவன வாழ்க்கை சுழற்சி IPFS-ல் புதுப்பிக்கப்பட்டது
bootstrap-entity-node-shutdown-updated = நிறுவன முனை இயக்கம் நிறுத்தும்போது புதுப்பிக்கப்பட்டது
bootstrap-entity-published = நிறுவன முனை வெளியிடப்பட்டது
bootstrap-entity-registering-prepublished = முன்னரே வெளியிடப்பட்ட நிறுவனத்தை பதிவு செய்கிறது
bootstrap-entity-registry-fetch-failed = நிறுவன முனையை எடுப்பதில் தோல்வி
bootstrap-entity-registry-kind-extends-failed = Kind நீட்டிப்பு சங்கிலியை தீர்க்குவதில் தோல்வி
bootstrap-entity-registry-kind-fetch-failed = Kind முனையை எடுப்பதில் தோல்வி
bootstrap-entity-registry-kind-missing = மேனிஃபெஸ்டில் Kind காணவில்லை; நிறுவனம் தவிர்க்கப்பட்டது
bootstrap-entity-registry-not-in-manifest = நிறுவனம் பதிவேட்டில் உள்ளது ஆனால் மேனிஃபெஸ்டில் இல்லை; தவிர்க்கப்பட்டது
bootstrap-entity-state-save-failed = நிறுவன நிலைகளை சேமிப்பதில் தோல்வி
bootstrap-entity-state-shutdown-aborted = இயக்கம் நிறுத்தல் ரத்து செய்யப்பட்டது; அடுத்த நிறுத்தலில் நிலையை சேமிக்க இயக்க நேரம் செயல்பாட்டில் உள்ளது
bootstrap-entity-state-update-fetch-failed = நிலை புதுப்பிப்பிற்கு நிறுவன முனையை எடுப்பதில் தோல்வி
bootstrap-envelope-delivery-failed = செருகுநிரல் உறை வழங்கல் தோல்வியடைந்தது; உறை நீக்கப்பட்டது
bootstrap-envelope-open-failed = செருகுநிரல் உறை: வெளிச்செல்லும் அஞ்சல் பெட்டியை திறப்பதில் தோல்வி; உறை நீக்கப்பட்டது
bootstrap-group-published = குழு முனை வெளியிடப்பட்டது
bootstrap-kind-published = Kind முனை வெளியிடப்பட்டது
bootstrap-kind-registry-extends-failed = பதிவேட்டிற்கு Kind நீட்டிப்பு சங்கிலியை தீர்க்குவதில் தோல்வி
bootstrap-kind-registry-fetch-log-failed = பதிவேட்டிற்கு Kind முனையை எடுப்பதில் தோல்வி
bootstrap-kind-registry-hydrated = Kinds பதிவேடு மேனிஃபெஸ்டிலிருந்து நிரப்பப்பட்டது
bootstrap-kinds-overlay-pin-update-failed = Kinds மேலடுக்கிற்குப் பிறகு பின்/புதுப்பிப்பு தோல்வியடைந்தது
bootstrap-kinds-overlay-published = Kinds மேலடுக்கிற்குப் பிறகு இயக்க நேர மேனிஃபெஸ்ட் வெளியிடப்பட்டது
bootstrap-kinds-tree-published = இயக்க நேர Kinds மரம் வெளியிடப்பட்டது
bootstrap-lifecycle-manifest-pin-update-failed = வாழ்க்கை சுழற்சி நிலைத்தன்மைக்குப் பிறகு பின்/புதுப்பிப்பு தோல்வியடைந்தது
bootstrap-lifecycle-manifest-publish-failed = வாழ்க்கை சுழற்சி மாற்றங்களுக்குப் பிறகு மேனிஃபெஸ்டை வெளியிடுவதில் தோல்வி
bootstrap-lifecycle-manifest-published = வாழ்க்கை சுழற்சி மாற்றங்களுக்குப் பிறகு புதுப்பிக்கப்பட்ட மேனிஃபெஸ்ட் வெளியிடப்பட்டது
bootstrap-manifest-fetch-failed = இயக்க நேர மேனிஃபெஸ்டை எடுப்பதில் தோல்வி
bootstrap-minimal-manifest-failed = குறைந்தபட்ச மேனிஃபெஸ்டை துவக்குவதில் தோல்வி
bootstrap-remote-root-pin-confirmed = தொலைநிலை ரூட் பின்னிங் உறுதிப்படுத்தப்பட்டது
bootstrap-remote-root-pin-misconfigured = தொலைநிலை ரூட் பின்னிங் தவறாக கட்டமைக்கப்பட்டுள்ளது
bootstrap-root-acl-published = ரூட் போக்குவரத்து ACL வெளியிடப்பட்டது
bootstrap-root-cid-shutdown-persist-failed = இயக்கம் நிறுத்தும்போது root_cid சேமிப்பதில் தோல்வி
bootstrap-root-cid-shutdown-publish-failed = இயக்கம் நிறுத்தும்போது runtime_ipns வெளியிடுவதில் தோல்வி
bootstrap-root-cid-shutdown-publish-succeeded = இயக்கம் நிறுத்தும்போது runtime_ipns வெளியீடு வெற்றியடைந்தது
bootstrap-root-cid-shutdown-publish-timeout = இயக்கம் நிறுத்தும்போது runtime_ipns வெளியீடு நேர முடிவடைந்தது
bootstrap-root-pin-replacement-failed = தொலைநிலை ரூட் பின் மாற்று பிழைக்குப் பிறகு தொடர்கிறது
bootstrap-root-pin-update-failed = துவக்கத்திற்குப் பிறகு பின்/புதுப்பிப்பு தோல்வியடைந்தது
bootstrap-runtime-manifest-published = இயக்க நேர ரூட் மேனிஃபெஸ்ட் வெளியிடப்பட்டது
crud-message-rejected = CRUD செய்தி நிராகரிக்கப்பட்டது
entity-reload-current-node-load-failed = மறுஏற்றத்திற்கு முன் தற்போதைய நிறுவன முனையை எடுப்பதில் தோல்வி; தற்போதைய செருகுநிரல் பாதுகாக்கப்பட்டது
entity-reload-failed = நிறுவன மறுஏற்றம் தோல்வியடைந்தது; அடுத்த மறுஏற்றம் வரை செயலிழக்கப்பட்டது
entity-reload-kind-extends-failed = நிறுவன மறுஏற்றத்தின்போது Kind நீட்டிப்பு சங்கிலியை தீர்க்குவதில் தோல்வி
entity-reload-kind-fetch-failed = நிறுவன மறுஏற்றத்தின்போது Kind முனையை எடுப்பதில் தோல்வி
entity-reload-kind-lookup-failed = நிறுவன மறுஏற்றத்தின்போது Kind தேடலுக்கு மேனிஃபெஸ்டை எடுப்பதில் தோல்வி
entity-reload-kind-missing = மேனிஃபெஸ்டில் Kind காணவில்லை; நிறுவனத்தை மறுஏற்ற முடியாது
entity-reload-manifest-state-update-failed = மறுஏற்றத்திற்கு முன் தற்போதைய நிலையுடன் மேனிஃபெஸ்டை புதுப்பிப்பதில் தோல்வி; தற்போதைய செருகுநிரல் பாதுகாக்கப்பட்டது
entity-reload-skipped = மறுஏற்ற வாயில் மூடப்பட்டிருப்பதால் நிறுவன மறுஏற்றம் தவிர்க்கப்பட்டது
entity-reload-started = நிறுவன மறுஏற்றம் தொடங்கியது
entity-reload-state-persist-failed = மறுஏற்றத்திற்கு முன் தற்போதைய நிலையை சேமிப்பதில் தோல்வி; தற்போதைய செருகுநிரல் பாதுகாக்கப்பட்டது
entity-reload-state-produced-failed = மறுஏற்றத்தின்போது உருவாக்கப்பட்ட நிலையை சேமிப்பதில் தோல்வி
entity-reloaded-manifest-update-failed = மேனிஃபெஸ்டில் மறுஏற்றப்பட்ட நிறுவனத்தை புதுப்பிப்பதில் தோல்வி
entity-reloaded-manifest-updated = மறுஏற்றப்பட்ட நிறுவனம் மேனிஃபெஸ்டில் புதுப்பிக்கப்பட்டது
inbox-message-rejected = உள்வரும் பெட்டி செய்தி நிராகரிக்கப்பட்டது
ma-create-entity-already-exists = ma_create_entity: நிறுவனம் ஏற்கனவே உள்ளது; தற்போதைய நிறுவனம் பாதுகாக்கப்பட்டது
ma-create-entity-invalid-behaviour = ma_create_entity: தவறான நடத்தை குறிப்பு; தவிர்க்கப்பட்டது
ma-create-entity-kind-missing = ma_create_entity: பதிவேட்டில் Kind இல்லை; தவிர்க்கப்பட்டது
manifest-pin-update-failed = மேனிஃபெஸ்ட் pin_update தோல்வியடைந்தது
plugin-envelope-build-failed = செருகுநிரல் உறை: செய்தி கட்டுவதில் தோல்வி; தவிர்க்கப்பட்டது
plugin-envelope-create-requests-ignored = செருகுநிரல் உறை: பக்க விளைவு சூழல் இல்லாமல் உருவாக்கு கோரிக்கைகள் புறக்கணிக்கப்பட்டன
plugin-envelope-local-dispatch-failed = செருகுநிரல் உறை: உள்ளூர் அனுப்புதல் தோல்வியடைந்தது
plugin-envelope-local-dispatch-finish = செருகுநிரல் உறை: உள்ளூர் அனுப்புதல் முடிந்தது
plugin-envelope-local-dispatch-start = செருகுநிரல் உறை: உள்ளூர் அனுப்புதல் தொடங்கியது
plugin-envelope-local-gate-closed = செருகுநிரல் உறை: உள்ளூர் அனுப்புதல் வாயில் மூடப்பட்டுள்ளது
plugin-envelope-local-recipient-unknown = செருகுநிரல் உறை: தெரியாத உள்ளூர் பெறுநர்; தவிர்க்கப்பட்டது
plugin-envelope-local-timeout = செருகுநிரல் உறை: உள்ளூர் அனுப்புதல் நேர முடிவடைந்தது
plugin-envelope-recipient-invalid = செருகுநிரல் உறை: தவறான பெறுநர் DID; தவிர்க்கப்பட்டது
plugin-envelope-remote-limit = செருகுநிரல் உறை: தொலைநிலை வழங்கல் வரம்பை அடைந்தது; உறை நீக்கப்பட்டது
plugin-outbox-congested = செருகுநிரல் வெளிச்செல்லும் பெட்டி நிரம்பி வழிகிறது; சேனல் நிரம்பினால் உறைகள் நீக்கப்படலாம்
plugin-outbox-drain-limit = செருகுநிரல் வெளிச்செல்லும் பெட்டி வடிகட்டல் பட்ஜெட் தீர்ந்தது; மீதமுள்ள உறைகள் தள்ளிவைக்கப்பட்டன
schedule-dispatch-firing = திட்டமிட்ட அனுப்புதல் நடந்துகொண்டிருக்கிறது
schedule-entity-not-found = திட்டமிட்ட அனுப்புதல்: நிறுவனம் கண்டுபிடிக்கப்படவில்லை
schedule-random-chain-stopped = சீரற்ற திட்டமிட்ட சங்கிலி நிறுத்தப்பட்டது: புதிய வரையறையால் மாற்றப்பட்டது
schedule-random-create-failed = அடுத்த சீரற்ற பணியை உருவாக்குவதில் தோல்வி
schedule-random-reschedule-failed = சீரற்ற பணியை மறுதிட்டமிடுவதில் தோல்வி
schedule-stale-dispatch-skipped = திட்டமிட்ட அனுப்புதல் தவிர்க்கப்பட்டது: பழைய அட்டவணை
scheduled-dispatch-error = திட்டமிட்ட அனுப்புதலில் பிழை
scheduled-dispatch-manifest-writer-unavailable = திட்டமிட்ட அனுப்புதல்: மேனிஃபெஸ்ட் எழுத்தர் தயாரில்லை; நிறுவன நிலை காத்திருக்கிறது

runtime-root-published = ரன்டைம் ரூட் IPNS-இல் வெளியிடப்பட்டது
runtime-root-publish-failed = ரன்டைம் ரூட்டை IPNS-இல் வெளியிடுவதில் தோல்வி
runtime-root-publish-timeout = ரன்டைம் ரூட் IPNS வெளியீடு நேர முடிவடைந்தது
root-cid-persist-failed = config-இல் root_cid சேமிப்பதில் தோல்வி
