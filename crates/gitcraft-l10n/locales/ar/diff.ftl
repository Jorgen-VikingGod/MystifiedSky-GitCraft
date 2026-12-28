diff-unstaged = غير مجهّزة
diff-staged = مجهّزة
diff-working-folder = مجلد العمل
diff-copy-previous-path = نسخ المسار السابق
diff-previous-path = المسار السابق
diff-copy-current-path = نسخ المسار الحالي
diff-current-path = المسار الحالي
diff-size-gib = { $size } GiB
diff-size-mib = { $size } MiB
diff-size-kib = { $size } KiB

diff-size-bytes =
    { $count ->
        [one] { $count } بايت
        [few] { $count } بايت
        [many] { $count } بايت
       *[other] { $count } بايت
    }

diff-cached-locally = مُخزَّن محليًا
diff-download-required = مطلوب تنزيل
diff-git-lfs-status-unavailable = حالة Git LFS غير متاحة
diff-git-lfs-object = كائن Git LFS
diff-object = الكائن { $oid }
diff-object-2 = البند { $old } → { $oid }
diff-install-or-enable-git-lfs-to = تثبيت أو تمكين Git LFS لاستعادة الكائن المخزن.
diff-the-working-file-contains-a-pointer = يحتوي ملف العمل على مؤشر. قم بتنزيل الكائن قبل استعادته.
diff-gitcraft-could-not-verify-this-pointer = لم يتمكن GitCraft من التحقق من هذا المؤشر مقابل الملف المجهز والمُثبَّت. تحقق من تلك الإصدارات وأي إضافات Git LFS.
diff-restore-the-working-file-to-replace = استعادة الملف العامل لاستبدال مؤشره بالمحتويات المخزنة مؤقتًا.
diff-download-this-revisions-object-to-the = تنزيل كائن هذا المراجعة إلى ذاكرة التخزين المؤقت المحلية.
diff-the-object-is-available-in-the = الكائن متاح في مخزن البيانات المؤقت لهذا التنقيح.
diff-download-object = تنزيل الكائن
diff-restore-working-file = استعادة الملف العامل
diff-reveal-working-file = عرض الملف العامل
diff-file-exceeds-the-preview-limit = الملف يتجاوز الحد الأقصى للعرض المسبق البالغ { $limit }
diff-binary-file = ملف ثنائي
diff-after = بعد
diff-before = قبل
diff-load-preview-up-to-20-mib = تحميل مسبق (حتى 20 ميغابايت)
diff-the-file-no-longer-matches-the = الملف لم يعد يطابق الترميز المسبق. راجع الشكل مرة أخرى قبل الحفظ.
diff-encoding = الترميز
diff-keep-current-encoding = الاحتفاظ بالتشفير الحالي
diff-utf-8-with-bom = UTF-8 مع BOM
diff-line-endings = نهايات الأسطر
diff-keep-normal-save-behavior = إبقي على السلوك الطبيعي لحفظ
diff-convert-all-to-lf = تحويل الكل إلى LF
diff-convert-all-to-crlf = تحويل جميع إلى CRLF

diff-only-the-line-endings-changed =
    تغيرت فقط نهايات الأسطر. يتم عرض كل سطر كما هو.
    { $old ->
        [crlf] CRLF
        [lf] LF
       *[mixed] CRLF و LF مختلطان
    } → { $new ->
        [crlf] CRLF
        [lf] LF
       *[mixed] CRLF و LF مختلطان
    }

diff-preview = معاينة
diff-review-file-format = استعراض شكل الملف
diff-file-format-preview-unavailable = معاينة تنسيق الملف غير متاحة

diff-file-format-summary =
    { $file }

    مُفكك تشفير المستودع · { $decoder }
    أسطر المحرر الجديدة · { $editor_endings }

    على القرص
    { $original_encoding } · { $original_lines } · { $original_bytes ->
        [zero] { $original_bytes } بايت
        [two] { $original_bytes } بايت
        [one] { $original_bytes } بايت
        [few] { $original_bytes } بايت
        [many] { $original_bytes } بايت
       *[other] { $original_bytes } بايت
    }

    بعد الحفظ
    { $output_encoding } · { $output_lines } · { $output_bytes ->
        [zero] { $output_bytes } بايت
        [two] { $output_bytes } بايت
        [one] { $output_bytes } بايت
        [few] { $output_bytes } بايت
        [many] { $output_bytes } بايت
       *[other] { $output_bytes } بايت
    }

