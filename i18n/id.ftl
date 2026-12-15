# ma-runtime – Bahasa Indonesia
lang-name = Bahasa Indonesia

own-did-published = Dokumen DID sendiri telah diterbitkan ke IPNS
own-did-publish-failed = Gagal menerbitkan dokumen DID sendiri
own-did-publish-timeout = Penerbitan dokumen DID sendiri melewati batas waktu setelah 2 menit
started = ma runtime dimulai
shutdown-requested = Permintaan matikan diterima
closing-endpoint = Menutup iroh endpoint...
shutdown-complete = Matikan selesai
status-listening = Server status sedang mendengarkan
ipfs-message-rejected = Pesan IPFS ditolak
ctrlc-handler-failed = Penangan Ctrl-C gagal
node-connected = Node terhubung ke protokol
received-encrypted-ma-msg = Pesan ma terenkripsi diterima di /ma/ipfs/0.0.1
ping-received = :ping diterima, mengirim :pong
did-publish-request-received = Permintaan penerbitan dokumen DID diterima
document-published = Dokumen diterbitkan
did-publish-cid-reply-sent = Balasan CID untuk penerbitan DID dikirim
did-publish-resolve-failed = Gagal menyelesaikan pengirim untuk pengiriman balasan ipfs-publish
ipfs-store-request-received = Permintaan penyimpanan IPFS diterima
ipfs-stored = Konten disimpan di IPFS
ipfs-store-cid-reply-sent = Balasan CID dikirim
ipfs-store-resolve-failed = Gagal menyelesaikan pengirim untuk pengiriman balasan ipfs-store

# Pengiriman entitas
bootstrap-complete = Bootstrap selesai
entity-loaded = Plugin entitas dimuat
entity-load-failed = Gagal memuat plugin entitas
root-list-entities = #root: daftar entitas
entity-created = Entitas dibuat
entity-reloaded = Plugin entitas dimuat ulang
entity-deleted = Entitas dihapus
entity-states-saving = Menyimpan status entitas ke IPFS
entity-state-saving = Menyimpan status entitas
entity-state-saved = Status entitas disimpan
entity-state-empty = Plugin mengembalikan status kosong, lewati penyimpanan
entity-states-saved = Status entitas disimpan

# Pertama kali / inisialisasi otomatis

# Kepemilikan
runtime-claimed = Runtime terdaftar.

# Elemen root yang dilindungi
refuse-delete-root = Menolak keras untuk menghapus elemen root yang diperlukan
runtime-claim-persisted = Pemilik ditulis ke konfigurasi.


# Namespace creation (:create)
crud-message-received = Pesan CRUD diterima
crud-acl-updated = ACL transport root diperbarui

# CRUD validation errors
cidv1-required = nilai harus berupa CIDv1 mentah (dimulai dengan 'b'; CIDv0 'Qm…' tidak diterima)
config-key-protected = kunci config '%key%' dilindungi
config-key-no-delete = kunci config daemon '%key%' tidak dapat dihapus
config-key-not-manifest = kunci config '%key%' bukan kunci manifest config yang dikenal
wrong-crud-protocol = protokol CRUD salah: %type%
entity-name-invalid = nama entity harus berupa UTF-8 yang dapat dicetak
reserved-entity-name = nama entity '%name%' sudah dicadangkan
genesis-kind-owner-only = Hanya pemilik runtime yang boleh membuat entity berjenis genesis
routing-prefix-invalid = Prefiks perutean tidak valid; gunakan string tidak kosong tanpa '#', '/' atau spasi

# IPv6 config
ipv6-enabled = IPv6 diaktifkan — mengikat IPv4 maupun IPv6
ipv6-disabled = IPv6 dinonaktifkan — hanya IPv4 yang diikat (restart diperlukan untuk mengaktifkan kembali)
ipv6-enable-restart-required = Tersimpan. Restart diperlukan agar perubahan ini berlaku.
ipv6-enable-unchanged = ipv6_enable sudah diatur ke nilai tersebut — tidak ada perubahan.

