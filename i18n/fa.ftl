# ma-runtime – فارسی
lang-name = فارسی

own-did-published = سند DID خود runtime در IPNS منتشر شد
own-did-publish-failed = انتشار سند DID خود runtime ناموفق بود
own-did-publish-timeout = مهلت انتشار سند DID خود runtime پس از ۲ دقیقه پایان یافت
started = زمان اجرای ma آغاز شد
shutdown-requested = درخواست خاموشی دریافت شد
closing-endpoint = در حال بستن نقطه پایانی iroh...
shutdown-complete = خاموشی کامل شد
status-listening = سرور وضعیت در حال گوش دادن است
crud-message-received = پیام CRUD دریافت شد
crud-acl-updated = ACL انتقال ریشه به‌روزرسانی شد
ipfs-message-rejected = پیام IPFS رد شد
ctrlc-handler-failed = مدیریت‌کننده Ctrl-C ناموفق بود
node-connected = گره به پروتکل وصل شد
received-encrypted-ma-msg = پیام رمزگذاری‌شده ma-msg روی /ma/ipfs/0.0.1 دریافت شد
ping-received = :ping دریافت شد؛ در حال فرستادن :pong
did-publish-request-received = درخواست انتشار سند DID دریافت شد
document-published = سند منتشر شد
did-publish-cid-reply-sent = پاسخ CID برای انتشار DID فرستاده شد
did-publish-resolve-failed = حل فرستنده برای رساندن پاسخ ipfs-publish ناموفق بود
ipfs-store-request-received = درخواست ذخیره‌سازی IPFS دریافت شد
ipfs-stored = محتوا در IPFS ذخیره شد
ipfs-store-cid-reply-sent = پاسخ CID فرستاده شد
ipfs-store-resolve-failed = حل فرستنده برای رساندن پاسخ ipfs-store ناموفق بود

# Entity dispatch
bootstrap-complete = Bootstrap کامل شد
entity-loaded = افزونه موجودیت بارگذاری شد
entity-load-failed = بارگذاری افزونه موجودیت ناموفق بود
root-list-entities = #root: فهرست موجودیت‌ها
entity-created = موجودیت ایجاد شد
entity-reloaded = افزونه موجودیت دوباره بارگذاری شد
entity-deleted = موجودیت حذف شد
entity-states-saving = در حال ذخیره حالت‌های موجودیت‌ها در IPFS
entity-state-saving = در حال ذخیره حالت موجودیت
entity-state-saved = حالت موجودیت ذخیره شد
entity-state-empty = افزونه حالت خالی برگرداند؛ ذخیره‌سازی رد می‌شود
entity-states-saved = حالت‌های موجودیت‌ها ذخیره شدند

# First-run auto-init

# Ownership / claim
runtime-claimed = runtime مطالبه شد.

# Protected root elements
refuse-delete-root = با قاطعیت از حذف عنصر ریشه ضروری خودداری می‌شود
runtime-claim-persisted = مالک در پیکربندی نوشته شد.

# Namespace creation (:create)

# CRUD validation errors
cidv1-required = مقدار باید CIDv1 خام باشد (با 'b' آغاز شود؛ CIDv0 با 'Qm…' پذیرفته نیست)
config-key-protected = کلید config با نام '%key%' محافظت‌شده است
config-key-no-delete = کلید config مربوط به daemon با نام '%key%' حذف‌شدنی نیست
config-key-not-manifest = کلید config با نام '%key%' یک کلید manifest config شناخته‌شده نیست
wrong-crud-protocol = پروتکل CRUD نادرست است: %type%
entity-name-invalid = نام موجودیت باید UTF-8 قابل چاپ باشد
reserved-entity-name = نام موجودیت '%name%' رزرو شده است
genesis-kind-owner-only = فقط مالک runtime می‌تواند موجودیتی از kind پیدایشی بسازد
routing-prefix-invalid = پیشوند مسیریابی نامعتبر است؛ از رشته‌ای غیرخالی بدون '#'، '/' یا فاصله استفاده کنید