diff-preview-file-format = شكل الملف
diff-save-reviewed-format = حفظ الشكل المنقح
diff-the-editor-changed-review-the-file = تغير المحرر، راجع شكل الملف مرة أخرى.
diff-saved = تم حفظ { $name }
diff-save-this-file-as-utf-8 = هل تريد حفظ هذا الملف كـ UTF-8؟
diff-the-current-encoding-cannot-represent-every = الترميز الحالي لا يمكنه تمثيل كل حرف. الملف الأصلي لم يتغير. هل تريد تحويل هذا الملف إلى UTF-8 مع علامة ترتيب البايت للحفاظ على نصك؟
diff-save-as-utf-8 = حفظ كـ UTF-8
diff-some-bytes-could-not-be-decoded = لم يكن من الممكن فك تشفير بعض البايت. اختر الترميز الصحيح للمستودع قبل التحرير.
diff-back-to-commit-details-esc = العودة إلى تفاصيل الإيداع (Esc)
diff-back-to-comparison-esc = العودة إلى المقارنة (Esc)
diff-back-to-working-changes-esc = العودة إلى التغييرات العاملة (Esc)
diff-unstage-file = إلغاء تجهيز الملف
diff-stage-file = تجهيز الملف
diff-binary = ثنائي
diff-previous-change = التغيير السابق
diff-next-change = التغيير التالي
diff-previous-change-shortcut = التغيير السابق ({ $shortcut })
diff-next-change-shortcut = التغيير التالي ({ $shortcut })
diff-diff-view = عرض الاختلاف
diff-file-view = عرض الملف
diff-hunk-view = عرض المقطع
diff-inline-view = عرض في الخط
diff-split-view = عرض مقسم
diff-diff-display-settings = إعدادات عرض الاختلافات
diff-display = عرض
diff-word-wrap = التفاف الكلمات
diff-moved-to-line = نُقل إلى السطر { $line }
diff-moved-from-line = نُقل من السطر { $line }
diff-collapse-unchanged-lines = طي الأسطر غير المتغيرة

diff-show-hidden-unchanged-lines =
    { $count ->
        [one] 1 سطر بدون تغيير
        [few] { $count } صفوف دون تغيير
        [many] أظهر { $count } سطراً دون تغيير
       *[other] أظهر { $count } سطراً لم يتغير
    }

diff-diff-options = خيارات الاختلاف
diff-whitespace = المسافات البيضاء
diff-show-all-whitespace-changes = أظهر جميع التغييرات في الفراغات البيضاء
diff-ignore-whitespace-at-line-ends = تجاهل الفراغات في نهاية السطر
diff-ignore-changes-in-indentation-and-spacing = تجاهل التغييرات في المماسك والمسافات
diff-ignore-all-whitespace = تجاهل جميع الفراغات
diff-line-matching = مطابقة الخطوط
diff-algorithm-git-default = الإعداد الافتراضي لـ Git
diff-algorithm-myers = مايرز
diff-algorithm-minimal = أدنى
diff-algorithm-patience = الصبر
diff-algorithm-histogram = الرسم البياني
diff-context-lines = خطوط السياق
diff-reset-diff-options = إعادة تعيين خيارات الاختلاف
diff-preview-the-markdown = معاينة Markdown
diff-show-the-markdown-code = أظهر رمز Markdown
diff-find-in-file = ابحث في الملف
diff-lfs-locked-by-you = LFS مقفل من قبلك
diff-another-user = مستخدم آخر
diff-lfs-locked-by = LFS مقفل بواسطة { $owner }
diff-could-not-verify-lfs-lock = تعذر التحقق من قفل LFS
diff-checking-lfs-lock = التحقق من قفل LFS…
diff-lfs-read-only = LFS للقراءة فقط
diff-lock-file = ملف القفل
diff-edit-in-working-directory = تحرير في دليل العمل
diff-edit-this-file = تحرير هذا الملف
diff-edit-the-working-folder-copy-of = تعديل نسخة المجلد العامل لهذا الملف
diff-save-changes = حفظ التغييرات
diff-save-ctrl-s = حفظ (Ctrl+S)
diff-cancel = إلغاء
diff-review-format = شكل الاستعراض…
diff-blame = تتبع (blame)
diff-history = السجل
diff-open-the-current-file-in-your = افتح الملف الحالي في محررك المحدد
diff-open-working-copy = افتح نسخة العمل
diff-this-file-does-not-exist-in = هذا الملف غير موجود في دليل العمل.
diff-loading = التحميل…
diff-this-diff-exceeded-the-hunk-limit = تجاوز هذا الاختلاف حد الكتل. عرض المقارنة الكاملة مع إجراءات مستوى الملف.
diff-find-in-modified = البحث في المعدل
diff-find-in-original = البحث في الأصلي
diff-comparing = مقارنة…
diff-loading-diff = تحميل الفرق…
diff-no-text-changes-to-show = لا يوجد نص يتغير.

