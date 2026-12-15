# ma-runtime – Türkçe
lang-name = Türkçe

own-did-published = Kendi DID belgesi IPNS'e yayınlandı
own-did-publish-failed = Kendi DID belgesi yayınlanamadı
own-did-publish-timeout = Kendi DID belgesinin yayınlanması 2 dakika sonra zaman aşımına uğradı
started = ma runtime başlatıldı
shutdown-requested = Kapatma istendi
closing-endpoint = iroh uç noktası kapatılıyor...
shutdown-complete = Kapatma tamamlandı
status-listening = Durum sunucusu dinliyor
ipfs-message-rejected = IPFS mesajı reddedildi
ctrlc-handler-failed = Ctrl-C işleyicisi başarısız oldu
node-connected = Düğüm protokole bağlandı
received-encrypted-ma-msg = /ma/ipfs/0.0.1 üzerinde şifreli ma mesajı alındı
ping-received = :ping alındı, :pong gönderiliyor
did-publish-request-received = DID belgesi yayınlama isteği alındı
document-published = Belge yayınlandı
did-publish-cid-reply-sent = DID yayınlama için CID yanıtı gönderildi
did-publish-resolve-failed = ipfs-publish yanıtı teslimi için gönderici çözümlenemedi
ipfs-store-request-received = IPFS depolama isteği alındı
ipfs-stored = İçerik IPFS'e depolandı
ipfs-store-cid-reply-sent = CID yanıtı gönderildi
ipfs-store-resolve-failed = ipfs-store yanıtı teslimi için gönderici çözümlenemedi

# Varlık gönderimi
bootstrap-complete = Bootstrap tamamlandı
entity-loaded = Varlık eklentisi yüklendi
entity-load-failed = Varlık eklentisi yüklenemedi
root-list-entities = #root: varlıkları listele
entity-created = Varlık oluşturuldu
entity-reloaded = Varlık eklentisi yeniden yüklendi
entity-deleted = Varlık silindi
entity-states-saving = Varlık durumları IPFS'e kaydediliyor
entity-state-saving = Varlık durumu kaydediliyor
entity-state-saved = Varlık durumu kaydedildi
entity-state-empty = Eklenti boş durum döndürdü, kaydetme atlandı
entity-states-saved = Varlık durumları kaydedildi

# İlk başlatma / otomatik başlatma

# Sahiplik
runtime-claimed = Runtime kaydedildi.

# Korunan kök öğeler
refuse-delete-root = Gerekli kök öğeyi silmeyi kesinlikle reddediyorum
runtime-claim-persisted = Sahip yapılandırmaya yazıldı.


# Namespace creation (:create)
crud-message-received = CRUD mesajı alındı
crud-acl-updated = Kök taşıma ACL'si güncellendi

# CRUD validation errors
cidv1-required = değer ham bir CIDv1 olmalıdır ('b' ile başlar; CIDv0 'Qm…' kabul edilmez)
config-key-protected = config anahtarı '%key%' korunmaktadır
config-key-no-delete = daemon config anahtarı '%key%' silinemez
config-key-not-manifest = config anahtarı '%key%' bilinen bir manifest config anahtarı değil
wrong-crud-protocol = yanlış CRUD protokolü: %type%
entity-name-invalid = entity adı yazdırılabilir UTF-8 olmalıdır
reserved-entity-name = entity adı '%name%' ayrılmıştır
genesis-kind-owner-only = Yalnızca runtime sahibi genesis türünde bir entity oluşturabilir
routing-prefix-invalid = Yönlendirme öneki geçersiz; '#', '/' veya boşluk içermeyen boş olmayan bir dize kullanın

# IPv6 config
ipv6-enabled = IPv6 etkin — hem IPv4 hem de IPv6 üzerinde dinleniyor
ipv6-disabled = IPv6 devre dışı bırakıldı — yalnızca IPv4 bağlanıyor (yeniden etkinleştirmek için restart gerekiyor)
ipv6-enable-restart-required = Kaydedildi. Bu değişikliğin geçerli olması için restart gerekiyor.
ipv6-enable-unchanged = ipv6_enable zaten bu değere ayarlanmış — değişiklik yok.

