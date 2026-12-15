# ma-runtime – Ελληνικά
lang-name = Ελληνικά

own-did-published = Το δικό μου έγγραφο DID δημοσιεύτηκε στο IPNS
own-did-publish-failed = Αποτυχία δημοσίευσης του δικού μου εγγράφου DID
own-did-publish-timeout = Η δημοσίευση του δικού μου εγγράφου DID έληξε μετά από 2 λεπτά
started = Το ma runtime εκκινήθηκε
shutdown-requested = Ζητήθηκε τερματισμός
closing-endpoint = Κλείσιμο του iroh τελικού σημείου...
shutdown-complete = Ο τερματισμός ολοκληρώθηκε
status-listening = Ο διακομιστής κατάστασης ακούει
ipfs-message-rejected = Το μήνυμα IPFS απορρίφθηκε
ctrlc-handler-failed = Αποτυχία χειριστή Ctrl-C
node-connected = Ο κόμβος συνδέθηκε στο πρωτόκολλο
received-encrypted-ma-msg = Ελήφθη κρυπτογραφημένο μήνυμα ma στο /ma/ipfs/0.0.1
ping-received = Ελήφθη :ping, αποστολή :pong
did-publish-request-received = Ελήφθη αίτηση δημοσίευσης εγγράφου DID
document-published = Το έγγραφο δημοσιεύτηκε
did-publish-cid-reply-sent = Εστάλη απάντηση CID για δημοσίευση DID
did-publish-resolve-failed = Αποτυχία επίλυσης αποστολέα για παράδοση απάντησης ipfs-publish
ipfs-store-request-received = Ελήφθη αίτηση αποθήκευσης IPFS
ipfs-stored = Το περιεχόμενο αποθηκεύτηκε στο IPFS
ipfs-store-cid-reply-sent = Εστάλη απάντηση CID
ipfs-store-resolve-failed = Αποτυχία επίλυσης αποστολέα για παράδοση απάντησης ipfs-store

# Αποστολή οντοτήτων
bootstrap-complete = Το Bootstrap ολοκληρώθηκε
entity-loaded = Φορτώθηκε το πρόσθετο οντότητας
entity-load-failed = Αποτυχία φόρτωσης προσθέτου οντότητας
root-list-entities = #root: λίστα οντοτήτων
entity-created = Δημιουργήθηκε οντότητα
entity-reloaded = Το πρόσθετο οντότητας φορτώθηκε ξανά
entity-deleted = Διαγράφηκε οντότητα
entity-states-saving = Αποθήκευση καταστάσεων οντοτήτων στο IPFS
entity-state-saving = Αποθήκευση κατάστασης οντότητας
entity-state-saved = Αποθηκεύτηκε η κατάσταση οντότητας
entity-state-empty = Το πρόσθετο επέστρεψε κενή κατάσταση, παράλειψη αποθήκευσης
entity-states-saved = Αποθηκεύτηκαν καταστάσεις οντοτήτων

# Πρώτη εκκίνηση / αυτόματη αρχικοποίηση

# Κυριότητα
runtime-claimed = Το runtime καταχωρήθηκε.

# Προστατευμένα στοιχεία ρίζας
refuse-delete-root = Αρνούμαι κατηγορηματικά να διαγράψω το απαιτούμενο στοιχείο ρίζας
runtime-claim-persisted = Ο ιδιοκτήτης γράφτηκε στη διαμόρφωση.


# Namespace creation (:create)
crud-message-received = Ελήφθη μήνυμα CRUD
crud-acl-updated = Το ACL μεταφοράς ρίζας ενημερώθηκε

# CRUD validation errors
cidv1-required = η τιμή πρέπει να είναι ακατέργαστη CIDv1 (αρχίζει με 'b'; CIDv0 'Qm…' δεν γίνεται αποδεκτό)
config-key-protected = το κλειδί config '%key%' είναι προστατευμένο
config-key-no-delete = το κλειδί config '%key%' του daemon δεν μπορεί να διαγραφεί
config-key-not-manifest = το κλειδί config '%key%' δεν είναι γνωστό κλειδί manifest config
wrong-crud-protocol = λανθασμένο πρωτόκολλο CRUD: %type%
entity-name-invalid = το όνομα entity πρέπει να είναι εκτυπώσιμο UTF-8
reserved-entity-name = το όνομα entity '%name%' είναι δεσμευμένο
genesis-kind-owner-only = Μόνο ο ιδιοκτήτης του ma runtime μπορεί να δημιουργήσει entity τύπου genesis
routing-prefix-invalid = Μη έγκυρο πρόθεμα δρομολόγησης; χρησιμοποιήστε μια μη κενή συμβολοσειρά χωρίς '#', '/' ή κενά