diff-show-unchanged-lines-above =
    { $count ->
        [zero] عرض { $count } سطر غير متغير إضافي أعلاه
        [two] عرض { $count } سطر غير متغير إضافي أعلاه
        [one] عرض 1 سطر غير مُعدّل أعلى
        [few] عرض { $count } أسطر أخرى غير مُعدّلة أعلاه
        [many] عرض { $count } سطرًا آخر غير مُعدّل أعلاه
       *[other] عرض { $count } سطر غير متغير إضافي أعلاه
    }

diff-show-unchanged-lines-below =
    { $count ->
        [zero] عرض { $count } سطور أخرى لم تتغير
        [two] عرض { $count } سطور أخرى لم تتغير
        [one] عرض 1 سطر غير مُعدّل إضافي
        [few] عرض { $count } سطور أخرى لم تتغير
        [many] عرض { $count } سطرًا آخر غير مُعدّل
       *[other] عرض { $count } سطر غير متغير إضافي
    }

diff-stage-hunk = تجهيز جزء

diff-stage-lines =
    { $count ->
        [zero] تجهيز { $count } أسطر
        [two] تجهيز { $count } سطر
        [one] تجهيز { $count } سطر
        [few] تجهيز { $count } أسطر
        [many] تجهيز { $count } سطر
       *[other] تجهيز { $count } سطر
    }

diff-discard-hunk = تجاهل الجزء

diff-discard-lines =
    { $count ->
        [zero] تجاهل { $count } سطور
        [two] حذف { $count } أسطر
        [one] حذف { $count } سطر
        [few] تجاهل { $count } أسطر
        [many] تجاهل { $count } سطراً
       *[other] تجاهل { $count } سطراً
    }

diff-stash-hunk = حفظ مؤقت جزء
diff-stash-selected-lines = حفظ مؤقت الأسطر المحددة
diff-unstage-hunk = إلغاء تجهيز جزء

diff-unstage-lines =
    { $count ->
        [zero] إلغاء تجهيز { $count } أسطر
        [two] إلغاء تجهيز { $count } سطر
        [one] إلغاء تجهيز { $count } سطر
        [few] إلغاء تجهيز { $count } أسطر
        [many] إلغاء تجهيز { $count } سطر
       *[other] إلغاء تجهيز { $count } سطر
    }

diff-stash-lines =
    { $count ->
        [zero] حفظ مؤقت { $count } سطر
        [two] حفظ مؤقت { $count } سطر
        [one] حفظ مؤقت { $count } سطر
        [few] حفظ مؤقت { $count } سطر
        [many] حفظ مؤقت { $count } سطر
       *[other] حفظ مؤقت { $count } سطر
    }

diff-select-all-changes-in-hunk = انتقِ جميع التغييرات في القسم
diff-clear-line-selection = مسح تحديد السطر

diff-copy-lines =
    { $count ->
        [one] نسخة { $count } سطر
        [few] نسخة { $count } خطوط
        [many] نسخ { $count } سطراً
       *[other] نسخة { $count } سطر
    }

diff-copy-hunk = نسخ الجزء
diff-revert-hunk-in-working-tree = التراجع عن جزء في شجرة العمل