# IPv6 config
ipv6-enabled = IPv6 فعال شد — اتصال هم به IPv4 و هم IPv6 انجام می‌شود
ipv6-disabled = IPv6 غیرفعال شد — فقط IPv4 متصل می‌شود (برای فعال‌سازی دوباره، راه‌اندازی مجدد لازم است)
ipv6-enable-restart-required = ذخیره شد. برای اثر کردن این تغییر، راه‌اندازی مجدد لازم است.
ipv6-enable-unchanged = ipv6_enable از قبل روی همین مقدار تنظیم شده است — تغییری انجام نشد.

boot-default-root-config-populate-failed = پر کردن پیکربندی پیش‌فرض ریشه ناموفق بود
boot-default-root-config-populated = پیکربندی پیش‌فرض ریشه پر شد
boot-entity-load-processed = افزونه‌های موجودیت بارگذاری شدند
boot-group-load-failed = بارگذاری گروه در هنگام راه‌اندازی ناموفق بود
boot-group-loaded-into-cache = گروه در حافظه پنهان بارگذاری شد
boot-kinds-overlay-applied = لایه kinds اعمال شد
boot-kinds-overlay-no-change = لایه kinds تغییری در مانیفست ایجاد نکرد
boot-load-manifest-for-acl-cache-failed = بارگذاری مانیفست برای پر کردن حافظه پنهان ACL ناموفق بود
boot-minimal-manifest-bootstrapped = مانیفست حداقلی راه‌اندازی شد
boot-minimal-manifest-not-found = CID ریشه محیط اجرا در IPNS یافت نشد؛ مانیفست حداقلی راه‌اندازی می‌شود
boot-no-root-entity = هیچ موجودیت ریشه‌ای برای پیکربندی پیش‌فرض ریشه ثبت نشده است
boot-reconciled-owners-manifest-failed = تطبیق مالکان در مانیفست در هنگام راه‌اندازی ناموفق بود
boot-reconciled-owners-persist-failed = ذخیره مالکان تطبیق‌یافته در config.yaml ناموفق بود
boot-reconciled-owners-published = مالکان از config.yaml/--owner به مانیفست در هنگام راه‌اندازی تطبیق داده شدند
boot-root-acl-load-cache-failed = بارگذاری ACL ریشه در هنگام راه‌اندازی ناموفق بود
boot-root-acl-load-failed = بارگذاری ACL ریشه از مانیفست ناموفق بود
boot-root-acl-loaded-from-manifest = ACL انتقال ریشه از مانیفست بارگذاری شد
boot-root-acl-loaded-into-cache = ACL ریشه در حافظه پنهان بارگذاری شد
bootstrap-acl-published = گره ACL منتشر شد
bootstrap-endpoint-close-stuck = نقطه پایانی پس از ۱۰ ثانیه هنوز توسط وظایف در حال اجرا نگه داشته شده؛ بستن اجباری
bootstrap-endpoint-close-timeout = بستن نقطه پایانی پس از ۵ ثانیه به پایان رسید؛ خاتمه اجباری
bootstrap-entity-lifecycle-update-failed = نوشتن چرخه عمر به‌روز شده موجودیت در IPFS ناموفق بود
bootstrap-entity-lifecycle-updated = چرخه عمر موجودیت در IPFS به‌روز شد
bootstrap-entity-node-shutdown-updated = گره موجودیت هنگام خاموش شدن به‌روز شد
bootstrap-entity-published = گره موجودیت منتشر شد
bootstrap-entity-registering-prepublished = ثبت موجودیت از پیش منتشر شده
bootstrap-entity-registry-fetch-failed = دریافت گره موجودیت ناموفق بود
bootstrap-entity-registry-kind-extends-failed = تحلیل زنجیره توسعه‌های نوع ناموفق بود
bootstrap-entity-registry-kind-fetch-failed = دریافت گره نوع ناموفق بود
bootstrap-entity-registry-kind-missing = نوع در مانیفست یافت نشد؛ موجودیت نادیده گرفته شد
bootstrap-entity-registry-not-in-manifest = موجودیت در رجیستری هست اما در مانیفست نیست؛ نادیده گرفته شد
bootstrap-entity-state-save-failed = ذخیره وضعیت‌های موجودیت ناموفق بود
bootstrap-entity-state-shutdown-aborted = خاموش شدن لغو شد؛ محیط اجرا فعال می‌ماند تا در خاموش شدن بعدی وضعیت ذخیره شود
bootstrap-entity-state-update-fetch-failed = دریافت گره موجودیت برای به‌روزرسانی وضعیت ناموفق بود
bootstrap-envelope-delivery-failed = تحویل پاکت افزونه ناموفق بود؛ پاکت دور انداخته شد
bootstrap-envelope-open-failed = پاکت افزونه: باز کردن صندوق پستی خروجی ناموفق بود؛ پاکت دور انداخته شد
bootstrap-group-published = گره گروه منتشر شد
bootstrap-kind-published = گره نوع منتشر شد
bootstrap-kind-registry-extends-failed = تحلیل زنجیره توسعه‌های نوع برای رجیستری ناموفق بود
bootstrap-kind-registry-fetch-log-failed = دریافت گره نوع برای رجیستری ناموفق بود
bootstrap-kind-registry-hydrated = رجیستری kinds از مانیفست پر شد
bootstrap-kinds-overlay-pin-update-failed = پین/به‌روزرسانی پس از لایه kinds ناموفق بود
bootstrap-kinds-overlay-published = مانیفست محیط اجرا پس از لایه kinds منتشر شد
bootstrap-kinds-tree-published = درخت kinds محیط اجرا منتشر شد
bootstrap-lifecycle-manifest-pin-update-failed = پین/به‌روزرسانی پس از ذخیره چرخه عمر ناموفق بود
bootstrap-lifecycle-manifest-publish-failed = انتشار مانیفست پس از انتقال‌های چرخه عمر ناموفق بود
bootstrap-lifecycle-manifest-published = مانیفست به‌روز شده پس از انتقال‌های چرخه عمر منتشر شد
bootstrap-manifest-fetch-failed = دریافت مانیفست محیط اجرا ناموفق بود
bootstrap-minimal-manifest-failed = راه‌اندازی مانیفست حداقلی ناموفق بود
bootstrap-remote-root-pin-confirmed = پین ریشه راه دور تأیید شد
bootstrap-remote-root-pin-misconfigured = پین ریشه راه دور به اشتباه پیکربندی شده است
bootstrap-root-acl-published = ACL انتقال ریشه منتشر شد
bootstrap-root-cid-shutdown-persist-failed = ذخیره root_cid هنگام خاموش شدن ناموفق بود
bootstrap-root-cid-shutdown-publish-failed = انتشار runtime_ipns هنگام خاموش شدن ناموفق بود
bootstrap-root-cid-shutdown-publish-succeeded = انتشار runtime_ipns هنگام خاموش شدن موفق بود
bootstrap-root-cid-shutdown-publish-timeout = انتشار runtime_ipns هنگام خاموش شدن به پایان رسید
bootstrap-root-pin-replacement-failed = ادامه پس از خطای جایگزینی پین ریشه راه دور
bootstrap-root-pin-update-failed = پین/به‌روزرسانی پس از راه‌اندازی ناموفق بود
bootstrap-runtime-manifest-published = مانیفست ریشه محیط اجرا منتشر شد
crud-message-rejected = پیام CRUD رد شد
entity-reload-current-node-load-failed = دریافت گره موجودیت کنونی قبل از بارگذاری مجدد ناموفق بود؛ افزونه کنونی حفظ شد
entity-reload-failed = بارگذاری مجدد موجودیت ناموفق بود؛ تا بارگذاری مجدد بعدی غیرفعال است
entity-reload-kind-extends-failed = تحلیل زنجیره توسعه‌های نوع هنگام بارگذاری مجدد موجودیت ناموفق بود
entity-reload-kind-fetch-failed = دریافت گره نوع هنگام بارگذاری مجدد موجودیت ناموفق بود
entity-reload-kind-lookup-failed = دریافت مانیفست برای جستجوی نوع هنگام بارگذاری مجدد موجودیت ناموفق بود
entity-reload-kind-missing = نوع در مانیفست یافت نشد؛ موجودیت قابل بارگذاری مجدد نیست
entity-reload-manifest-state-update-failed = به‌روزرسانی مانیفست با وضعیت کنونی قبل از بارگذاری مجدد ناموفق بود؛ افزونه کنونی حفظ شد
entity-reload-skipped = بارگذاری مجدد موجودیت نادیده گرفته شد چون دروازه بارگذاری مجدد بسته است
entity-reload-started = بارگذاری مجدد موجودیت آغاز شد
entity-reload-state-persist-failed = ذخیره وضعیت کنونی قبل از بارگذاری مجدد ناموفق بود؛ افزونه کنونی حفظ شد
entity-reload-state-produced-failed = ذخیره وضعیت تولید شده در بارگذاری مجدد ناموفق بود
entity-reloaded-manifest-update-failed = به‌روزرسانی موجودیت بارگذاری مجدد شده در مانیفست ناموفق بود
entity-reloaded-manifest-updated = موجودیت بارگذاری مجدد شده در مانیفست به‌روز شد
inbox-message-rejected = پیام صندوق ورودی رد شد
ma-create-entity-already-exists = ma_create_entity: موجودیت از قبل وجود دارد؛ موجودیت کنونی حفظ شد
ma-create-entity-invalid-behaviour = ma_create_entity: مرجع رفتار نامعتبر؛ نادیده گرفته شد
ma-create-entity-kind-missing = ma_create_entity: نوع در رجیستری وجود ندارد؛ نادیده گرفته شد
manifest-pin-update-failed = pin_update مانیفست ناموفق بود
plugin-envelope-build-failed = پاکت افزونه: ساخت پیام ناموفق بود؛ نادیده گرفته شد
plugin-envelope-create-requests-ignored = پاکت افزونه: درخواست‌های ایجاد بدون زمینه اثر جانبی نادیده گرفته شدند
plugin-envelope-local-dispatch-failed = پاکت افزونه: ارسال محلی ناموفق بود
plugin-envelope-local-dispatch-finish = پاکت افزونه: ارسال محلی تمام شد
plugin-envelope-local-dispatch-start = پاکت افزونه: ارسال محلی آغاز شد
plugin-envelope-local-gate-closed = پاکت افزونه: دروازه ارسال محلی بسته است
plugin-envelope-local-recipient-unknown = پاکت افزونه: گیرنده محلی ناشناس؛ نادیده گرفته شد
plugin-envelope-local-timeout = پاکت افزونه: ارسال محلی به پایان رسید
plugin-envelope-recipient-invalid = پاکت افزونه: DID گیرنده نامعتبر؛ نادیده گرفته شد
plugin-envelope-remote-limit = پاکت افزونه: حد تحویل راه دور رسیده شد؛ پاکت دور انداخته شد
plugin-outbox-congested = صندوق خروجی افزونه شلوغ است؛ پاکت‌ها ممکن است دور انداخته شوند اگر کانال پر شود
plugin-outbox-drain-limit = بودجه تخلیه صندوق خروجی افزونه تمام شد؛ پاکت‌های باقی‌مانده به تعویق افتادند
schedule-dispatch-firing = ارسال زمان‌بندی‌شده در حال انجام است
schedule-entity-not-found = ارسال زمان‌بندی‌شده: موجودیت یافت نشد
schedule-random-chain-stopped = زنجیره زمان‌بندی تصادفی متوقف شد: با تعریف جدیدتری جایگزین شد
schedule-random-create-failed = ایجاد وظیفه تصادفی بعدی ناموفق بود
schedule-random-reschedule-failed = زمان‌بندی مجدد وظیفه تصادفی ناموفق بود
schedule-stale-dispatch-skipped = ارسال زمان‌بندی‌شده نادیده گرفته شد: برنامه قدیمی
scheduled-dispatch-error = خطا در ارسال زمان‌بندی‌شده
scheduled-dispatch-manifest-writer-unavailable = ارسال زمان‌بندی‌شده: نویسنده مانیفست آماده نیست؛ وضعیت موجودیت در انتظار

runtime-root-published = ریشه runtime در IPNS منتشر شد
runtime-root-publish-failed = انتشار ریشه runtime در IPNS ناموفق بود
runtime-root-publish-timeout = انتشار ریشه runtime در IPNS به پایان رسید
root-cid-persist-failed = ذخیره root_cid در config ناموفق بود