boot-default-root-config-populate-failed = Varsayılan kök yapılandırması doldurulamadı
boot-default-root-config-populated = Varsayılan kök yapılandırması dolduruldu
boot-entity-load-processed = Varlık eklentileri yüklendi
boot-group-load-failed = Başlatma sırasında grup yükleme başarısız oldu
boot-group-loaded-into-cache = Grup önbelleğe yüklendi
boot-kinds-overlay-applied = Kinds katmanı uygulandı
boot-kinds-overlay-no-change = Kinds katmanı manifest dosyasını değiştirmedi
boot-load-manifest-for-acl-cache-failed = ACL önbelleğini doldurmak için manifest yüklenemedi
boot-minimal-manifest-bootstrapped = Minimal manifest başlatıldı
boot-minimal-manifest-not-found = IPNS içinde çalışma zamanı kök CID bulunamadı; minimal manifest başlatılıyor
boot-no-root-entity = Varsayılan kök yapılandırması için kayıtlı kök varlık yok
boot-reconciled-owners-manifest-failed = Başlatma sırasında manifest içindeki sahiplerin uzlaştırılması başarısız oldu
boot-reconciled-owners-persist-failed = Uzlaştırılmış sahiplerin config.yaml dosyasına kaydedilmesi başarısız oldu
boot-reconciled-owners-published = Başlatma sırasında config.yaml/--owner kaynağından manifest dosyasına sahipler uzlaştırıldı
boot-root-acl-load-cache-failed = Başlatma sırasında kök ACL yüklenemedi
boot-root-acl-load-failed = Kök ACL manifest dosyasından yüklenemedi
boot-root-acl-loaded-from-manifest = Kök aktarım ACL manifest dosyasından yüklendi
boot-root-acl-loaded-into-cache = Kök ACL önbelleğe yüklendi
bootstrap-acl-published = ACL düğümü yayınlandı
bootstrap-endpoint-close-stuck = Uç nokta 10 saniye sonra hâlâ devam eden görevler tarafından tutuluyor; zorla kapatılıyor
bootstrap-endpoint-close-timeout = Uç nokta kapatma 5 saniye sonra zaman aşımına uğradı; zorla sonlandırılıyor
bootstrap-entity-lifecycle-update-failed = Varlığın güncellenmiş yaşam döngüsü IPFS'e yazılamadı
bootstrap-entity-lifecycle-updated = Varlık yaşam döngüsü IPFS'te güncellendi
bootstrap-entity-node-shutdown-updated = Varlık düğümü kapatma sırasında güncellendi
bootstrap-entity-published = Varlık düğümü yayınlandı
bootstrap-entity-registering-prepublished = Önceden yayınlanmış varlık kaydediliyor
bootstrap-entity-registry-fetch-failed = Varlık düğümü getirilemedi
bootstrap-entity-registry-kind-extends-failed = Kinds uzantı zinciri çözümlenemedi
bootstrap-entity-registry-kind-fetch-failed = Kinds düğümü getirilemedi
bootstrap-entity-registry-kind-missing = Kind manifest dosyasında bulunamadı; varlık atlandı
bootstrap-entity-registry-not-in-manifest = Varlık kayıt defterinde var ama manifest dosyasında yok; atlandı
bootstrap-entity-state-save-failed = Varlık durumları kaydedilemedi
bootstrap-entity-state-shutdown-aborted = Kapatma iptal edildi; çalışma zamanı bir sonraki kapatmada durumu kaydetmek için etkin kalıyor
bootstrap-entity-state-update-fetch-failed = Durum güncellemesi için varlık düğümü getirilemedi
bootstrap-envelope-delivery-failed = Eklenti zarfı teslimi başarısız oldu; zarf atıldı
bootstrap-envelope-open-failed = Eklenti zarfı: giden posta kutusu açılamadı; zarf atıldı
bootstrap-group-published = Grup düğümü yayınlandı
bootstrap-kind-published = Kind düğümü yayınlandı
bootstrap-kind-registry-extends-failed = Kinds uzantı zinciri kayıt defteri için çözümlenemedi
bootstrap-kind-registry-fetch-log-failed = Kayıt defteri için kinds düğümü getirilemedi
bootstrap-kind-registry-hydrated = Kinds kayıt defteri manifest dosyasından dolduruldu
bootstrap-kinds-overlay-pin-update-failed = Kinds katmanının ardından sabitleme/güncelleme başarısız oldu
bootstrap-kinds-overlay-published = Çalışma zamanı manifest dosyası kinds katmanının ardından yayınlandı
bootstrap-kinds-tree-published = Çalışma zamanı kinds ağacı yayınlandı
bootstrap-lifecycle-manifest-pin-update-failed = Yaşam döngüsü kalıcılığından sonra sabitleme/güncelleme başarısız oldu
bootstrap-lifecycle-manifest-publish-failed = Yaşam döngüsü geçişlerinin ardından manifest yayınlanamadı
bootstrap-lifecycle-manifest-published = Yaşam döngüsü geçişlerinin ardından güncellenmiş manifest yayınlandı
bootstrap-manifest-fetch-failed = Çalışma zamanı manifest dosyası getirilemedi
bootstrap-minimal-manifest-failed = Minimal manifest başlatılamadı
bootstrap-remote-root-pin-confirmed = Uzak kök sabitleme onaylandı
bootstrap-remote-root-pin-misconfigured = Uzak kök sabitleme yanlış yapılandırılmış
bootstrap-root-acl-published = Kök aktarım ACL yayınlandı
bootstrap-root-cid-shutdown-persist-failed = Kapatma sırasında root_cid kaydedilemedi
bootstrap-root-cid-shutdown-publish-failed = Kapatma sırasında runtime_ipns yayınlanamadı
bootstrap-root-cid-shutdown-publish-succeeded = Kapatma sırasında runtime_ipns yayınlama başarılı
bootstrap-root-cid-shutdown-publish-timeout = Kapatma sırasında runtime_ipns yayınlama zaman aşımına uğradı
bootstrap-root-pin-replacement-failed = Uzak kök sabitleme değiştirme hatası sonrası devam ediliyor
bootstrap-root-pin-update-failed = Başlatmanın ardından sabitleme/güncelleme başarısız oldu
bootstrap-runtime-manifest-published = Çalışma zamanı kök manifestosu yayınlandı
crud-message-rejected = CRUD mesajı reddedildi
entity-reload-current-node-load-failed = Yeniden yüklemeden önce mevcut varlık düğümü getirilemedi; mevcut eklenti korundu
entity-reload-failed = Varlık yeniden yükleme başarısız oldu; bir sonraki yeniden yüklemeye kadar devre dışı
entity-reload-kind-extends-failed = Varlık yeniden yükleme sırasında kinds uzantı zinciri çözümlenemedi
entity-reload-kind-fetch-failed = Varlık yeniden yükleme sırasında kinds düğümü getirilemedi
entity-reload-kind-lookup-failed = Varlık yeniden yükleme sırasında kinds araması için manifest getirilemedi
entity-reload-kind-missing = Kind manifest dosyasında bulunamadı; varlık yeniden yüklenemiyor
entity-reload-manifest-state-update-failed = Yeniden yüklemeden önce manifest mevcut durumla güncellenemedi; mevcut eklenti korundu
entity-reload-skipped = Yeniden yükleme kapısı kapalı olduğundan varlık yeniden yükleme atlandı
entity-reload-started = Varlık yeniden yükleme başladı
entity-reload-state-persist-failed = Yeniden yüklemeden önce mevcut durum kaydedilemedi; mevcut eklenti korundu
entity-reload-state-produced-failed = Yeniden yükleme sırasında üretilen durum kaydedilemedi
entity-reloaded-manifest-update-failed = Yeniden yüklenen varlık manifest dosyasında güncellenemedi
entity-reloaded-manifest-updated = Yeniden yüklenen varlık manifest dosyasında güncellendi
inbox-message-rejected = Gelen kutusu mesajı reddedildi
ma-create-entity-already-exists = ma_create_entity: varlık zaten var; mevcut varlık korundu
ma-create-entity-invalid-behaviour = ma_create_entity: geçersiz davranış referansı; atlandı
ma-create-entity-kind-missing = ma_create_entity: kind kayıt defterinde eksik; atlandı
manifest-pin-update-failed = Manifest pin_update başarısız oldu
plugin-envelope-build-failed = Eklenti zarfı: mesaj oluşturma başarısız oldu; atlandı
plugin-envelope-create-requests-ignored = Eklenti zarfı: yan etki bağlamı olmadan oluşturma istekleri göz ardı edildi
plugin-envelope-local-dispatch-failed = Eklenti zarfı: yerel gönderim başarısız oldu
plugin-envelope-local-dispatch-finish = Eklenti zarfı: yerel gönderim tamamlandı
plugin-envelope-local-dispatch-start = Eklenti zarfı: yerel gönderim başladı
plugin-envelope-local-gate-closed = Eklenti zarfı: yerel gönderim kapısı kapalı
plugin-envelope-local-recipient-unknown = Eklenti zarfı: bilinmeyen yerel alıcı; atlandı
plugin-envelope-local-timeout = Eklenti zarfı: yerel gönderim zaman aşımına uğradı
plugin-envelope-recipient-invalid = Eklenti zarfı: geçersiz alıcı DID; atlandı
plugin-envelope-remote-limit = Eklenti zarfı: uzak teslimat sınırına ulaşıldı; zarf atıldı
plugin-outbox-congested = Eklenti giden kutusu tıkandı; kanal dolduğunda zarflar atılabilir
plugin-outbox-drain-limit = Eklenti giden kutusu boşaltma bütçesi tükendi; kalan zarflar ertelendi
schedule-dispatch-firing = Zamanlı gönderim devam ediyor
schedule-entity-not-found = Zamanlı gönderim: varlık bulunamadı
schedule-random-chain-stopped = Rastgele zamanlı zincir durduruldu: daha yeni bir tanımla değiştirildi
schedule-random-create-failed = Sonraki rastgele görev oluşturulamadı
schedule-random-reschedule-failed = Rastgele görev yeniden zamanlanamadı
schedule-stale-dispatch-skipped = Zamanlı gönderim atlandı: eski zamanlama
scheduled-dispatch-error = Zamanlı gönderimde hata
scheduled-dispatch-manifest-writer-unavailable = Zamanlı gönderim: manifest yazıcısı hazır değil; varlık durumu bekliyor

runtime-root-published = Runtime kökü IPNS'e yayınlandı
runtime-root-publish-failed = Runtime kökü IPNS'e yayınlanamadı
runtime-root-publish-timeout = Runtime kökü IPNS yayınlama zaman aşımına uğradı
root-cid-persist-failed = root_cid config'e kaydedilemedi