diff-revert-lines-in-working-tree =
    { $count ->
        [zero] التراجع عن { $count } سطر في شجرة العمل
        [two] التراجع عن { $count } سطر في شجرة العمل
        [one] التراجع (Revert) { $count } سطر في شجرة العمل
        [few] التراجع عن { $count } أسطر في شجرة العمل
        [many] التراجع عن { $count } سطرًا في شجرة العمل
       *[other] التراجع عن { $count } سطرًا في شجرة العمل
    }

diff-apply-the-inverse-of-this-hunk = طبّق عكس هذه الكتلة على دليل العمل الخاص بك

diff-discard-lines-confirm =
    { $count ->
        [zero] تجاهل { $count } سطور؟
        [two] حذف { $count } أسطر؟
        [one] حذف { $count } سطر؟
        [few] حذف { $count } أسطر؟
        [many] حذف { $count } سطراً؟
       *[other] حذف { $count } سطراً؟
    }

diff-discard-this-hunk = حذف هذا الجزء؟
diff-discard = تجاهل التغييرات
diff-these-changes-are-removed-from-the = هذه التغييرات يتم إزالتها من مجلد العمل. يمكنك إعادتها مع التراجع.

diff-fold-line =
    { $action ->
        [unfold] توسيع السطر { $line }
       *[fold] طي السطر { $line }
    }

diff-go-to-sticky-line = اذهب إلى السطر { $line }
diff-fold-all = طي الجميع
diff-unfold-all = توسيع الكل
diff-side-by-side = جنبا إلى جنب
diff-swipe = السحب
diff-onion-skin = جلد البصل
diff-difference = الاختلاف
diff-image-view = الصورة
diff-swipe-position = موضع السحب
diff-swipe-how-to = اسحب لتحريك الفاصل، واضغط باستمرار على Shift واسحب للتمرير، أو ضع التركيز عليه واستخدم مفاتيح الأسهم.
diff-needs-both-versions = يتطلب النسختين
diff-fit = مناسب
diff-actual-size = الحجم الفعلي
diff-show-one-image-pixel-per-screen = أظهر صورة واحدة لكل بكسلة على الشاشة
diff-linked-zoom = تكبير مرتبط
diff-after-opacity = بعد الشفافية
diff-drag-to-pan-both-images = اسحب للتمرير بين الصورتين
diff-drag-to-pan = اسحب للتمرير
diff-image-sensitivity = الحساسية
diff-image-sensitivity-tip = مقدار اختلاف البكسل ليُحسب متغيّرًا. القيمة الأقل أكثر صرامة.
diff-comparing-images = مقارنة الصور…

diff-image-pixels-changed =
    { $count ->
        [zero] تغيّر { $count } بكسل ({ $percent } %)
        [one] تغيّر بكسل واحد ({ $percent } %)
        [two] تغيّر بكسلان ({ $percent } %)
        [few] تغيّرت { $count } بكسلات ({ $percent } %)
        [many] تغيّر { $count } بكسلًا ({ $percent } %)
       *[other] تغيّر { $count } بكسل ({ $percent } %)
    }

