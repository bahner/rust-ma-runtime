# ma-runtime – العربية
lang-name = العربية

own-did-published = تم نشر وثيقة DID الخاصة بي إلى IPNS
own-did-publish-failed = فشل نشر وثيقة DID الخاصة بي
own-did-publish-timeout = انتهت مهلة نشر وثيقة DID الخاصة بي بعد دقيقتين
started = بدأ تشغيل ma runtime
shutdown-requested = تم طلب الإيقاف
closing-endpoint = جارٍ إغلاق نقطة نهاية iroh...
shutdown-complete = اكتمل الإيقاف
status-listening = خادم الحالة يستمع
ipfs-message-rejected = تم رفض رسالة IPFS
ctrlc-handler-failed = فشل معالج Ctrl-C
node-connected = اتصل العقدة بالبروتوكول
received-encrypted-ma-msg = تم استلام رسالة ma مشفرة على /ma/ipfs/0.0.1
ping-received = تم استلام :ping، جارٍ إرسال :pong
did-publish-request-received = تم استلام طلب نشر وثيقة DID
document-published = تم نشر الوثيقة
did-publish-cid-reply-sent = تم إرسال رد CID لنشر DID
did-publish-resolve-failed = فشل حل المرسل لتسليم رد ipfs-publish
ipfs-store-request-received = تم استلام طلب تخزين IPFS
ipfs-stored = تم تخزين المحتوى في IPFS
ipfs-store-cid-reply-sent = تم إرسال رد CID
ipfs-store-resolve-failed = فشل حل المرسل لتسليم رد ipfs-store

# توزيع الكيانات
bootstrap-complete = اكتملت عملية Bootstrap
entity-loaded = تم تحميل مكون الكيان
entity-load-failed = فشل تحميل مكون الكيان
root-list-entities = #root: قائمة الكيانات
entity-created = تم إنشاء الكيان
entity-reloaded = أُعيد تحميل مكون الكيان
entity-deleted = تم حذف الكيان
entity-states-saving = جارٍ حفظ حالات الكيانات إلى IPFS
entity-state-saving = جارٍ حفظ حالة الكيان
entity-state-saved = تم حفظ حالة الكيان
entity-state-empty = أعاد المكون حالة فارغة، يتم تخطي الحفظ
entity-states-saved = تم حفظ حالات الكيانات

# أول تشغيل / التهيئة التلقائية

# الملكية
runtime-claimed = تم تسجيل runtime.

# عناصر الجذر المحمية
refuse-delete-root = أرفض رفضًا قاطعًا حذف عنصر الجذر المطلوب
runtime-claim-persisted = تمت كتابة المالك في التكوين.


# Namespace creation (:create)
crud-message-received = تم استقبال رسالة CRUD
crud-acl-updated = تم تحديث ACL نقل الجذر

# CRUD validation errors
cidv1-required = يجب أن تكون القيمة CIDv1 خام (تبدأ بـ 'b'؛ CIDv0 'Qm…' غير مقبول)
config-key-protected = مفتاح config '%key%' محمي
config-key-no-delete = لا يمكن حذف مفتاح config '%key%' للخادم
config-key-not-manifest = مفتاح config '%key%' ليس مفتاح manifest config معروفاً
wrong-crud-protocol = بروتوكول CRUD خاطئ: %type%
entity-name-invalid = يجب أن يكون اسم الكيان UTF-8 قابلاً للطباعة
reserved-entity-name = اسم الكيان '%name%' محجوز
genesis-kind-owner-only = فقط مالك ma runtime يمكنه إنشاء كيان من نوع genesis
routing-prefix-invalid = بادئة التوجيه غير صالحة؛ استخدم سلسلة غير فارغة لا تحتوي على '#' أو '/' أو مسافة