# IPv6 config
ipv6-enabled = Το IPv6 είναι ενεργό — δέσμευση και σε IPv4 και σε IPv6
ipv6-disabled = Το IPv6 απενεργοποιήθηκε — δεσμεύεται μόνο IPv4 (απαιτείται restart για επανενεργοποίηση)
ipv6-enable-restart-required = Αποθηκεύτηκε. Απαιτείται restart για να τεθεί σε ισχύ αυτή η αλλαγή.
ipv6-enable-unchanged = Το ipv6_enable έχει ήδη οριστεί σε αυτή την τιμή — καμία αλλαγή.

boot-default-root-config-populate-failed = Αποτυχία συμπλήρωσης προεπιλεγμένης ρύθμισης ρίζας
boot-default-root-config-populated = Η προεπιλεγμένη ρύθμιση ρίζας συμπληρώθηκε
boot-entity-load-processed = Πρόσθετα οντοτήτων φορτώθηκαν
boot-group-load-failed = Αποτυχία φόρτωσης ομάδας κατά την εκκίνηση
boot-group-loaded-into-cache = Ομάδα φορτώθηκε στην κρυφή μνήμη
boot-kinds-overlay-applied = Η επικάλυψη kinds εφαρμόστηκε
boot-kinds-overlay-no-change = Η επικάλυψη kinds δεν τροποποίησε το manifest
boot-load-manifest-for-acl-cache-failed = Αποτυχία φόρτωσης manifest για συμπλήρωση κρυφής μνήμης ACL
boot-minimal-manifest-bootstrapped = Αρχικοποιήθηκε ελάχιστο manifest
boot-minimal-manifest-not-found = Δεν βρέθηκε CID ρίζας χρόνου εκτέλεσης στο IPNS· αρχικοποίηση ελάχιστου manifest
boot-no-root-entity = Δεν υπάρχει εγγεγραμμένη οντότητα ρίζας για την προεπιλεγμένη ρύθμιση ρίζας
boot-reconciled-owners-manifest-failed = Αποτυχία συμφωνίας ιδιοκτητών στο manifest κατά την εκκίνηση
boot-reconciled-owners-persist-failed = Αποτυχία αποθήκευσης συμφωνημένων ιδιοκτητών στο config.yaml
boot-reconciled-owners-published = Ιδιοκτήτες συμφωνήθηκαν από config.yaml/--owner στο manifest κατά την εκκίνηση
boot-root-acl-load-cache-failed = Αποτυχία φόρτωσης ACL ρίζας κατά την εκκίνηση
boot-root-acl-load-failed = Αποτυχία φόρτωσης ACL ρίζας από το manifest
boot-root-acl-loaded-from-manifest = Το ACL μεταφοράς ρίζας φορτώθηκε από το manifest
boot-root-acl-loaded-into-cache = Το ACL ρίζας φορτώθηκε στην κρυφή μνήμη
bootstrap-acl-published = Κόμβος ACL δημοσιεύθηκε
bootstrap-endpoint-close-stuck = Το τελικό σημείο εξακολουθεί να εκκρεμεί μετά από 10 δ· αναγκαστικό κλείσιμο
bootstrap-endpoint-close-timeout = Το κλείσιμο τελικού σημείου έληξε μετά από 5 δ· αναγκαστικός τερματισμός
bootstrap-entity-lifecycle-update-failed = Αποτυχία εγγραφής ενημερωμένου κύκλου ζωής οντότητας στο IPFS
bootstrap-entity-lifecycle-updated = Ο κύκλος ζωής οντότητας ενημερώθηκε στο IPFS
bootstrap-entity-node-shutdown-updated = Κόμβος οντότητας ενημερώθηκε κατά τη διακοπή
bootstrap-entity-published = Κόμβος οντότητας δημοσιεύθηκε
bootstrap-entity-registering-prepublished = Εγγραφή προ-δημοσιευμένης οντότητας
bootstrap-entity-registry-fetch-failed = Αποτυχία ανάκτησης κόμβου οντότητας
bootstrap-entity-registry-kind-extends-failed = Αποτυχία επίλυσης αλυσίδας επεκτάσεων kind
bootstrap-entity-registry-kind-fetch-failed = Αποτυχία ανάκτησης κόμβου kind
bootstrap-entity-registry-kind-missing = Δεν βρέθηκε kind στο manifest· η οντότητα παραλείφθηκε
bootstrap-entity-registry-not-in-manifest = Οντότητα στο μητρώο αλλά όχι στο manifest· παραλείφθηκε
bootstrap-entity-state-save-failed = Αποτυχία αποθήκευσης καταστάσεων οντοτήτων
bootstrap-entity-state-shutdown-aborted = Διακοπή ακυρώθηκε· ο χρόνος εκτέλεσης παραμένει ενεργός για αποθήκευση κατάστασης στην επόμενη διακοπή
bootstrap-entity-state-update-fetch-failed = Αποτυχία ανάκτησης κόμβου οντότητας για ενημέρωση κατάστασης
bootstrap-envelope-delivery-failed = Αποτυχία παράδοσης φακέλου πρόσθετου· φάκελος απορρίφθηκε
bootstrap-envelope-open-failed = Φάκελος πρόσθετου: αποτυχία ανοίγματος εξερχόμενης θυρίδας· φάκελος απορρίφθηκε
bootstrap-group-published = Κόμβος ομάδας δημοσιεύθηκε
bootstrap-kind-published = Κόμβος kind δημοσιεύθηκε
bootstrap-kind-registry-extends-failed = Αποτυχία επίλυσης αλυσίδας επεκτάσεων kind για το μητρώο
bootstrap-kind-registry-fetch-log-failed = Αποτυχία ανάκτησης κόμβου kind για το μητρώο
bootstrap-kind-registry-hydrated = Μητρώο kinds συμπληρώθηκε από το manifest
bootstrap-kinds-overlay-pin-update-failed = Καρφίτσωμα/ενημέρωση απέτυχε μετά την επικάλυψη kinds
bootstrap-kinds-overlay-published = Manifest χρόνου εκτέλεσης δημοσιεύθηκε μετά την επικάλυψη kinds
bootstrap-kinds-tree-published = Δέντρο kinds χρόνου εκτέλεσης δημοσιεύθηκε
bootstrap-lifecycle-manifest-pin-update-failed = Καρφίτσωμα/ενημέρωση απέτυχε μετά την αποθήκευση κύκλου ζωής
bootstrap-lifecycle-manifest-publish-failed = Αποτυχία δημοσίευσης manifest μετά τις μεταβάσεις κύκλου ζωής
bootstrap-lifecycle-manifest-published = Ενημερωμένο manifest δημοσιεύθηκε μετά τις μεταβάσεις κύκλου ζωής
bootstrap-manifest-fetch-failed = Αποτυχία ανάκτησης manifest χρόνου εκτέλεσης
bootstrap-minimal-manifest-failed = Αποτυχία αρχικοποίησης ελάχιστου manifest
bootstrap-remote-root-pin-confirmed = Απομακρυσμένο καρφίτσωμα ρίζας επιβεβαιώθηκε
bootstrap-remote-root-pin-misconfigured = Το απομακρυσμένο καρφίτσωμα ρίζας δεν έχει ρυθμιστεί σωστά
bootstrap-root-acl-published = Το ACL μεταφοράς ρίζας δημοσιεύθηκε
bootstrap-root-cid-shutdown-persist-failed = Αποτυχία αποθήκευσης root_cid κατά τη διακοπή
bootstrap-root-cid-shutdown-publish-failed = Αποτυχία δημοσίευσης runtime_ipns κατά τη διακοπή
bootstrap-root-cid-shutdown-publish-succeeded = Η δημοσίευση runtime_ipns κατά τη διακοπή πέτυχε
bootstrap-root-cid-shutdown-publish-timeout = Η δημοσίευση runtime_ipns κατά τη διακοπή έληξε
bootstrap-root-pin-replacement-failed = Συνέχεια μετά από σφάλμα αντικατάστασης απομακρυσμένου καρφιτσώματος ρίζας
bootstrap-root-pin-update-failed = Καρφίτσωμα/ενημέρωση απέτυχε μετά την εκκίνηση
bootstrap-runtime-manifest-published = Το manifest ρίζας χρόνου εκτέλεσης δημοσιεύθηκε
crud-message-rejected = Μήνυμα CRUD απορρίφθηκε
entity-reload-current-node-load-failed = Αποτυχία ανάκτησης τρέχοντος κόμβου οντότητας πριν την επαναφόρτωση· το τρέχον πρόσθετο διατηρήθηκε
entity-reload-failed = Αποτυχία επαναφόρτωσης οντότητας· απενεργοποιήθηκε έως την επόμενη επαναφόρτωση
entity-reload-kind-extends-failed = Αποτυχία επίλυσης αλυσίδας επεκτάσεων kind κατά την επαναφόρτωση οντότητας
entity-reload-kind-fetch-failed = Αποτυχία ανάκτησης κόμβου kind κατά την επαναφόρτωση οντότητας
entity-reload-kind-lookup-failed = Αποτυχία ανάκτησης manifest για αναζήτηση kind κατά την επαναφόρτωση οντότητας
entity-reload-kind-missing = Δεν βρέθηκε kind στο manifest· η οντότητα δεν μπορεί να επαναφορτωθεί
entity-reload-manifest-state-update-failed = Αποτυχία ενημέρωσης manifest με τρέχουσα κατάσταση πριν την επαναφόρτωση· το τρέχον πρόσθετο διατηρήθηκε
entity-reload-skipped = Η επαναφόρτωση οντότητας παραλείφθηκε επειδή η πύλη επαναφόρτωσης είναι κλειστή
entity-reload-started = Η επαναφόρτωση οντότητας ξεκίνησε
entity-reload-state-persist-failed = Αποτυχία αποθήκευσης τρέχουσας κατάστασης πριν την επαναφόρτωση· το τρέχον πρόσθετο διατηρήθηκε
entity-reload-state-produced-failed = Αποτυχία αποθήκευσης κατάστασης που προέκυψε από επαναφόρτωση
entity-reloaded-manifest-update-failed = Αποτυχία ενημέρωσης επαναφορτωμένης οντότητας στο manifest
entity-reloaded-manifest-updated = Η επαναφορτωμένη οντότητα ενημερώθηκε στο manifest
inbox-message-rejected = Μήνυμα εισερχομένων απορρίφθηκε
ma-create-entity-already-exists = ma_create_entity: η οντότητα υπάρχει ήδη· η τρέχουσα οντότητα διατηρήθηκε
ma-create-entity-invalid-behaviour = ma_create_entity: μη έγκυρη αναφορά συμπεριφοράς· παραλείφθηκε
ma-create-entity-kind-missing = ma_create_entity: λείπει το kind από το μητρώο· παραλείφθηκε
manifest-pin-update-failed = Αποτυχία pin_update manifest
plugin-envelope-build-failed = Φάκελος πρόσθετου: αποτυχία κατασκευής μηνύματος· παραλείφθηκε
plugin-envelope-create-requests-ignored = Φάκελος πρόσθετου: αιτήματα δημιουργίας αγνοούνται χωρίς πλαίσιο παρενεργειών
plugin-envelope-local-dispatch-failed = Φάκελος πρόσθετου: αποτυχία τοπικής αποστολής
plugin-envelope-local-dispatch-finish = Φάκελος πρόσθετου: τοπική αποστολή ολοκληρώθηκε
plugin-envelope-local-dispatch-start = Φάκελος πρόσθετου: τοπική αποστολή ξεκίνησε
plugin-envelope-local-gate-closed = Φάκελος πρόσθετου: πύλη τοπικής αποστολής κλειστή
plugin-envelope-local-recipient-unknown = Φάκελος πρόσθετου: άγνωστος τοπικός παραλήπτης· παραλείφθηκε
plugin-envelope-local-timeout = Φάκελος πρόσθετου: τοπική αποστολή έληξε
plugin-envelope-recipient-invalid = Φάκελος πρόσθετου: μη έγκυρο DID παραλήπτη· παραλείφθηκε
plugin-envelope-remote-limit = Φάκελος πρόσθετου: ανώτατο όριο απομακρυσμένης παράδοσης επιτεύχθηκε· φάκελος απορρίφθηκε
plugin-outbox-congested = Εξερχόμενη θυρίδα πρόσθετου υπερφορτωμένη· φάκελοι ενδέχεται να απορριφθούν εάν ο δίαυλος γεμίσει
plugin-outbox-drain-limit = Προϋπολογισμός εκκένωσης εξερχόμενης θυρίδας πρόσθετου εξαντλήθηκε· εναπομένοντες φάκελοι αναβλήθηκαν
schedule-dispatch-firing = Προγραμματισμένη αποστολή σε εξέλιξη
schedule-entity-not-found = Προγραμματισμένη αποστολή: οντότητα δεν βρέθηκε
schedule-random-chain-stopped = Τυχαία προγραμματισμένη αλυσίδα σταμάτησε: αντικαταστάθηκε από νεότερο ορισμό
schedule-random-create-failed = Αποτυχία δημιουργίας επόμενης τυχαίας εργασίας
schedule-random-reschedule-failed = Αποτυχία επαναπρογραμματισμού τυχαίας εργασίας
schedule-stale-dispatch-skipped = Προγραμματισμένη αποστολή παραλείφθηκε: ξεπερασμένο πρόγραμμα
scheduled-dispatch-error = Σφάλμα σε προγραμματισμένη αποστολή
scheduled-dispatch-manifest-writer-unavailable = Προγραμματισμένη αποστολή: ο εγγραφέας manifest δεν είναι έτοιμος· η κατάσταση οντότητας αναμένει

runtime-root-published = Η ρίζα του runtime δημοσιεύτηκε στο IPNS
runtime-root-publish-failed = Αποτυχία δημοσίευσης της ρίζας του runtime στο IPNS
runtime-root-publish-timeout = Η δημοσίευση της ρίζας του runtime στο IPNS έληξε
root-cid-persist-failed = Αποτυχία αποθήκευσης root_cid στο config
