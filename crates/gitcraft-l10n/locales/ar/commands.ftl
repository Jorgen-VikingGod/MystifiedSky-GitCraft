commands-select-a-commit-before-creating-a = اختر إيداعًا قبل إنشاء وسم.
commands-git-signs-all-tags = توقيع Git جميع الوسم
commands-git-signs-annotated-tags = توقيع علامات مُعلَّقة (annotated tags) في Git
commands-git-tag-signing-is-off = توقيع وسم Git معطل
commands-gits-default-key = مفتاح Git الافتراضي

commands-commit-signing-on-open =
    إيداع { $sha }
    { $summary }

    التوقيع على مفتوح · { $signing }

commands-the-local-branch-is-no-longer = الفرع المحلي { $name } لم يعد متاحًا.
commands-has-no-upstream-branch-configured = { $name } ليس لديه فرع أعلى مكون.
commands-the-upstream-is-missing-locally-fetch = { $upstream } البعيد مفقود محليًا. جلب عن بعد أو تحديث مصدر الفرع.
commands-unresolved-gitlink-conflict = تنازع غير محسم في gitlink
commands-no-checkout = لا يوجد استخراج
commands-checkout-has-local-changes = يحتوي الاستخراج على تغييرات محلية
commands-checkout-is-clean = الاستخراج نظيف
commands-checkout-status-unavailable = حالة الاستخراج غير متاحة

commands-path-configured-url-recorded-in-parent =
    المسار { $file }
    عنوان مُعدّ (Configured URL) { $url }

    مسجل في HEAD الأب { $recorded }
    مُجهز في فهرس الوالد { $staged }
    تم استخراج { $checked_out }
    { $status }

commands-submodule-details = تفاصيل المستودع الفرعي (Submodule details)
commands-leave-empty-to-inspect-only = اترك فارغا للتفتيش فقط
commands-new-remote-url = عنوان URL جديد عن بُعد
commands-close = إغلاق
commands-review-url-change = مراجعة تغيير عنوان URL
commands-git-will-also-synchronize-the-remote = سيتزامن Git أيضاً مع URL عن بعد لهذا النموذج الفرعي المسجل.
commands-git-will-use-the-new-url = سيتم استخدام Git URL الجديد في المرة القادمة التي يتم فيها بدء هذا النموذج الفرعي.

commands-gitmodules-submodule-url-current-new-the =
    { "." }gitmodules · submodule.{ $name }.url

    الحالي
    { $url }

    جديد
    { $new_url }

    { $sync }
    يبقى المسجل والملفات العاملة كما هي.

commands-review-submodule-url-change = مراجعة تغيير عنوان المستودع الفرعي
commands-update-url = تحديث العنوان
commands-copied-to-clipboard = تم النسخ إلى الحافظة

commands-name-already-exists =
    { $kind ->
        [branch] الفرع { $name } موجود بالفعل.
       *[tag] الوسم { $name } موجود بالفعل.
    }

commands-create-branch-2 = إنشاء فرع
commands-create-branch-here = إنشاء فرع هنا
commands-branch-name = اسم الفرع
commands-create-annotated-tag = إنشاء وسم مُعلَّق
commands-create-tag-2 = إنشاء وسم
commands-reading-the-target-commit-and-tag = قراءة إعدادات توقيع الالتزام والوسم الهدف…
commands-annotation-message = رسالة التعليق (Annotation message)
commands-annotation-message-optional = رسالة التعليق (اختياري)
commands-tag-name = اسم الوسم
commands-enter-an-annotation-message = أدخل رسالة شروح.
commands-new-branch-name = اسم فرع جديد
commands-rename = إعادة تسمية { $name }
commands-rename-2 = إعادة تسمية
commands-create-branch-from-stash = إنشاء فرع من حفظ مؤقت
commands-stash-changes-and-keep-staged = الحفظ المؤقت مع الاحتفاظ بالتغييرات المجهّزة
commands-stash-untracked-files-only-2 = حفظ الملفات غير المتتبعة فقط مؤقتًا
commands-stash-changes = حفظ التغييرات مؤقتًا
commands-stash-title-optional = عنوان حفظ مؤقت (اختياري)
commands-set-an-upstream-branch-before-pulling = حدد فرعاً في أعلى النهر قبل السحب
commands-choose-the-remote-branch-this-local = اختار الفرع البعيد الذي ينبغي أن يقوم هذا الفرع المحلي بالسحب منه.
commands-choose-upstream = اختر المصدر الأعلى (upstream)
commands-set-an-upstream-branch = تعيين فرع المصدر؟
commands-compare-with-upstream = قارن مع المصدر
commands-reading-the-local-and-upstream-branch = قراءة رؤوس الفرع المحلي والبعيد…
commands-fetch-a-remote-to-list-its = جلب مستودع لتعداد فروعه.
commands-stop-tracking = توقّف عن التعقّب
commands-remote-branch-2 = الفرع النائي
commands-choose-an-upstream-for = إختار نقطة اتصال لـ { $branch }
commands-authors = المؤلفون
commands-name-or-email-one-per-line = الاسم أو البريد الإلكتروني، واحد لكل خط
commands-committer-date-from-utc = تاريخ التعهد من (UTC)
commands-committer-date-through-utc = تاريخ التعهد حتى (بالتوقيت العالمي المنسق)
commands-file-or-folder-path = مسار الملف أو المجلد
commands-changes-containing = التغييرات التي تحتوي على
commands-added-or-removed-lines-matching-a = أضيفت أو حذفت خطوط تطابق تعبيرا عاديا
commands-added-or-removed-text = النص المضاف أو المحذوف
commands-content-search = البحث في المحتوى
commands-filter-commit-history = تصفية سجل الإيداعات
commands-search-the-selected-branches-across-their = البحث عن الفروع المختارة عبر تاريخها الكامل. أدخل مؤلف واحد في كل سطر للتطابق مع أي منها.
commands-save-filter = فلتر الحفظ…
commands-enter-at-least-one-history-filter = أدخل مرشح تاريخ واحد على الأقل قبل الحفظ.
commands-saved-filters = الفلاتر المحفوظة…
commands-apply-filters = تطبيق الفلاتر
commands-filter-name = اسم الفلتر
commands-save-and-apply = حفظ وتطبيق
commands-save-history-filter = حفظ مرشح التاريخ
commands-enter-a-filter-name-of-1 = أدخل اسم المرشح من 1 إلى 80 حرفاً.
commands-that-name-already-exists-choose-another = هذا الاسم موجود بالفعل. اختر اسماً آخر أو أزل المرشح المحفوظ.
commands-saved-filter = الفلتر المحفوظ
commands-filters-are-saved-for-this-repository = يتم حفظ المرشحات لهذا المستودع.
commands-saved-history-filters = فلاتر سجل التاريخ المحفوظة
commands-delete-saved-filter = حذف المرشح المحفوظ
commands-apply-filter = تطبيق الفلتر
commands-remote-details = تفاصيل عن بعد· { $name }
commands-reading-remote-destinations = قراءة الوجهات النائية…
commands-fetch = جلب
commands-tracking-branches = فروع التتبع
commands-no-local-branches-track-this-remote = لا يوجد فروع محلية تتبع هذا المستودع.
commands-current = الوظائف الحالية
commands-tracks = مسارات
commands-missing-locally = المفقودون محليا
commands-edit-remote = تحرير المستودع البعيد
commands-fetch-url = رابط الجلب
commands-name = الاسم
commands-push-url = رابط الدفع
commands-use-gits-configured-default = استخدام تكوين Git الافتراضي
commands-save = حفظ
commands-enter-a-fetch-url = أدخل رابط جلب.
commands-remove = إزالة { $name }؟
commands-remove-2 = إزالة
commands-the-remote-and-its-remote-tracking = يتم إزالة المستودع عن بعد و فروعه من هذا المستودع. لا يتغير شيء على الخادم.
commands-create-a-new-branch-from = إنشاء فرع جديد من { $start }
commands-create-this-as-a-new-branch = أنشئ هذا كفرع جديد من الالتزام المفتوح عليه
commands-folder-for-the-worktree = مجلد لشجرة العمل
commands-branch = فرع
commands-existing-branch-or-a-new-branch = فرع قائم، أو اسم فرع جديد
commands-a-worktree-is-a-second-working = أشجار العمل (worktree) هي مجلد عمل ثانٍ لنفس المستودع، مع فرع خاص بها مُفعل.
commands-create-worktree = إنشاء شجرة عمل
commands-checking-the-folder-and-branch = التحقق من المجلد والفرع…
commands-worktree-already-exists = شجرة العمل موجودة بالفعل
commands-edit-details = تعديل التفاصيل
commands-open-worktree = فتح شجرة العمل
commands-lock = قفل
commands-lock-worktree = قفل شجرة العمل
commands-message-optional = الرسالة (اختياري):
commands-checking-the-folder-and-its-git = التحقق من المجلد ووضعه في Git…
commands-review-worktree-removal = مراجعة إزالة شجرة العمل
commands-could-not-check-worktree = تعذر التحقق من شجرة العمل