# IPv6 config
ipv6-enabled = IPv6 مُفعَّل — ربط IPv4 و IPv6 معاً
ipv6-disabled = IPv6 معطل — يتم الربط بـ IPv4 فقط (يلزم إعادة التشغيل لإعادة التفعيل)
ipv6-enable-restart-required = تم الحفظ. يلزم إعادة التشغيل لتفعيل هذا التغيير.
ipv6-enable-unchanged = ipv6_enable مضبوط بالفعل على تلك القيمة — لا تغيير.

boot-default-root-config-populate-failed = فشل ملء الإعداد الجذري الافتراضي
boot-default-root-config-populated = تم ملء الإعداد الجذري الافتراضي
boot-entity-load-processed = تم تحميل إضافات الكيانات
boot-group-load-failed = فشل تحميل المجموعة أثناء الإقلاع
boot-group-loaded-into-cache = تم تحميل المجموعة في الذاكرة المؤقتة
boot-kinds-overlay-applied = تم تطبيق طبقة الأنواع
boot-kinds-overlay-no-change = لم تُغيّر طبقة الأنواع الملف التعريفي
boot-load-manifest-for-acl-cache-failed = فشل تحميل الملف التعريفي لملء ذاكرة ACL المؤقتة
boot-minimal-manifest-bootstrapped = تمت تهيئة الملف التعريفي الأدنى
boot-minimal-manifest-not-found = لم يُعثر على CID الجذر لبيئة التشغيل في IPNS؛ جاري تهيئة الملف التعريفي الأدنى
boot-no-root-entity = لا يوجد كيان جذر مسجّل للإعداد الجذري الافتراضي
boot-reconciled-owners-manifest-failed = فشل تسوية المالكين في الملف التعريفي أثناء الإقلاع
boot-reconciled-owners-persist-failed = فشل حفظ المالكين المتسويين في config.yaml
boot-reconciled-owners-published = تمت تسوية المالكين من config.yaml/--owner إلى الملف التعريفي أثناء الإقلاع
boot-root-acl-load-cache-failed = فشل تحميل ACL الجذر أثناء الإقلاع
boot-root-acl-load-failed = فشل تحميل ACL الجذر من الملف التعريفي
boot-root-acl-loaded-from-manifest = تم تحميل ACL نقل الجذر من الملف التعريفي
boot-root-acl-loaded-into-cache = تم تحميل ACL الجذر في الذاكرة المؤقتة
bootstrap-acl-published = تم نشر عقدة ACL
bootstrap-endpoint-close-stuck = نقطة النهاية لا تزال محتجزة بمهام جارية بعد 10 ثوانٍ؛ إغلاق قسري
bootstrap-endpoint-close-timeout = انتهت مهلة إغلاق نقطة النهاية بعد 5 ثوانٍ؛ إنهاء قسري
bootstrap-entity-lifecycle-update-failed = فشل كتابة دورة حياة الكيان المحدّثة إلى IPFS
bootstrap-entity-lifecycle-updated = تم تحديث دورة حياة الكيان في IPFS
bootstrap-entity-node-shutdown-updated = تم تحديث عقدة الكيان عند الإغلاق
bootstrap-entity-published = تم نشر عقدة الكيان
bootstrap-entity-registering-prepublished = تسجيل كيان منشور مسبقاً
bootstrap-entity-registry-fetch-failed = فشل جلب عقدة الكيان
bootstrap-entity-registry-kind-extends-failed = فشل تحليل سلسلة امتدادات النوع
bootstrap-entity-registry-kind-fetch-failed = فشل جلب عقدة النوع
bootstrap-entity-registry-kind-missing = النوع غير موجود في الملف التعريفي؛ تم تخطي الكيان
bootstrap-entity-registry-not-in-manifest = الكيان موجود في السجل لكن ليس في الملف التعريفي؛ تم تخطيه
bootstrap-entity-state-save-failed = فشل حفظ حالات الكيانات
bootstrap-entity-state-shutdown-aborted = تم إلغاء الإغلاق؛ بيئة التشغيل تبقى نشطة لحفظ الحالة عند الإغلاق التالي
bootstrap-entity-state-update-fetch-failed = فشل جلب عقدة الكيان لتحديث الحالة
bootstrap-envelope-delivery-failed = فشل تسليم غلاف الإضافة؛ تم التخلص من الغلاف
bootstrap-envelope-open-failed = غلاف الإضافة: فشل فتح صندوق البريد الصادر؛ تم التخلص من الغلاف
bootstrap-group-published = تم نشر عقدة المجموعة
bootstrap-kind-published = تم نشر عقدة النوع
bootstrap-kind-registry-extends-failed = فشل تحليل سلسلة امتدادات النوع للسجل
bootstrap-kind-registry-fetch-log-failed = فشل جلب عقدة النوع للسجل
bootstrap-kind-registry-hydrated = تم ملء سجل الأنواع من الملف التعريفي
bootstrap-kinds-overlay-pin-update-failed = فشل التثبيت/التحديث بعد طبقة الأنواع
bootstrap-kinds-overlay-published = تم نشر ملف بيئة التشغيل التعريفي بعد طبقة الأنواع
bootstrap-kinds-tree-published = تم نشر شجرة أنواع بيئة التشغيل
bootstrap-lifecycle-manifest-pin-update-failed = فشل التثبيت/التحديث بعد حفظ دورة الحياة
bootstrap-lifecycle-manifest-publish-failed = فشل نشر الملف التعريفي بعد انتقالات دورة الحياة
bootstrap-lifecycle-manifest-published = تم نشر الملف التعريفي المحدّث بعد انتقالات دورة الحياة
bootstrap-manifest-fetch-failed = فشل جلب ملف بيئة التشغيل التعريفي
bootstrap-minimal-manifest-failed = فشل تهيئة الملف التعريفي الأدنى
bootstrap-remote-root-pin-confirmed = تم تأكيد تثبيت الجذر البعيد
bootstrap-remote-root-pin-misconfigured = تثبيت الجذر البعيد مضبوط بشكل خاطئ
bootstrap-root-acl-published = تم نشر ACL نقل الجذر
bootstrap-root-cid-shutdown-persist-failed = فشل حفظ root_cid عند الإغلاق
bootstrap-root-cid-shutdown-publish-failed = فشل نشر runtime_ipns عند الإغلاق
bootstrap-root-cid-shutdown-publish-succeeded = نجح نشر runtime_ipns عند الإغلاق
bootstrap-root-cid-shutdown-publish-timeout = انتهت مهلة نشر runtime_ipns عند الإغلاق
bootstrap-root-pin-replacement-failed = الاستمرار بعد خطأ استبدال تثبيت الجذر البعيد
bootstrap-root-pin-update-failed = فشل التثبيت/التحديث بعد الإقلاع
bootstrap-runtime-manifest-published = تم نشر الملف التعريفي الجذري لبيئة التشغيل
crud-message-rejected = تم رفض رسالة CRUD
entity-reload-current-node-load-failed = فشل جلب عقدة الكيان الحالية قبل إعادة التحميل؛ تم الاحتفاظ بالإضافة الحالية
entity-reload-failed = فشلت إعادة تحميل الكيان؛ معطّل حتى إعادة التحميل التالية
entity-reload-kind-extends-failed = فشل تحليل سلسلة امتدادات النوع أثناء إعادة تحميل الكيان
entity-reload-kind-fetch-failed = فشل جلب عقدة النوع أثناء إعادة تحميل الكيان
entity-reload-kind-lookup-failed = فشل جلب الملف التعريفي للبحث عن النوع أثناء إعادة تحميل الكيان
entity-reload-kind-missing = النوع غير موجود في الملف التعريفي؛ لا يمكن إعادة تحميل الكيان
entity-reload-manifest-state-update-failed = فشل تحديث الملف التعريفي بالحالة الحالية قبل إعادة التحميل؛ تم الاحتفاظ بالإضافة الحالية
entity-reload-skipped = تم تخطي إعادة تحميل الكيان لأن بوابة إعادة التحميل مغلقة
entity-reload-started = بدأت إعادة تحميل الكيان
entity-reload-state-persist-failed = فشل حفظ الحالة الحالية قبل إعادة التحميل؛ تم الاحتفاظ بالإضافة الحالية
entity-reload-state-produced-failed = فشل حفظ الحالة المنتجة أثناء إعادة التحميل
entity-reloaded-manifest-update-failed = فشل تحديث الكيان المُعاد تحميله في الملف التعريفي
entity-reloaded-manifest-updated = تم تحديث الكيان المُعاد تحميله في الملف التعريفي
inbox-message-rejected = تم رفض رسالة صندوق الوارد
ma-create-entity-already-exists = ma_create_entity: الكيان موجود بالفعل؛ تم الاحتفاظ بالكيان الحالي
ma-create-entity-invalid-behaviour = ma_create_entity: مرجع سلوك غير صالح؛ تم التخطي
ma-create-entity-kind-missing = ma_create_entity: النوع مفقود من السجل؛ تم التخطي
manifest-pin-update-failed = فشل pin_update للملف التعريفي
plugin-envelope-build-failed = غلاف الإضافة: فشل بناء الرسالة؛ تم التخطي
plugin-envelope-create-requests-ignored = غلاف الإضافة: تم تجاهل طلبات الإنشاء بدون سياق تأثير جانبي
plugin-envelope-local-dispatch-failed = غلاف الإضافة: فشل الإرسال المحلي
plugin-envelope-local-dispatch-finish = غلاف الإضافة: اكتمل الإرسال المحلي
plugin-envelope-local-dispatch-start = غلاف الإضافة: بدأ الإرسال المحلي
plugin-envelope-local-gate-closed = غلاف الإضافة: بوابة الإرسال المحلي مغلقة
plugin-envelope-local-recipient-unknown = غلاف الإضافة: مستلم محلي غير معروف؛ تم التخطي
plugin-envelope-local-timeout = غلاف الإضافة: انتهت مهلة الإرسال المحلي
plugin-envelope-recipient-invalid = غلاف الإضافة: DID مستلم غير صالح؛ تم التخطي
plugin-envelope-remote-limit = غلاف الإضافة: تم الوصول إلى حد التسليم البعيد؛ تم التخلص من الغلاف
plugin-outbox-congested = صندوق الصادر للإضافة مزدحم؛ قد يتم التخلص من الأغلفة إذا امتلأت القناة
plugin-outbox-drain-limit = استُنفد ميزانية تفريغ صندوق الصادر للإضافة؛ الأغلفة المتبقية مؤجلة
schedule-dispatch-firing = الإرسال المجدول جاري
schedule-entity-not-found = الإرسال المجدول: الكيان غير موجود
schedule-random-chain-stopped = توقفت سلسلة الجدولة العشوائية: تم استبدالها بتعريف أحدث
schedule-random-create-failed = فشل إنشاء المهمة العشوائية التالية
schedule-random-reschedule-failed = فشل إعادة جدولة المهمة العشوائية
schedule-stale-dispatch-skipped = تم تخطي الإرسال المجدول: جدول قديم
scheduled-dispatch-error = خطأ في الإرسال المجدول
scheduled-dispatch-manifest-writer-unavailable = الإرسال المجدول: كاتب الملف التعريفي غير جاهز؛ حالة الكيان في الانتظار

runtime-root-published = تم نشر جذر بيئة التشغيل إلى IPNS
runtime-root-publish-failed = فشل نشر جذر بيئة التشغيل إلى IPNS
runtime-root-publish-timeout = انتهت مهلة نشر جذر بيئة التشغيل إلى IPNS
root-cid-persist-failed = فشل حفظ root_cid في config