diff-images-identical = الصور متطابقة.
diff-image-different-sizes = أحجام الصور مختلفة؛ المناطق خارج التداخل تُحسب متغيّرة.
diff-image-compared-reduced = تمت المقارنة بحجم مصغّر.
diff-could-not-compare-images = تعذر مقارنة هذه الصور: { $error }
diff-image-too-large = أبعاد { $width } × { $height } بكسل كبيرة جدًا بحيث لا يمكن عرضها
diff-no-image = لا يوجد صورة
diff-loading-image = تحميل صورة…
diff-could-not-preview-this-image = تعذر معاينة هذه الصورة
diff-json-syntax-error = خطأ في بنية JSON. { $error }
diff-synchronize-scrolling = مزامنة التمرير
diff-resize-comparison-panes = إعادة حجم ألواح المقارنة
diff-original = الأصل
diff-modified = مُعدَّل
diff-cursor-undo = التراجع عن المؤشر
diff-cursor-redo = إعادة المؤشر
diff-copy-with-syntax-highlighting = نسخ مع تمييز الصيغة
diff-previous = السابق
diff-previous-match-shift-enter = المباراة السابقة (Shift+Enter)
diff-next = التالي
diff-next-match-enter = التوافق التالي (الضغط على Enter)
diff-match-case = مطابقة الحالة
diff-word = كلمة
diff-match-whole-word = مطابقة الكلمة كاملة
diff-use-regular-expression = استخدام التعبير النظامي
diff-invalid-regular-expression = تعبير منتظم غير صحيح
diff-no-matches = لا توجد مطابقات
diff-close-find = إغلاق البحث
diff-go-to-line-hint = السطر (1–{ $lines }) أو السطر:العمود
diff-enter-a-line-from-1-to = يرجى إدخال سطر من 1 إلى { $lines }
diff-close-go-to-line = اذهب إلى السطر
diff-open-a-text-file-to-go-to = افتح ملف نصي للانتقال إلى سطر
diff-replace = يستعاض عن عبارة
diff-show-replacement-controls = أظهر التحكمات البديلة
diff-replace-with = يستعاض عنها بما يلي:
diff-replace-match = استبدال المطابقة
diff-replace-all = استبدال الكل
diff-the-result-would-be-larger-than = وكانت النتيجة أكبر من 8 ميغابايت، لذلك لم يستبدل شيء.
diff-copy = نسخ
diff-select-all = تحديد الكل
diff-diff-overview = نظرة عامة على الاختلاف
diff-minimap = خريطة مصغرة
diff-minimap-status = على اليسار، علامات خضراء للإضافات، وعلامات زرقاء للتعديلات، وعلامات حمراء للحذف. المساران على اليمين يظهران التغييرات المجهزة أولاً والتغييرات غير المجهزة ثانياً.
diff-gutter-staged = تغيير مُجهز. انقر بزر الماوس الأيمن لإلغاء تجهيز هذا الجزء.
diff-gutter-unstaged = تغيير غير مُجهز. انقر بزر الماوس الأيمن لإجراءات الجزء.
diff-gutter-hunk = مقطع { $number }
diff-more-unicode-characters-in-this-file = المزيد من أحرف يونيكود في هذا الملف. عرض أول 1000 تطابق.
diff-invisible-unicode-character-u = رمز يونيكود غير مرئي U+{ $code }
diff-unicode-character-u-resembles = رمز يونيكود U+{ $code } يشبه { $other }
diff-unicode-character-u-resembles-u = الحرف الموحد U+{ $code } يشبه U+{ $other }
diff-outline = المخطط
diff-filter-symbols = تصفية الإعلانات والعناوين
diff-outline-empty = لا توجد إعلانات أو عناوين مطابقة.
diff-outline-limit = عرض النتائج من أول { $count } مدخلا.
diff-outline-entry = { $line }  { $label }
diff-search-every-line = جميع الخطوط
diff-search-deletions = الأسطر المحذوفة
diff-search-additions = الأسطر المضافة
diff-search-context = الأسطر غير المتغيرة
diff-inline-blame = التسمية التوضيحية المضمنة
diff-inline-blame-paused = يتم إيقاف التتبع المضمن أثناء وجود تعديلات غير محفوظة لهذا الملف.
diff-inline-blame-stale = لم يعد ملف Blame يطابق هذا الملف. تحديث diff لمحاولة مرة أخرى.
diff-json-compare = مقارنة قيم JSON
diff-json-invalid = يجب أن تحتوي النسختان على JSON صحيح. استخدم النص diff لمراجعة هذه التغييرات.
diff-json-same = تطابقت قيم JSON المحللة. تحقق من النص diff للمفاتيح المزدوجة والاختلافات في دقة الأرقام.
diff-json-shortened = ... افتح اختلاف النص لمراجعة التغييرات المتبقية.

diff-json-result =
    كل مسار يظهر القيمة السابقة (-) والقيمة الجديدة (+). المصفوفات تستخدم الموضع. المفاتيح المزدوجة تستخدم القيمة الأخيرة.

    { $changes }