commands-this-worktree-is-locked-unlock-it =
    هذا مجلد العمل مُقفل. قم بفتحه من قائمة أشجار العمل قبل حذفه.

    { $path }

commands-worktree-is-locked = شجرة العمل مقفلة

commands-the-worktree-folder-is-missing-only =
    مجلد العمل مفقود. سيتم حذف تسجيله القديم فقط.

    { $path }

commands-the-git-link-is-missing-the =
    رابط Git مفقود. سيُحتفظ بالمجلد وملفاته.

    { $path }

commands-unresolved-conflicts = { " " }· تعارضات غير محلولة

commands-staged-unstaged-untracked-deleting-these-changes =
    مجهّزة { $staged } · غير مجهّزة { $unstaged } · غير متتبعة { $untracked }{ $conflicts }

    يتطلب حذف هذه التغييرات تأكيد إزالة قسري منفصل.

commands-no-staged-unstaged-or-untracked-changes = لا توجد تغييرات مُجهزة أو غير مُجهزة أو غير مُتتبعة. سيتم حذف المجلد وملفاته، بما في ذلك الملفات المُتجاهلة.
commands-remove-registration = إزالة التسجيل
commands-remove-worktree = إزالة شجرة العمل
commands-remove-worktree-2 = إزالة شجرة العمل؟

commands-the-branch-will-be-kept =
    { $intro }

    سيتم الاحتفاظ بالفرع.

commands-also-delete-the-branch = حذف الفرع { $branch } أيضاً
commands-also-delete-from-the-remote = احذف أيضًا { $upstream } من المستودع البعيد.
commands-save-or-discard-open-editor-changes = احفظ أو تخلص من التغييرات المفتوحة في المحرر في مجلد العمل قبل حذفه.

commands-local-branch-will-also-be-deleted =
    { "" }

    سيتم حذف الفرع المحلي { $branch } أيضًا.

commands-remote-branch-will-also-be-deleted = { " " }سيتم حذف الفرع البعيد { $remote_branch } أيضًا.

commands-this-worktree-has-local-changes-force =
    يحتوي شجرة العمل هذه على تغييرات محلية. الإزالة القسرية تحذف المجلد وجميع الملفات بشكل دائم في:

    { $path }

    ستُفقد التغييرات المجهزة، والتغييرات غير المجهزة، والملفات غير المتتبعة، والملفات المهملة في هذا المجلد. قم بالإيداع أو عمل نسخة احتياطية لأي شيء تريد الاحتفاظ به قبل المتابعة.{ $branches }

commands-force-remove = إزالة قسرية
commands-force-remove-worktree = إزالة شجرة العمل بالقوة؟
commands-path = المسار
commands-remote-url = عنوان URL عن بُعد
commands-reading-revisions-and-working-tree = تنقيحات القراءة وشجرة العمل…
commands-initialize-gitflow = تهيئة Gitflow
commands-update-gitflow-config = تحديث Gitflow Config
commands-main-master = Main/Master
commands-develop = تطوير
commands-feature-prefix = بادئة الميزة
commands-release-prefix = بادئة الإصدار
commands-hotfix-prefix = بادئة الإصلاح السريع
commands-version-tag-prefix = بادئة وسم الإصدار
commands-changing-these-prefixes-will-cause-any = تغيير هذه الافتتاحيات سيسبب تجاهل أي فروع موجودة بافتتاحيات مختلفة من قبل Gitflow.

commands-gitflow-name =
    { $kind ->
        [feature] اسم الميزة
        [release] إصدار الإصدار
       *[hotfix] إصدار الإصلاح السريع
    }