boot-default-root-config-populate-failed = Gagal mengisi konfigurasi root default
boot-default-root-config-populated = Konfigurasi root default telah diisi
boot-entity-load-processed = Plugin entitas telah dimuat
boot-group-load-failed = Gagal memuat grup saat boot
boot-group-loaded-into-cache = Grup dimuat ke dalam cache
boot-kinds-overlay-applied = Overlay Kinds telah diterapkan
boot-kinds-overlay-no-change = Overlay Kinds tidak mengubah manifest
boot-load-manifest-for-acl-cache-failed = Gagal memuat manifest untuk mengisi cache ACL
boot-minimal-manifest-bootstrapped = Manifest minimal telah di-bootstrap
boot-minimal-manifest-not-found = Runtime root CID tidak ditemukan di IPNS; mem-bootstrap manifest minimal
boot-no-root-entity = Tidak ada entitas root yang terdaftar untuk konfigurasi root default
boot-reconciled-owners-manifest-failed = Gagal merekonsiliasi pemilik di manifest saat boot
boot-reconciled-owners-persist-failed = Gagal menyimpan pemilik yang direkonsiliasi ke config.yaml
boot-reconciled-owners-published = Pemilik dari config.yaml/--owner direkonsiliasi ke manifest saat boot
boot-root-acl-load-cache-failed = Gagal memuat ACL root saat boot
boot-root-acl-load-failed = Gagal memuat ACL root dari manifest
boot-root-acl-loaded-from-manifest = ACL transport root dimuat dari manifest
boot-root-acl-loaded-into-cache = ACL root dimuat ke dalam cache
bootstrap-acl-published = Node ACL telah dipublikasikan
bootstrap-endpoint-close-stuck = Endpoint masih diblokir oleh tugas yang berjalan setelah 10 detik; memaksa penutupan
bootstrap-endpoint-close-timeout = Penutupan endpoint habis waktu setelah 5 detik; memaksa penghentian
bootstrap-entity-lifecycle-update-failed = Gagal menulis siklus hidup entitas yang diperbarui ke IPFS
bootstrap-entity-lifecycle-updated = Siklus hidup entitas diperbarui di IPFS
bootstrap-entity-node-shutdown-updated = Node entitas diperbarui saat shutdown
bootstrap-entity-published = Node entitas telah dipublikasikan
bootstrap-entity-registering-prepublished = Mendaftarkan entitas yang sudah dipublikasikan sebelumnya
bootstrap-entity-registry-fetch-failed = Gagal mengambil node entitas
bootstrap-entity-registry-kind-extends-failed = Gagal menyelesaikan rantai ekstensi Kind
bootstrap-entity-registry-kind-fetch-failed = Gagal mengambil node Kind
bootstrap-entity-registry-kind-missing = Kind tidak ditemukan di manifest; entitas dilewati
bootstrap-entity-registry-not-in-manifest = Entitas ada di registry tetapi tidak di manifest; dilewati
bootstrap-entity-state-save-failed = Gagal menyimpan status entitas
bootstrap-entity-state-shutdown-aborted = Shutdown dibatalkan; runtime tetap aktif untuk menyimpan status pada shutdown berikutnya
bootstrap-entity-state-update-fetch-failed = Gagal mengambil node entitas untuk pembaruan status
bootstrap-envelope-delivery-failed = Pengiriman plugin envelope gagal; envelope dihapus
bootstrap-envelope-open-failed = Plugin envelope: gagal membuka mailbox keluar; envelope dihapus
bootstrap-group-published = Node grup telah dipublikasikan
bootstrap-kind-published = Node Kind telah dipublikasikan
bootstrap-kind-registry-extends-failed = Gagal menyelesaikan rantai ekstensi Kind untuk registry
bootstrap-kind-registry-fetch-log-failed = Gagal mengambil node Kind untuk registry
bootstrap-kind-registry-hydrated = Registry Kinds telah diisi dari manifest
bootstrap-kinds-overlay-pin-update-failed = pin/update gagal setelah overlay Kinds
bootstrap-kinds-overlay-published = Manifest runtime dipublikasikan setelah overlay Kinds
bootstrap-kinds-tree-published = Pohon Kinds runtime telah dipublikasikan
bootstrap-lifecycle-manifest-pin-update-failed = pin/update gagal setelah persistensi siklus hidup
bootstrap-lifecycle-manifest-publish-failed = Gagal mempublikasikan manifest setelah transisi siklus hidup
bootstrap-lifecycle-manifest-published = Manifest yang diperbarui dipublikasikan setelah transisi siklus hidup
bootstrap-manifest-fetch-failed = Gagal mengambil manifest runtime
bootstrap-minimal-manifest-failed = Gagal mem-bootstrap manifest minimal
bootstrap-remote-root-pin-confirmed = Penandaan remote root dikonfirmasi
bootstrap-remote-root-pin-misconfigured = Penandaan remote root dikonfigurasi dengan salah
bootstrap-root-acl-published = ACL transport root telah dipublikasikan
bootstrap-root-cid-shutdown-persist-failed = Gagal menyimpan root_cid saat shutdown
bootstrap-root-cid-shutdown-publish-failed = Gagal mempublikasikan runtime_ipns saat shutdown
bootstrap-root-cid-shutdown-publish-succeeded = Publikasi runtime_ipns berhasil saat shutdown
bootstrap-root-cid-shutdown-publish-timeout = Publikasi runtime_ipns habis waktu saat shutdown
bootstrap-root-pin-replacement-failed = Melanjutkan setelah kegagalan penggantian pin remote root
bootstrap-root-pin-update-failed = pin/update gagal setelah bootstrap
bootstrap-runtime-manifest-published = Manifest root runtime telah dipublikasikan
crud-message-rejected = Pesan CRUD ditolak
entity-reload-current-node-load-failed = Gagal mengambil node entitas saat ini sebelum reload; plugin saat ini dipertahankan
entity-reload-failed = Reload entitas gagal; dinonaktifkan sampai reload berikutnya
entity-reload-kind-extends-failed = Gagal menyelesaikan rantai ekstensi Kind selama reload entitas
entity-reload-kind-fetch-failed = Gagal mengambil node Kind selama reload entitas
entity-reload-kind-lookup-failed = Gagal mengambil manifest untuk pencarian Kind selama reload entitas
entity-reload-kind-missing = Kind tidak ditemukan di manifest; entitas tidak dapat di-reload
entity-reload-manifest-state-update-failed = Gagal memperbarui manifest dengan status saat ini sebelum reload; plugin saat ini dipertahankan
entity-reload-skipped = Reload entitas dilewati karena reload gate tertutup
entity-reload-started = Reload entitas dimulai
entity-reload-state-persist-failed = Gagal menyimpan status saat ini sebelum reload; plugin saat ini dipertahankan
entity-reload-state-produced-failed = Gagal menyimpan status yang dihasilkan selama reload
entity-reloaded-manifest-update-failed = Gagal memperbarui entitas yang di-reload di manifest
entity-reloaded-manifest-updated = Entitas yang di-reload diperbarui di manifest
inbox-message-rejected = Pesan inbox ditolak
ma-create-entity-already-exists = ma_create_entity: entitas sudah ada; entitas saat ini dipertahankan
ma-create-entity-invalid-behaviour = ma_create_entity: referensi behaviour tidak valid; dilewati
ma-create-entity-kind-missing = ma_create_entity: Kind tidak ada di registry; dilewati
manifest-pin-update-failed = pin_update manifest gagal
plugin-envelope-build-failed = Plugin envelope: gagal membangun pesan; dilewati
plugin-envelope-create-requests-ignored = Plugin envelope: permintaan pembuatan tanpa konteks side-effect diabaikan
plugin-envelope-local-dispatch-failed = Plugin envelope: dispatch lokal gagal
plugin-envelope-local-dispatch-finish = Plugin envelope: dispatch lokal selesai
plugin-envelope-local-dispatch-start = Plugin envelope: dispatch lokal dimulai
plugin-envelope-local-gate-closed = Plugin envelope: gate dispatch lokal tertutup
plugin-envelope-local-recipient-unknown = Plugin envelope: penerima lokal tidak dikenal; dilewati
plugin-envelope-local-timeout = Plugin envelope: dispatch lokal habis waktu
plugin-envelope-recipient-invalid = Plugin envelope: DID penerima tidak valid; dilewati
plugin-envelope-remote-limit = Plugin envelope: batas pengiriman jarak jauh tercapai; envelope dibuang
plugin-outbox-congested = Plugin outbox padat; envelope mungkin dibuang jika channel penuh
plugin-outbox-drain-limit = Anggaran pengosongan plugin outbox habis; envelope yang tersisa ditunda
schedule-dispatch-firing = Dispatch terjadwal sedang berjalan
schedule-entity-not-found = Dispatch terjadwal: entitas tidak ditemukan
schedule-random-chain-stopped = Rantai jadwal acak berhenti: digantikan oleh definisi baru
schedule-random-create-failed = Gagal membuat tugas acak berikutnya
schedule-random-reschedule-failed = Gagal menjadwalkan ulang tugas acak
schedule-stale-dispatch-skipped = Dispatch terjadwal dilewati: jadwal usang
scheduled-dispatch-error = Kesalahan dalam dispatch terjadwal
scheduled-dispatch-manifest-writer-unavailable = Dispatch terjadwal: penulis manifest tidak tersedia; status entitas menunggu

runtime-root-published = Root runtime dipublikasikan ke IPNS
runtime-root-publish-failed = Gagal mempublikasikan root runtime ke IPNS
runtime-root-publish-timeout = Publikasi root runtime ke IPNS habis waktu
root-cid-persist-failed = Gagal menyimpan root_cid ke config