diff-external-update = الملف تم تغييره خارج GitCraft أو لم يمكن التحقق منه. تحقق من نسخة القرص قبل حفظه.
diff-copy-unsaved = نسخ النص غير المحفوظ
diff-reload-working = إعادة تحميل من القرص
diff-format-buffer = صيغة مع أداة خارجية
diff-formatter-error = فشل التنسيق
diff-formatter-unchanged = أعاد المنسق النص نفسه.
diff-formatter-title = معاينة النص المنسق
diff-formatter-review = مراجعة النص المصمم. تطبيقه يغير المسودة. حفظ على حدة لكتابة الملف.
diff-formatter-apply = تطبيق على المسودة
diff-formatter-final-newline = وجود سطر جديد نهائي
diff-formatter-no-final-newline = لا يوجد سطر جديد نهائي
diff-formatter-endings = LF × { $lf }, CRLF × { $crlf }, { $final_break }
diff-formatter-endings-before = نهاية السطر الحالي: { $details }
diff-formatter-endings-after = نهاية السطر المشكّلة: { $details }
diff-ignore-blank-lines = تجاهل التغييرات في الأسطر الفارغة
diff-character-marks = تمييز الأحرف المُتغيرة داخل الكلمات
diff-recovery-found = وجدت GitCraft مسودة غير محفوظة لهذا الملف. استعادتها تترك الملف على القرص دون تغيير.
diff-recovery-restore = استعادة المسودة
diff-recovery-remove = حذف المسودة المحفوظة
diff-recovery-unavailable = النسخة الاحتياطية للمسودة غير متاحة. قد تكون نافذة أخرى تقوم بتحرير هذا الملف، أو فشل في كتابة النسخة الاحتياطية.
diff-recovery-conflict = الملف على القرص قد تغير. نسخ النص أدناه قبل إغلاق هذه المسودة. GitCraft سوف يحتفظ نسخة القرص.
diff-recovery-loading = التحقق من وجود مسودة غير محفوظة…
diff-recovery-cleanup = لم تتمكن GitCraft من إزالة النسخة الاحتياطية. أعيد فتح الملف لمراجعة المسودة المحفوظة أو حاول حذفها مرة أخرى.
diff-recovery-retry = إعادة محاولة مسودة النسخ الاحتياطي
diff-structure-title = التغييرات الهيكلية في { $file }
diff-structure-limit = مقارنة الملفات حتى 1 ميغابايت لكل نسخة.
diff-compare-toml = مقارنة قيم TOML
diff-compare-json-lines = مقارنة خطوط JSON
diff-compare-blocks = مقارنة الإعلانات
diff-json-lines-invalid = ويجب أن يحتوي كل سطر في الملفين على قيمة واحدة من قيمة JSON.

diff-json-lines-result =
    رقم المسار الأول هو مؤشر السجل، بدءاً من الصفر. القيم السابقة تستخدم - والقيم الجديدة تستخدم +. المفاتيح المزدوجة تستخدم القيمة الأخيرة.

    { $changes }

diff-toml-limit = هناك الكثير من مدخلات TOML أو مساراتها طويلة جداً. استخدم diff النصي بدلاً من ذلك.
diff-toml-invalid = يجب أن يحتوي كلا الإصدارين على TOML صالح.
diff-toml-same = تتطابق قيم TOML المحللة. يتم تجاهل التعليقات وترتيب المفاتيح.

diff-toml-result =
    يظهر كل مسار القيمة السابقة (-) والقيمة الجديدة (+). تبدأ مؤشرات المصفوفة من الصفر.

    { $changes }

diff-structure-source-limit = قارن حتى 20000 سطر لكل إصدار بحد أقصى 2000 بايت في السطر.
diff-structure-no-blocks = لم يتم التعرف على أي كتل مسماة. تحقق من النص diff.
diff-structure-order = تغير ترتيب الإعلانات.
diff-structure-other = تغير النص أو التخطيط خارج الكتل المعترف بها.
diff-structure-same-blocks = الإعلانات المعترف بها متطابقة. تحقق من النص diff للتفاصيل.

diff-structure-blocks =
    نطاقات الخطوط السابقة (-) والخط الجديد (+) للإعلانات المتغيرة. هذا الموجز يتعرف على الكتل المسماة مع قوس مفتوح على سطر الإعلان. وهو يقارن نصها، بما في ذلك الشكل.

    { $changes }

diff-hunk-only-line-endings =
    لم تتغير سوى نهايات الأسطر.
    { $old ->
        [crlf] CRLF
        [lf] LF
       *[mixed] CRLF و LF مختلطان
    } → { $new ->
        [crlf] CRLF
        [lf] LF
       *[mixed] CRLF و LF مختلطان
    }