commands-gitflow-start =
    { $kind ->
        [feature] بدء ميزة
        [release] بدء إصدار
       *[hotfix] بدء إصلاح عاجل
    }

commands-gitflow-finish-named =
    { $kind ->
        [feature] إنهاء الميزة· { $name }
        [release] إنهاء الإصدار· { $name }
       *[hotfix] إنهاء الإصلاح السريع· { $name }
    }

commands-delete-branch = حذف الفرع
commands-tag-message = رسالة الوسم
commands-tag-message-2 = رسالة الوسم
commands-review-finish = إنهاء المراجعة
commands-gitflow-finish-unavailable = Gitflow finish غير متاح
commands-review-gitflow-finish = استعراض Gitflow الانتهاء .· { $name }

commands-source =
    المصدر· { $branch }
    { $sha }

commands-previously-merged-into =
    { "" }

    دُمج سابقاً في { $branch }

commands-merge-into =
    { "" }

    دمج في { $branch }
    { $sha }

commands-gitflow-finish =
    { $kind ->
        [feature] إنهاء الميزة
        [release] إنهاء الإصدار
       *[hotfix] إنهاء الإصلاح السريع
    }

commands-reuse-tag-at =
    { "" }
    إعادة استخدام الوسم { $tag } في { $existing }

commands-create-annotated-tag-on-the-merge =
    { "" }
    إنشاء الوسم المشروح { $tag } على نتيجة الدمج.

commands-delete-the-source-branch-after-the =
    { "" }

    احذف الفرع المصدر بعد نجاح عمليات الدمج.

commands-keep-the-source-branch =
    { "" }

    احتفظ بفرع المصدر.

commands-optimize-local-git-data-rebuild-the = تحسين بيانات Git المحلية، وإعادة بناء الرسم البياني للتسليم، أو تنظيف فروع التتبع عن بعد القديمة.
commands-run-garbage-collection = تشغيل جمع القمامة
commands-run-git-garbage-collection = تشغيل جمع القمامة لـ Git؟
commands-git-may-remove-unreachable-objects-according = قد يقوم Git بإزالة الكائنات غير القابلة للوصول وفقًا لانتهاء الصلاحية المحدد له. تظل الفروع المسماة، والعلامات، ومدخلات حفظ مؤقت متاحة.
commands-run-maintenance = تشغيل الصيانة
commands-write-commit-graph = كتابة مخطط الإيداعات
commands-fetch-and-prune-remotes = جلب وتقليم المستودعات البعيدة
commands-add-a-remote-before-fetching-history = إضافة مستودع قبل جلب السجل.
commands-fetch-500-more-commits = جلب 500 إيداع إضافي
commands-fetch-all-history = جلب السجل بالكامل
commands-download-filtered-objects = تنزيل الكائنات المصفاة
commands-this-repository-already-has-complete-history = هذا المستودع يحتوي بالفعل على تاريخ كامل.
commands-choose-how-much-to-download-full = اختر مقدار ما تريد تنزيله. يمكن أن يكون التاريخ الكامل أو الكائنات المصفاة كبيرة.
commands-no-discarded-changes-to-recover = لا توجد تغييرات متجاهلة لاستعادتها.
commands-backup = النسخ الاحتياطي
commands-recover-discarded-changes = استعادة التغييرات المهملة
commands-restores-the-files-and-staging-from = يستعيد الملفات والتجهيز من هذا النسخ الاحتياطي. إذا كانت تغييراتك الحالية متداخلة، فقد يرفض Git الاستعادة أو يبلغ عن تعارضات.
commands-restore = استعادة
commands-after = بعد
commands-before = قبل
commands-compare = مقارنة
commands-compare-two-versions-of-a-series = قارن بين نسختين من سلسلة من الإيداعات، مثل قبل وبعد إعادة الأساس (rebase).
commands-no-commits-to-compare = لا توجد إيداعات للمقارنة.
commands-compare-commit-ranges-2 = قارن نطاقات الإيداعات: { $before } → { $after }
commands-search-the-last-200-entries = البحث في المدخلات الـ 200 الأخيرة
commands-pattern-for-example-psd-or-assets = النمط (على سبيل المثال *.psd أو assets/**)
commands-track = المسار
commands-track-with-git-lfs = تتبع مع Git LFS
commands-checking-the-local-cache = التحقق من ذاكرة التخزين المؤقت المحلية…
commands-git-lfs-cache = ذاكرة التخزين المؤقت لـ Git LFS
commands-git-lfs-found-no-cached-objects = لم يتم العثور على كائنات مؤقتة مؤهلة للتنظيف في Git LFS.

commands-git-lfs-found-cached-totaling-older =
    { $path }

    { $count ->
        [zero] وجد Git LFS { $count } كائنات مُخزنة بإجمالي { $size }.
        [two] وجد Git LFS { $count } كائنات مُخزنة بإجمالي { $size }.
        [one] تم العثور على { $count } كائن مؤرشف بواسطة Git LFS بإجمالي { $size }.
        [few] تم العثور على { $count } كائنات مؤرشفة بواسطة Git LFS بإجمالي { $size }.
        [many] تم العثور على { $count } كائنًا مؤرشفًا بواسطة Git LFS بإجمالي { $size }.
       *[other] تم العثور على { $count } كائنًا مؤرشفًا بواسطة Git LFS بإجمالي { $size }.
    }
    قد تحتاج الإصدارات الأقدم إلى تنزيل هذه الملفات مرة أخرى.

commands-has-no-git-lfs-batch-endpoint =
    { $estimate }

    لا يوجد نقطة نهاية دفعة Git LFS في { $remote } للتحقق من هذه النسخ الاحتياطية. يمكن مراجعة ذاكرة التخزين المؤقت هنا.

commands-before-clearing-the-cache-git-lfs =
    { $estimate }

    قبل إزالة المخزن المؤقت، يتحقق Git LFS من أن كل مرشح تم نسخه احتياطيا على { $remote }. إذا فشل التحقق، يتوقف التنظيف.

commands-review-git-lfs-cache-cleanup-2 = مراجعة تنظيف ذاكرة التخزين المؤقت لـ Git LFS
commands-verify-and-prune = التحقق والتقليم
commands-more-actions = المزيد من الإجراءات
commands-reset-to-this-commit = إعادة تعيين { $branch } إلى هذا الإيداع
commands-soft-keep-all-changes = ناعم - الاحتفاظ بجميع التغييرات
commands-mixed-keep-working-copy-but-reset = مختلط - الاحتفاظ بنسخة العمل ولكن إعادة تعيين الفهرس
commands-hard-discard-all-changes = صلب - تجاهل جميع التغييرات
commands-reset-to-this-commit-2 = إعادة تعيين { $branch } إلى هذا الإيداع؟
commands-hard-reset-throws-away-all-uncommitted = تؤدي إعادة الضبط الصارمة إلى تجاهل كل التغييرات التي لم تُودَع بعد. يمكن للتراجع إعادة الفرع إلى موضعه السابق، لكن لا يمكنه استعادة التغييرات التي تم تجاهلها.
commands-reset-hard = إعادة تعيين صلب (Hard)
commands-fast-forward-to = { $branch } إلى { $to }
commands-merge-into-2 = دمج { $branch } في { $into }
commands-rebase-onto = إعادة أساس { $branch } على { $onto }
commands-push-2 = دفع { $branch }
commands-move-to-without-a-merge-commit = نقل { $branch } إلى { $to } بدون إيداع دمج.
commands-merge-into-git-fast-forwards-when = دمج { $branch } في { $into }. يقوم Git بالتحديث السريع عند الإمكان.
commands-replay-s-commits-on-top-of = إعادة تشغيل { $branch }'s commits على { $onto }.
commands-send-to-its-configured-push-destination = إرسال { $branch } إلى وجهة الدفع المحددة.
commands-runs-in = { " " }يعمل في { $worktree }.
commands-checks-out-in-this-worktree = { " " }استدعاء { $branch } في شجرة العمل هذه.
commands-updates-the-current-worktree = { " " }تحديث أشجار العمل الحالية.
commands-one-of-the-selected-refs-is = لم يعد أحد المراجع المختارة متاحا.
commands-one-of-the-selected-branches-changed = تغير أحد الفروع المختارة. انظر إلى الفروع الحالية وحاول مرة أخرى.
commands-check-out-or-first-to-merge = قم باستخراج { $target } أو { $source } أولاً لدمجها أو إعادة أساسها.
commands-start-a-pull-request-from-into = بدء طلب سحب من { $source } إلى { $into }
commands-open-the-pull-request-form-with = فتح نموذج طلب السحب مع تحديد هذه الفروع.
commands-branch-actions-2 = إجراءات الفرع…
commands-checkout-2 = التبديل إلى { $name }
commands-open-worktree-for = فتح شجرة عمل لـ { $name }
commands-squash-merge-into = دمج مضغوط { $branch } في { $into }
commands-interactive-rebase-onto = إعادة الأساس التفاعلية (Interactive Rebase) لـ { $branch } على { $onto }
commands-push-3 = دفع { $name }
commands-compare-with-upstream-2 = مقارنة مع المصدر · { $upstream }
commands-pull-fast-forward-only = سحب { $name } (تحديث سريع فقط)
commands-start-a-pull-request-from = بدء طلب سحب من { $name }
commands-the-hosting-service = خدمة الاستضافة
commands-view-pull-request-on = عرض طلب السحب #{ $number } على { $host }
commands-copy-link-for-pull-request = نسخ رابط لطلب السحب #{ $number }
commands-explain-branch-changes-preview = شرح تغييرات الفرع بالذكاء الاصطناعي (معاينة)
commands-set-upstream-now-deleted = إعداد المصدر (الآن { $upstream }، محذوف)
commands-set-upstream-now = إعداد المصدر (الآن { $upstream })
commands-create-worktree-from = إنشاء شجرة عمل من { $name }
commands-rename-commit = إعادة تسمية إيداع
commands-create-tag-here = إنشاء الوسم هنا
commands-remove-worktree-and-delete = حذف شجرة العمل وحذف { $name }…
commands-delete = يحذف { $name }
commands-delete-2 = تحذف { $n }؟
commands-delete-3 = حذف
commands-the-branch-label-is-removed-you = تم إزالة علامة الفرع. يمكنك إلغاء هذا مع إلغاء.
commands-delete-and = يحذف الرقمان { $branch } و{ $upstream }…
commands-delete-and-2 = تحذف { $branch } و{ $upstream }؟
commands-the-local-branch-is-removed-undo = يتم حذف الفرع المحلي (التراجع يستعيده) ويتم حذف { $upstream } على الخادم البعيد للجميع.
commands-delete-both = حذف كلاهما
commands-delete-from-the-remote = حذف { $branch } من جهاز التحكم عن بعد؟
commands-this-removes-the-branch-on-the = هذا يزيل الفرع على الخادم عن بعد للجميع.
commands-hide-in-the-graph = إخفاء في الرسم البياني
commands-show-in-the-graph = أظهر في الرسم البياني
commands-solo = منفرد
commands-stop-soloing-this-branch = توقف عن القيام بهذا الفرع بمفردك
commands-pin-to-left = تثبيت إلى اليسار
commands-unpin-from-left = إلغاء التثبيت من اليسار
commands-stop-soloing-all-branches = توقف عن تشغيل جميع الفروع بمفردك
commands-copy-branch-name = نسخ اسم الفرع
commands-copy-commit-sha = نسخ تجزئة الإيداع
commands-copy-link-to-branch = نسخ رابط للفرع
commands-checkout-the-commit-at = استنساخ الإيداع عند { $name }
commands-stop-solo = إيقاف المنفرد
commands-show-annotation = أظهر الشروح
commands-this-tag-has-no-annotation = لا يوجد شروح لهذا الوسم.
commands-push-to-remote = دفع { $name } إلى المستودع البعيد
commands-delete-from-remote = حذف { $name } من المستودع البعيد
commands-delete-from = تحذف { $tag } من { $remote }؟
commands-delete-remote-tag = حذف وسم المستودع البعيد
commands-this-deletes-the-tag-on-the = هذا يحذف الوسم على الجهاز عن بعد للجميع. الوسم المحلي الخاص بك سيكون محفوظا.
commands-delete-locally = حذف { $name } محليًا
commands-copy-tag-name = نسخ اسم الوسم
commands-copy-link-to-this-tag = نسخ الرابط إلى هذا الوسم
commands-cherry-pick-commit = تطبيق الإيداع المحدد
commands-revert-commit = عكس تغييرات الإيداع
commands-relative-to-parent = بالنسبة للوالد { $number }: { $sha }{ $summary }
commands-relative-to-parent-2 = { $action } بالنسبة للوالد { $number }؟
commands-cherry-pick-merge-against-parent = تطبيق تغييرات الدمج مقارنة بالوالد { $number } ({ $parent }).
commands-revert-merge-against-parent = التراجع عن تغييرات الدمج مقارنة بالوالد { $number } ({ $parent }).
commands-cherry-pick = اختيار إيداع (Cherry Pick)
commands-revert = التراجع
commands-bisect = التجزئة
commands-mark-this-commit-good = تمييز هذا الإيداع جيدًا
commands-mark-this-commit-bad = تمييز هذا الإيداع سيئًا
commands-skip-this-commit = تخطي هذا الإيداع
commands-start-bisect-here-bad = ابدأ القسمة هنا (سيئة)
commands-known-good-commit-branch-or-tag = إيداع، فرع، أو وسم موثوق
commands-start-bisect = بدء التجزئة

commands-squash-commits =
    { $count ->
        [zero] ضغط { $count } إيداعات
        [two] ضغط { $count } إيداع
        [one] ضغط { $count } إيداع
        [few] ضغط { $count } إيداعات
        [many] ضغط { $count } إيداع
       *[other] ضغط { $count } إيداع
    }

commands-cherry-pick-commits =
    { $count ->
        [zero] اختيار تعريفي { $count } إيداعات
        [two] اختيار تعريفي { $count } إيداع
        [one] اختيار تعريفي { $count } إيداع
        [few] اختيار تعريفي { $count } إيداع
        [many] اختيار تعريفي { $count } إيداع
       *[other] اختيار تعريفي { $count } إيداع
    }

commands-checkout-branch = التبديل إلى فرع
commands-checkout-this-commit-detached-head = التبديل إلى هذا الإيداع (HEAD منفصل)
commands-this-commit = هذا الإيداع
commands-create-worktree-from-2 = إنشاء شجرة عمل من
commands-create-annotated-tag-here = إنشاء وسم مشروح هنا
commands-copy-commit-message = نسخ رسالة الإيداع
commands-copy-link-to-this-commit = نسخ الرابط إلى هذا الإيداع
commands-create-fixup-commit-for-this-commit = إنشاء إيداع إصلاح لهذا الإيداع
commands-commit-the-currently-staged-changes-as = إيداع التغييرات المجهزة حاليًا كتصحيح لـ "{ $summary }"؟
commands-create-fixup = إنشاء إصلاح
commands-create-fixup-commit = إنشاء إيداع إصلاح
commands-rebase-onto-this-commit = إعادة أساس { $branch } على هذا الإيداع
commands-edit-commit-history = تعديل سجل الإيداعات
commands-create-patch-from-commit = إنشاء رقعة من الإيداع
commands-share-a-private-patch = مشاركة رقعة خاصة
commands-push-and-start-a-pull-request = دفع { $branch } وبدء طلب سحب
commands-compare-commit-against-working-directory = مقارنة الإيداع مع دليل العمل
commands-copy-branch-name-2 = نسخ اسم الفرع: { $name }
commands-pin-to-left-2 = تثبيت إلى اليسار: { $name }
commands-unpin-from-left-2 = فك { $name } من اليسار
commands-solo-2 = منفرد: { $name }
commands-select-a-commit-on-the-checked = اختيار إيداع على الفرع المحدد

commands-interactive-rebase-children-of =
    { $count ->
        [zero] إعادة أساس تفاعلية { $count } من أبناء { $sha }
        [two] إعادة أساس تفاعلية { $count } من أبناء { $sha }
        [one] إعادة أساس تفاعلية لـ { $count } child من { $sha }
        [few] إعادة أساس تفاعلية { $count } من أبناء { $sha }
        [many] إعادة أساس تفاعلية { $count } من أبناء { $sha }
       *[other] إعادة أساس تفاعلية { $count } من أبناء { $sha }
    }

commands-interactive-rebase-from-here = إعادة أساس تفاعلية لـ { $branch } من هنا

commands-recompose-commits-with-ai =
    { $count ->
        [zero] إعادة تركيب { $count } إيداعات من هنا مع الذكاء الاصطناعي
        [two] إعادة تركيب { $count } إيداع من هنا مع الذكاء الاصطناعي
        [one] إعادة تركيب { $count } إيداع من هنا مع الذكاء الاصطناعي
        [few] إعادة تركيب { $count } إيداعات من هنا مع الذكاء الاصطناعي
        [many] إعادة تركيب { $count } إيداعًا من هنا باستخدام الذكاء الاصطناعي
       *[other] أعد تركيب { $count } إيداع من هنا باستخدام الذكاء الاصطناعي
    }

commands-squash-into-the-commit-below = دمج في الإيداع أدناه
commands-drop-commit = حذف إيداع
commands-move-commit-up = نقل الإيداع للأعلى
commands-move-commit-down = نقل الإيداع للأسفل
commands-apply-stash = تطبيق حفظ مؤقت
commands-create-branch-from-stash-2 = إنشاء فرع من حفظ مؤقت…
commands-edit-stash-message = تعديل رسالة الحفظ المؤقت
commands-stash-message = رسالة الحفظ المؤقت
commands-delete-stash = حذف حفظ مؤقت
commands-delete-this-stash = حذف هذا الحفظ المؤقت؟
commands-copy-stash-sha = نسخ sha الحفظ المؤقت
commands-apply-stashed-file = تطبيق ملف محفوظ مؤقتًا
commands-restore-file-from-this-commit = استعادة ملف من هذا الإيداع
commands-replace-in-the-working-folder-with = استبدل { $file } في المجلد العامل بإصداره من { $sha }؟ يتم الاحتفاظ بتغييراتك الحالية كنسخة احتياطية يمكنك استعادتها من Actions.
commands-restore-this-file = استعادة هذا الملف؟
commands-unstage = إلغاء التجهيز
commands-stage = تجهيز
commands-stash-file = حفظ ملف مؤقتًا
commands-discard-changes = تجاهل التغييرات
commands-discard-unstaged-changes-to-the-rename = تجاهل التغييرات غير المجهزة لـ { $file }؟ سيبقى إعادة التسمية مجهزة. يمكنك التراجع عن هذا.
commands-discard-all-changes-to-you-can = هل تريد التخلي عن جميع التغييرات إلى { $file }؟ يمكنك إلغاء هذا.
commands-discard = تجاهل التغييرات
commands-discard-changes-2 = تجاهل التغييرات؟
commands-ignore-this-file = تجاهل هذا الملف
commands-ignore-all-files-in = تجاهل جميع الملفات في "{ $folder }"
commands-ignore-all-files-with-extension = تجاهل جميع الملفات ذات الامتداد { $extension }
commands-ignore = تجاهل
commands-ignore-and-stop-tracking = تجاهل ووقف التتبع
commands-track-files-with-git-lfs = تتبع { $extension } ملفا باستخدام Git LFS
commands-create-patch-from-file-changes = إنشاء رقعة من تغييرات الملف
commands-delete-file = حذف الملف
commands-delete-file-2 = حذف الملف
commands-delete-this-file = هل تحذف هذا الملف؟
commands-permanently-delete-from-the-working-directory = هل تريد حذف { $file } نهائيًا من مجلد العمل؟ سيُفقد المحتوى غير المجهّز أو غير المتتبّع. ستبقى التغييرات المجهّزة محفوظة.
commands-lock-file = ملف القفل
commands-unlock-file = إلغاء قفل الملف
commands-track-this-extension-and-require-a = تتبع هذه الامتداد وتطلب قفلًا
commands-git-lfs = Git LFS
commands-open-in-external-diff-tool = افتح في أداة مقارنة خارجية
commands-open-in-external-merge-tool = فتح في أداة دمج خارجية
commands-copy-file-path = نسخ مسار الملف

commands-stage-files =
    { $count ->
        [zero] تجهيز { $count } ملفات
        [two] تجهيز { $count } ملفات
        [one] تجهيز { $count } ملف
        [few] تجهيز { $count } ملفات
        [many] تجهيز { $count } ملفًا
       *[other] تجهيز { $count } ملفًا
    }

commands-unstage-files =
    { $count ->
        [zero] إلغاء تجهيز { $count } ملفات
        [two] إلغاء تجهيز { $count } ملف
        [one] إلغاء تجهيز { $count } ملف
        [few] إلغاء تجهيز { $count } ملفات
        [many] إلغاء تجهيز { $count } ملفًا
       *[other] إلغاء تجهيز { $count } ملفًا
    }

commands-stash-files =
    { $count ->
        [zero] حفظ مؤقت { $count } ملفات
        [two] حفظ مؤقت { $count } ملف
        [one] حفظ مؤقت { $count } ملف
        [few] حفظ مؤقت { $count } ملفات
        [many] حفظ مؤقت { $count } ملفًا
       *[other] حفظ مؤقت { $count } ملفًا
    }

commands-discard-changes-to-files =
    { $count ->
        [zero] تجاهل التغييرات في { $count } ملفات
        [two] تجاهل التغييرات في { $count } ملف
        [one] تجاهل التغييرات في { $count } ملف
        [few] تجاهل التغييرات في { $count } ملفات
        [many] تجاهل التغييرات في { $count } ملف
       *[other] تجاهل التغييرات في { $count } ملفًا
    }

commands-discard-all-changes-to-files =
    { $count ->
        [zero] تجاهل جميع التغييرات في { $count } ملفات؟ يمكنك التراجع عن هذا.
        [two] تجاهل جميع التغييرات في { $count } ملفات؟ يمكنك التراجع عن هذا.
        [one] هل تريد تجاهل جميع التغييرات في { $count } ملف؟ يمكنك التراجع عن هذا.
        [few] هل تريد التخلص من جميع التغييرات في { $count } ملفات؟ يمكنك التراجع عن هذا.
        [many] هل تريد التخلص من جميع التغييرات في { $count } ملفًا؟ يمكنك التراجع عن هذا.
       *[other] هل تريد التخلص من جميع التغييرات في { $count } ملفًا؟ يمكنك التراجع عن هذا.
    }

commands-delete-files =
    { $count ->
        [zero] حذف { $count } ملفات
        [two] حذف { $count } ملف
        [one] حذف { $count } ملف
        [few] حذف { $count } ملفات
        [many] حذف { $count } ملف
       *[other] حذف { $count } ملف
    }

commands-delete-these-files = هل تحذف هذه الملفات؟

commands-permanently-delete-files =
    { $count ->
        [zero] حذف { $count } ملفات بشكل دائم من دليل العمل؟
        [two] حذف { $count } ملف بشكل دائم من دليل العمل؟
        [one] حذف { $count } ملف بشكل دائم من دليل العمل؟
        [few] حذف { $count } ملفات بشكل دائم من دليل العمل؟
        [many] حذف { $count } ملفًا بشكل دائم من دليل العمل؟
       *[other] حذف { $count } ملف بشكل دائم من دليل العمل؟
    }

commands-delete-files-2 = حذف ملفات
commands-copy-file-paths = نسخ مسارات الملفات
commands-copy-file-contents-to-clipboard = نسخ محتويات الملف إلى الحافظة
commands-open-in = فتح في { $editor }
commands-open-file-in-default-program = فتح الملف في البرنامج الافتراضي
commands-file-history-2 = سجل الملفات
commands-containing-folder-history = سجل تاريخ المجلد
commands-repo-actions = إجراءات المستودع
commands-navigation = الملاحة
commands-command-palette = لوحة الأوامر
commands-ui = UI
commands-fetch-all = جلب الكل
commands-pull = سحب
commands-push = دفع
commands-create-branch = إنشاء فرع
commands-checkout = تبديل
commands-switch-branch = التبديل إلى فرع
commands-branch-actions = إجراءات الفرع
commands-merge-rebase-fast-forward-compare-branches = دمج إعادة أساس سريع مقارنة الفروع سحب وإفلات
commands-create-tag = إنشاء وسم
commands-stash = حفظ مؤقت
commands-stash-and-keep-staged-changes = الحفظ المؤقت مع الاحتفاظ بالتغييرات المجهّزة
commands-stash-untracked-files-only = حفظ الملفات غير المتتبعة فقط مؤقتًا
commands-pop-stash = Stash pop
commands-stage-all-changes = تجهيز الكل
commands-unstage-all-changes = إلغاء تجهيز الكل
commands-discard-all-changes = تجاهل كل التغييرات
commands-reset-hard-all = إعادة تعيين شامل (hard reset all)
commands-undo = تراجع
commands-redo = إعادة
commands-focus-commit-message = التركيز على رسالة الإيداع
commands-view-working-directory-changes-wip = عرض تغييرات دليل العمل wip
commands-search-commits = البحث في الإيداعات
commands-review-commit-ai-context = مراجعة سياق الإيداع بالذكاء الاصطناعي
commands-file-history = سجل الملفات
commands-history = السجل
commands-blame = تتبع (blame)
commands-open-repo-in-vs-code = فتح المستودع في VS Code
commands-command-line-console = لوحة سطر الأوامر
commands-open-external-terminal = فتح الطرفية الخارجية
commands-folder-explorer-finder = مستكشف المجلد
commands-open-in-file-manager = افتح في مدير الملفات
commands-open-in-external-diff-merge-tool = افتح في أداة المقارنة/ الدمج الخارجية
commands-configure-gitflow = تكوين Gitflow
commands-configure-lfs = تكوين lfs
commands-initialize-lfs-on-this-repo = تشغيل LFS على هذا المستودع
commands-prune-lfs-storage = تقليم تخزين lfs
commands-review-git-lfs-cache-cleanup = مراجعة تنظيف ذاكرة التخزين المؤقت لـ Git LFS
commands-configure-commit-signing = تهيئة توقيع الإيداع
commands-gpg-ssh-accounts-identity = هوية حسابات gpg ssh
commands-add-remote = إضافة مستودع بعيد
commands-set-upstream = تعيين المصدر
commands-add-a-new-worktree = إضافة شجرة عمل جديدة
commands-add-submodule = إضافة مستودع فرعي
commands-compare-commit-ranges = مقارنة نطاقات الإيداعات
commands-repository-maintenance = صيانة المستودع
commands-go-to-head = الانتقال إلى HEAD
commands-go-to-line = الانتقال إلى السطر
commands-next-change = التغيير التالي
commands-previous-change = التغيير السابق
commands-fetch-more-repository-history = جلب المزيد من سجل المستودع
commands-recover-commits-from-reflog = استعادة الإيداعات من reflog
commands-clean-up-local-branches = تنظيف الفروع المحلية
commands-github-gitlab-bitbucket-azure-jira-trello = ربط github gitlab bitbucket azure jira trello
commands-integrations = التكاملات
commands-sparse-checkout = الفحص المتناثر
commands-new-tab = علامة تبويب جديدة
commands-close-tab = إغلاق علامة التبويب
commands-reopen-closed-tab = إعادة فتح علامة التبويب المغلقة
commands-open-tabs-list = قائمة العلامات المفتوحة
commands-jump-to-the-next-open-tab = الانتقال إلى علامة التبويب التالية المفتوحة
commands-jump-to-the-previous-open-tab = الانتقال إلى علامة التبويب المفتوحة السابقة
commands-move-tab-left = نقل علامة التبويب إلى اليسار
commands-reorder-rearrange = إعادة ترتيب
commands-move-tab-right = نقل علامة التبويب إلى اليمين
commands-select-tab-1 = تحديد علامة التبويب 1
commands-select-tab-2 = تحديد علامة التبويب 2
commands-select-tab-3 = اختر علامة التبويب 3
commands-select-tab-4 = اختر علامة التبويب 4
commands-select-tab-5 = اختر علامة التبويب 5
commands-select-tab-6 = اختر علامة التبويب 6
commands-select-tab-7 = اختر علامة التبويب 7
commands-select-tab-8 = اختر علامة التبويب 8
commands-select-tab-9 = اختر علامة التبويب 9
commands-open-repo = فتح مستودع
commands-search-for-a-repository-to-open = البحث عن مستودع لفتحه
commands-clone-repo = استنساخ مستودع
commands-init-repo = إنشاء مستودع
commands-initialize-create = تهيئة إنشاء
commands-open-workspaces = فتح أشجار العمل
commands-manage-workspaces = إدارة مساحات العمل
commands-workspace-group-repositories-create-delete-expor = مجموعة مساحة عمل المستودعات إنشاء حذف تصدير
commands-open-repo-management = فتح إدارة المستودعات
commands-repositories-favorites-recent-fetch-all-pull = مفضلات المستودعات جلب حديث الكل سحب الكل
commands-open-favorite-repo-1 = افتح المستودع المفضل 1
commands-open-favorite-repo-2 = افتح المستودع المفضل 2
commands-open-favorite-repo-3 = افتح المستودع المفضل 3
commands-open-favorite-repo-4 = فتح المستودع المفضل 4
commands-open-favorite-repo-5 = فتح المستودع المفضل 5
commands-open-favorite-repo-6 = فتح المستودع المفضل 6
commands-open-favorite-repo-7 = فتح المستودع المفضل 7
commands-open-favorite-repo-8 = فتح المستودع المفضل 8
commands-open-favorite-repo-9 = فتح المستودع المفضل 9
commands-toggle-command-palette = تبديل لوحة الأوامر
commands-toggle-left-panel = تغير لوحة اليسار
commands-toggle-commit-details-panel = تبديل لوحة تفاصيل الإيداع
commands-in-app-terminal-command-line-console = أجهزة تشغيل سطر الأوامر في التطبيقات الطرفية
commands-toggle-terminal-panel = تغير لوحة المحطة الطرفية
commands-new-terminal-tab = علامة تبويب جديدة
commands-close-terminal-tab = إغلاق علامة التبويب المحطة الطرفية
commands-next-terminal-tab = علامة التبويب التالية للطرفية
commands-previous-terminal-tab = علامة التبويب السابقة
commands-select-terminal-tab-1 = انقر فوق علامة التبويب 1
commands-select-terminal-tab-2 = انقر على علامة التبويب 2
commands-select-terminal-tab-3 = انقر على علامة التبويب 3
commands-select-terminal-tab-4 = انقر على علامة التبويب 4
commands-select-terminal-tab-5 = انقر على علامة التبويب 5
commands-select-terminal-tab-6 = انقر على علامة التبويب 6
commands-select-terminal-tab-7 = انقر على علامة التبويب 7
commands-select-terminal-tab-8 = انقر على علامة التبويب 8
commands-select-terminal-tab-9 = انقر على علامة التبويب 9
commands-increase-zoom = زيادة التكبير
commands-decrease-zoom = تقليل التكبير
commands-reset-zoom = إعادة تعيين التكبير
commands-toggle-toolbar-labels = تبديل تسميات شريط الأدوات
commands-toggle-menus-in-title-bar = تبديل القوائم في شريط العنوان
commands-switch-theme = تبديل المظهر
commands-switch-to-profile = التبديل إلى الملف الشخصي
commands-keyboard-shortcuts = اختصارات لوحة المفاتيح
commands-preferences-options = خيارات الأفضليات
commands-settings = الإعدادات
commands-activity-log = سجل النشاط
commands-logs = السجلات
commands-filter-the-left-panel = مرشح اللوح الأيسر
commands-toggle-full-screen = تفعيل/إلغاء الشاشة الكاملة
commands-global = عام
commands-repository = مستودع
commands-terminal = الطرفية
commands-open-a-repository-first = فتح مستودع أولاً
commands-open-a-files-changes-first = افتح تغييرات الملف أولاً
commands-external-comparison-of-saved-commits-ranges = لا يتوفر مقارنة خارجية للإيداعات المحفوظة والنطاقات وStashes. استخدم الاختلاف داخل التطبيق لهذا التحديد.
commands-there-is-no-favorite-repository = لا يوجد مستودع مفضل { $number }.
commands-editor-ide = { $group } محرراً
commands-open-repo-in = فتح المستودع في { $name }
commands-local-branch = الفرع المحلي
commands-remote-branch = الفرع النائي
commands-tag = وسم
commands-current-choice = الوظائف الحالية
commands-workspace = مساحة العمل

commands-workspace-repositories =
    { $count ->
        [zero] { $count } مستودعات
        [two] { $count } مستودعات
        [one] { $count } مستودع
        [few] { $count } مستودعات
        [many] { $count } مستودعًا
       *[other] { $count } مستودعًا
    }

commands-local = محلي
commands-remote = بعيد
commands-branches = الفروع
commands-tags = الوسوم
commands-files = الملفات
commands-search-for-commands-and-actions-e = البحث عن الأوامر والإجراءات (مثل فتح مستودع)
commands-search-for-a-branch-to-checkout = البحث عن فرع للتنقل إليه
commands-choose-the-source-branch = اختار فرع المصدر
commands-choose-the-target-branch-or-tag = اختار الفرع المستهدف أو الوسم
commands-search-for-a-file-to-view = البحث عن ملف لعرض سجله / blame
commands-search-for-a-file-to-view-2 = البحث عن ملف لعرض من قام بماذا (أي blame الخاص به)
commands-search-for-a-theme-to-switch = ابحث عن سمة للتبديل إليها
commands-search-for-a-profile-to-switch = ابحث عن ملف شخصي للتبديل إليه
commands-search-for-a-workspace-to-open = البحث عن حيز عمل لفتحه
commands-loading-files = تحميل الملفات…
commands-no-matches = لا توجد مطابقات
commands-filter-shortcuts-f = اختصارات التصفية ({ $menu } + F)
commands-preview-default-for = القيمة الافتراضية لـ { $command }
commands-reset = إعادة تعيين
commands-press-keys = اضغط مفاتيح…
commands-click-then-press-the-new-keys = انقر ثم اضغط على المفاتيح الجديدة (ESC لإلغاء، Backspace لإزالة)
commands-same-scope-conflict = تعارض في نفس النطاق
commands-context-overlap = تداخل السياق
commands-available-throughout-gitcraft-including-its-text = متاح في GitCraft، بما في ذلك حقول النص.
commands-available-throughout-gitcraft-when-a-text = متاح طوال GitCraft عندما لا يكون هناك تركيز على حقل نصي.
commands-requires-an-open-repository-editor-shortcuts = يتطلب مستودع مفتوح. اختصارات المحرر تأخذ الأولوية عندما تتعامل لوحة المفاتيح مع المفتاح.
commands-controls-the-built-in-terminal-for = يتحكم في المحطة الطرفية المدمجة للمستودع النشط.

commands-also-assigned-to =
    { $scope }
    { $hint }

    مُعيّن أيضًا لـ
    { $others }

commands-no-shortcut = لا اختصار
commands-default = الافتراضي · { $shortcut }
commands-restore-default = استعادة الافتراضي
commands-cancel = إلغاء
commands-default-also-assigned-to = خصصت أيضا لـ { $overlaps }
commands-built-in = مدمج
commands-select-a-graph-row = انتقِ صفاً في الرسم البياني
commands-stage-or-unstage-the-file-in = تجهيز أو إلغاء تجهيز الملف في الاختلاف
commands-save-file-edits = حفظ تعديلات الملف
commands-custom-shortcuts-need-ctrl-alt-or = الاختصارات الشخصية تحتاج إلى Ctrl أو Alt أو تعديل المنصة (أو مفتاح F).
commands-arrow-keys-or-j-k = ↑ / ↓ أو J / K
commands-home-end-keys = Home / End
commands-select-the-first-or-last-graph-row = انتقِ الصف الأول أو الأخير من الصفوف المحملة في الرسم البياني
commands-clear-the-graph-selection-or-close = مسح اختيار الرسم البياني أو إغلاق العرض النشط
commands-commit-from-the-summary-or-description = إيداع من الملخص أو الوصف

commands-discard-review-details =
    { $prompt }

    { $items }

commands-discard-inverse-preview =
    التغييرات التي ستطبق على { $file } (+ يستعيد سطراً، - يحذف سطراً)

    { $changes }

commands-discard-preview-limited = تم اختصار العرض المسبق. يشمل الإجراء الاختيار الكامل.
commands-select-the-line-in-the-file-editor = انقر على السطر في محرر الملف، ثم انقر على التالي
commands-insert-a-line-below-or-above-in-the = إدراج سطر أسفل أو فوق في محرر الملف
commands-indent-or-outdent-lines-in-the-file = تمديد أو توسيع خطوط في محرر الملفات
commands-expand-or-shrink-the-selection-in-the = توسيع أو تقليص الاختيار في محرر الملفات

commands-discard-inverse-with-mode =
    حذف هذه الأسطر في { $file } يعكس أيضًا تغيير وضع الملف التالي.
    { $mode }

    أسطر للاستعادة (+) أو الحذف (-)
    { $changes }
