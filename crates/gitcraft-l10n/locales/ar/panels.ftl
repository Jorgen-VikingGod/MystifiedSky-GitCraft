panels-ai-notes = ملاحظات الذكاء الاصطناعي ({ $count })
panels-local-branches = الفروع المحلية
panels-remotes = المستودعات البعيدة
panels-worktrees = أشجار العمل
panels-stashes = التغييرات المحفوظة مؤقتًا
panels-patches = الرُّقع
panels-pull-requests = طلبات السحب
panels-issues = المشكلات
panels-teams-and-conflict-prevention = الأفرقة ومنع نشوب النزاعات
panels-tags = الوسوم
panels-submodules = المستودعات الفرعية
panels-sidebar-sections = أقسام الشريط الجانبي
panels-choose-which-sections-appear-and-set = اختار الأقسام التي ستظهر وحدد ترتيبها. يمكن أن تعيد التحذيرات النشطة قسماً.

panels-move-section =
    { $direction ->
        [up] نقل { $section } للأعلى
       *[down] نقل { $section } للأسفل
    }

panels-reset-to-default = إعادة التعيين إلى الافتراضي
panels-done = تم
panels-collapse-panel-ctrl-j = لوحة الطي (Ctrl+J)
panels-agents = الوكلاء
panels-list = قائمة
panels-loading = التحميل…
panels-viewing = العرض
panels-customize-sidebar-sections = تعديل أقسام الشريط الجانبي
panels-filter-ctrl-alt-f = تصفية (Ctrl + Alt + f)
panels-clean-up-local-branches = تنظيف الفروع المحلية
panels-local-heading = محلي
panels-add-a-remote = إضافة جهاز عن بعد
panels-remote-heading = بعيد
panels-fetch = جلب { $remote }
panels-remote-details-for = تفاصيل عن بعد لـ { $remote }
panels-open-remote = فتح عن بعد: { $remote }
panels-hide-all-remote-branches = إخفاء جميع الفروع { $remote }
panels-show-all-remote-branches = الفروع الـ { $remote } جميعها
panels-remove = تحذف { $remote }
panels-add-a-new-worktree = إضافة شجرة عمل جديدة
panels-worktrees-heading = أشجار العمل
panels-main-worktree = شجرة العمل main
panels-open-worktree = فتح شجرة العمل
panels-lock-worktree = قفل شجرة العمل
panels-unlock-worktree = إلغاء قفل شجرة العمل
panels-remove-worktree = إزالة شجرة العمل
panels-remove-worktree-and-delete-branch = إزالة شجرة العمل وحذف الفرع…
panels-gitflow-settings = إعدادات Gitflow
panels-start-feature = بدء ميزة
panels-start-hotfix = بدء إصلاح عاجل
panels-start-release = بدء إصدار

panels-right-click-to-finish-gitflow =
    { $kind ->
        [feature] انقر بزر الماوس الأيمن لإنهاء هذه الخاصية
        [release] انقر بزر الماوس الأيمن لإنهاء هذا الإصدار
       *[hotfix] انقر بزر الماوس الأيمن لإنهاء هذا التصحيح
    }

panels-finish = إنهاء { $branch }
panels-stop-tracking = وقف التعقب { $pattern }
panels-another-user = مستخدم آخر
panels-you = أنت
panels-locked-by = مقفل بواسطة { $owner }
panels-unlock = فك القفل { $file }
panels-force-unlock = إلغاء القفل بالقوة
panels-force-unlock-2 = إلغاء القفل بالقوة
panels-force-unlock-this-file = إلغاء قفل هذا الملف؟
panels-remove-the-git-lfs-lock-on = إزالة قفل Git LFS على { $file }؟
panels-could-not-verify-git-lfs-locks = لم يكن من الممكن التحقق من قفل Git LFS.
panels-no-patterns-tracked-yet-right-click = لا توجد أنماط متتبعة بعد. انقر بزر الماوس الأيمن على ملف لتتبع نوعه باستخدام LFS.
panels-stashes-heading = التغييرات المحفوظة مؤقتًا
panels-patches-heading = الرُّقع
panels-save-uncommitted-changes-as-a-patch = حفظ التغييرات غير الملتزم بها كمعالجة…
panels-apply-a-patch-file = تطبيق ملف رقع…
panels-share-a-private-patch = مشاركة رقعة خاصة…
panels-teams-heading = الفرق
panels-checking-for-conflicts = التحقق من التعارضات…
panels-conflict-prevention-is-off-for-this = منع التعارضات معطل لهذا المستودع.
panels-merge-target = دمج الهدف { $target }
panels-last-checked = آخر تحقق { $time }
panels-no-conflicts-in-the-committed-changes = لا توجد تنازع في التغييرات الملتزم بها.
panels-potential-conflicts-in-committed-changes-pick = تعارضات محتملة في التغييرات الملتزمة. اختر ملفًا لمقارنة كلا الرؤوس.
panels-compare = مقارنة
panels-compare-with = مقارنة { $file } بـ { $target }
panels-compare-2 = قارن { $file }
panels-tags-heading = الوسوم
panels-add-submodule = إضافة مستودع فرعي
panels-submodules-heading = المستودعات الفرعية
panels-this-submodule-is-in-sync-with = هذا المستودع الفرعي متزامن مع مستودعك.
panels-this-submodule-is-out-of-sync = هذا المستودع الفرعي غير متزامن مع مستودعك.
panels-your-submodule-directory-has-not-been = لم يتم تمهيد دليل الوحدات الفرعية الخاص بك.
panels-this-submodule-has-a-conflict = هذا المستودع الفرعي به تعارض.
panels-inspect-submodule = فحص المستودع الفرعي
panels-open-submodule = فتح المستودع الفرعي: { $path }
panels-initialize = تهيئة { $path }
panels-update = تحديث { $path }
panels-delete-this-submodule = حذف هذا المستودع الفرعي
panels-remove-2 = إزالة
panels-remove-local-changes-must-be-committed = هل تريد حذف { $path }؟ يجب أن تكون التغييرات المحلية مُرتكبة (committed)، أو محفوظة مؤقتًا (stashed)، أو مؤرشفة أولاً.
panels-remove-this-submodule = إزالة هذا المستودع الفرعي؟
panels-upstream-gone = المصدر الأصلي مفقود
panels-hide-in-the-graph = إخفاء في الرسم البياني
panels-show-in-the-graph = أظهر في الرسم البياني
panels-the-upstream-branch-no-longer-exists = الفرع الأعلى { $upstream } لم يعد موجودًا محليًا. جلب مع التقليم أو تعيين فرع أعلى جديد.
panels-checked-out = تم التحقق من الخروج
panels-double-click-to-open-its-worktree = انقر نقرًا مزدوجًا لفتح شجرة العمل الخاصة به
panels-double-click-to-check-out-and = انقر مرتين للتحقق من الفرع المحلي وتقدمه بسرعة إذا كان متخلفاً
panels-double-click-to-checkout = انقر نقرًا مزدوجًا للتنقل

panels-hide-all =
    { $what ->
        [local] إخفاء جميع الفروع المحلية
        [remote] إخفاء جميع المستودعات البعيدة
       *[tag] إخفاء جميع الوسوم
    }

panels-show-all =
    { $what ->
        [local] إظهار جميع الفروع المحلية
        [remote] إظهار جميع المستودعات البعيدة
       *[tag] إظهار جميع الوسوم
    }

panels-local = محلي
panels-remote = بعيد
panels-pull-requests-2 = طلبات السحب
panels-teams = الفرق
panels-expand-panel-ctrl-j = توسيع اللوحة (Ctrl+J)
panels-focus-section = قسم التركيز { $section }
panels-restore-sidebar-sections = استعادة أقسام الشريط الجانبي
panels-no-matching-files = لا يوجد ملفات متطابقة.
panels-this-folder-is-empty = هذا المجلد فارغ.
panels-loading-files = تحميل الملفات…
panels-all-changes = جميع التغييرات
panels-tracked-changes-only = تتبع التغييرات فقط
panels-keep-staged-changes = الاحتفاظ بالتغييرات المجهّزة
panels-untracked-files-only = الملفات غير المتتبعة فقط
panels-include-staged-unstaged-and-untracked-files = تضمين الملفات المجهزة وغير المجهزة وغير المتتبعة.
panels-new-untracked-files-stay-in-the = تبقى الملفات الجديدة غير المتتبعة في مجلد العمل.
panels-stash-changes-and-new-files-while = حفظ التغييرات والملفات الجديدة مع الإبقاء على التغييرات المجهزة في مكانها.
panels-leave-tracked-edits-and-the-index = اترك التحرير المتتبع والفهرس في مكانهما.

panels-a-file-with-staged-and-unstaged =
    { "" }
    يظهر ملف به تغييرات مجهزة وغير مجهزة في كلا العدّين.

panels-discard-summary =
    { $count ->
        [zero] { $count } ملفات متأثرة
        [two] { $count } ملف متأثر
        [one] { $count } ملف متأثر
        [few] { $count } ملفات متأثرة
        [many] { $count } ملف متأثر
       *[other] { $count } ملف متأثر
    }

    مجهّزة  { $staged }
    غير مجهّزة  { $unstaged }
    غير متتبعة  { $untracked }{ $overlap }

    استخدم التراجع أو النسخ الاحتياطي للتخلص منها في الإجراءات لاستعادة الملفات.

panels-resolve-the-files-to-keep-the = حل الملفات للاحتفاظ بالتغييرات المُعاد تطبيقها.
panels-stash-pop-stopped-on-conflicts = توقف استخراج من حفظ مؤقت بسبب تعارضات
panels-stash-apply-stopped-on-conflicts = توقف تطبيق حفظ مؤقت بسبب تعارضات
panels-resolve-the-files-on-the-new = حل الملفات على الفرع الجديد.
panels-stash-branch-stopped-on-conflicts = توقف فرع حفظ مؤقت بسبب تعارضات
panels-pull-completed-with-autostash-conflicts = سحب مكتمل مع تعارضات التخزين المؤقت التلقائي
panels-the-upstream-changes-are-on-the = التغييرات الأصلية في الفرع. حل التغييرات المحلية التي أعاد Git تطبيقها.
panels-other-conflicts-remain = استمرار الصراعات الأخرى
panels-stash-conflicts-resolved = تم حل تعارضات حفظ مؤقت

panels-recovery-summary =
    { $scope ->
        [stash] مسارات الحفظ المؤقت · { $unresolved } غير محلول · { $staged } مجهز · { $unstaged } غير مجهز
       *[conflict] مسارات التعارض · { $unresolved } غير محلول · { $staged } مجهز · { $unstaged } غير مجهز
    }

panels-retained-stash = حفظ مؤقت محفوظ · { $sha }· { $message }
panels-check-stashes-for-the-copy-git = تحقق من الحفظ المؤقتات للحصول على النسخة التي حفظها Git بعد التعارض.
panels-the-original-stash-is-absent-from = الحفظ المؤقت الأصلي غائب من قائمة الحفظ المؤقتات الحالية.

panels-review-resolved-stash-paths =
    { $count ->
        [zero] راجع { $count } مسارات محلولة وأي تغييرات أخرى تم تطبيقها قبل الالتزام أو حذف الحفظ المؤقت.
        [two] راجع { $count } مسارات محلولة وأي تغييرات أخرى تم تطبيقها قبل الالتزام أو حذف الحفظ المؤقت.
        [one] راجع { $count } مسار محلول وأي تغييرات أخرى مطبقة قبل الالتزام أو حذف الحفظ المؤقت.
        [few] راجع { $count } مسارات مُحلَّلة وأي تغييرات أخرى مُطبَّقة قبل إيداع أو حذف الحفظ المؤقت.
        [many] راجع { $count } مسارًا مُحلَّلًا وأي تغييرات أخرى مُطبَّقة قبل إيداع أو حذف الحفظ المؤقت.
       *[other] راجع { $count } مسارًا مُحلَّلًا وأي تغييرات أخرى مُطبَّقة قبل إيداع أو حذف الحفظ المؤقت.
    }

panels-review-stash = مراجعة حفظ مؤقت
panels-dismiss = تجاهل
panels-partially-staged = مجهّز جزئيًا
panels-partially-staged-2 = { $path } (مجهّز جزئيًا)

panels-partially-staged-this-file-has-staged =
    { "" }
    مُجهز جزئيًا · يحتوي هذا الملف على تغييرات مُجهزة وغير مُجهزة.

panels-collapse-all = طي الكل
panels-expand-all = توسيع الكل

panels-file-changes-in-working-directory =
    { $count ->
        [zero] { $count } تغييرات في دليل العمل
        [two] { $count } تغييرات في دليل العمل
        [one] تغيير { $count } ملف في دليل العمل
        [few] { $count } تغييرات في الملفات في دليل العمل.
        [many] { $count } تغييرًا في الملفات في دليل العمل.
       *[other] { $count } تغييرًا في دليل العمل
    }

panels-view-changes = عرض التغييرات
panels-back-to-history = العودة إلى التاريخ
panels-move-to-bottom = الانتقال للأسفل
panels-move-to-right = تحرك إلى اليمين
panels-recompose-with-ai = إعادة التكوين بالذكاء الاصطناعي
panels-sorted-by-path-click-to-sort = مرتب حسب المسار (انقر للفرز حسب الحالة).
panels-sorted-by-status-click-to-sort = مرتب حسب الحالة (انقر للفرز حسب المسار).
panels-path = المسار
panels-tree = شجرة
panels-resolve-the-conflicts-or-abort-the = حل التنازع أو إلغاء العملية قبل التخلي عن التغييرات.
panels-checking-discard = التحقق من التغييرات للإلغاء…
panels-review-discard = مراجعة التخلص
panels-discard-all = التخلص من الكل
panels-discard-all-changes = التخلص من جميع التغييرات؟
panels-cannot-preview-discard = لا يمكن مسح التخلص
panels-check-again = تحقق مرة أخرى
panels-close = إغلاق
panels-pulled-branch = فرع تم سحبه
panels-stashed-local-changes = تغييرات محلية محفوظة مؤقتًا
panels-current-changes = التغييرات الحالية
panels-stashed-changes = التغييرات المحفوظة مؤقتًا
panels-discard-all-changes-2 = تجاهل كل التغييرات

panels-file-changes-on-branch =
    { $count ->
        [zero] { $count } تغيير ملف على
        [two] { $count } تغيير ملف على
        [one] عدد تغييرات الملفات: { $count } في
        [few] { $count } تغييرات ملفات على
        [many] { $count } تغيير ملفات على
       *[other] { $count } تغيير ملفات على
    }

panels-compose-commits-with-ai = إنشاء إيداعات مع الذكاء الاصطناعي
panels-conflicts-in-progress = تعارضات قيد التقدم

panels-file-conflicts-were-found =
    { $count ->
        [one] عُثر على تضارب في الملف
        [few] عُثر على { $count } حالات تضارب في الملفات
        [many] عُثر على { $count } تضارباً في الملفات
       *[other] عُثر على { $count } تضارباً في الملفات
    }

panels-conflicted-files = الملفات المتضاربة ({ $count })
panels-mark-all-resolved = تمييز الكل كحل
panels-current = الحالية
panels-incoming = الواردة
panels-take-current = استخدام النسخة الحالية ({ $branch })
panels-take-incoming = استخدام النسخة الواردة ({ $branch })
panels-open-in-the-merge-tool = فتح في أداة الدمج
panels-mark-resolved = تمييز كحل
panels-filter-changed-files = تصفية الملفات المتغيرة
panels-clear = مسح
panels-files-shown-of-total = { $label } ({ $shown } من { $total })
panels-unstaged-files = الملفات غير المجهزة
panels-stage-all-including-hidden = جهّز جميع التغييرات، بما في ذلك الملفات المخفية بواسطة الفلتر
panels-stage-all = تجهيز الكل
panels-stage-all-changes = تجهيز الكل
panels-no-unstaged-changes = لا توجد تغييرات غير مجهزة
panels-no-unstaged-files-match-the-filter = لا تتطابق الملفات غير المجهزة مع الفلتر
panels-working-directory-clean = دليل العمل نظيف
panels-stage-file = تجهيز الملف
panels-staged-files = الملفات المجهزة
panels-unstage-all-including-hidden = ألغِ تجهيز جميع التغييرات، بما في ذلك الملفات المخفية بواسطة الفلتر
panels-unstage-all = إلغاء تجهيز الكل
panels-unstage-all-changes = إلغاء تجهيز الكل
panels-unstage-file = إلغاء تجهيز الملف
panels-no-staged-files-match-the-filter = لا تتطابق الملفات المجهزة مع الفلتر
panels-commit = إيداع
panels-patch = تصحيح (Patch)
panels-stash = حفظ مؤقت
panels-amend-previous-commit-option = تعديل الإيداع السابق
panels-generate-a-commit-message-with-ai = إنشاء رسالة إيداع باستخدام الذكاء الاصطناعي
panels-review-ai-context = استعراض سياق الذكاء الاصطناعي…
panels-could-not-generate-a-commit-message = تعذر إنشاء رسالة إيداع. { $error }
panels-copy-error = خطأ في النسخ
panels-ai-settings = إعدادات الذكاء الاصطناعي
panels-share-your-uncommitted-changes-as-a = شارك تغييراتك غير المُلتزَم بها كملف .patch، دون دفع فرع. يجب تجهيز الملفات غير المُتتبعة أولاً. يمكن لأي شخص تطبيقه باستخدام GitCraft أو git apply.
panels-stash-title = عنوان حفظ مؤقت (Stash)
panels-name-the-stash-with-ai = تسمية الحفظ المؤقت بالذكاء الاصطناعي
panels-commit-options = خيارات الإيداع (Commit)
panels-compose-with-ai = التكوين مع الذكاء الاصطناعي
panels-split-your-changes-into-focused-commits = قسّم تغييراتك إلى إيداعات مركزة باستخدام الذكاء الاصطناعي.
panels-explain-the-working-changes-with-ai = شرح التغييرات في العمل مع الذكاء الاصطناعي
panels-unavailable = غير متاح
panels-git-default-key = مفتاح Git الافتراضي
panels-off = إيقاف
panels-author = المؤلف · { $author }
panels-this-amend-keeps-as-the-author = هذا التعديل يحفظ { $author } كمؤلف.
panels-signing = التوقيع · { $signing }

panels-effective-git-signing-configuration-for-this =
    إعداد توقيع Git الفعّال لهذا شجرة العمل
    { $signing }

panels-reading-git-identity = قراءة هوية Git…
panels-push-after-committing = الدفع بعد الإيداع
panels-co-authors = المؤلفون المشاركون:
panels-adds-a-co-authored-by-line = يضيف سطر Co-authored-by لكل شخص. افصل بين الأشخاص بالفاصلة الإنجليزية (,).
panels-name-email = الاسم <البريد الإلكتروني>, …
panels-skip-git-hooks = تخطي خطافات Git
panels-add-a-signed-off-by-trailer = إضافة سطر Signed-off-by باستخدام هوية Git الخاصة بك
panels-sign-off-dco = إضافة إقرار المنشأ (DCO, Signed-off-by)
panels-amend-message-only = تعديل الرسالة فقط
panels-staged-unstaged-stay = { $staged } مُجهز · { $unstaged } غير مُجهز يبقى
panels-commit-includes-the-staged-changes-unstaged = يتضمن الإيداع التغييرات المجهزة. تبقى التعديلات غير المجهزة والملفات غير المتتبعة في مجلد العمل.
panels-scope = النطاق
panels-waiting-for-git = انتظار Git
panels-no-tracked-changes-for-a-patch = لا توجد تغييرات متتبعة لمعالجة
panels-save-patch = حفظ التصحيح (Patch)
panels-no-changes-in-this-scope = لا تغيير في هذا النطاق

panels-stash-changes-to-files =
    { $count ->
        [zero] حفظ التغييرات في { $count } ملفات
        [two] حفظ التغييرات في { $count } ملفات
        [one] حفظ التغييرات في { $count } ملف
        [few] حفظ التغييرات في { $count } ملفات
        [many] حفظ التغييرات في { $count } ملفًا
       *[other] حفظ التغييرات في { $count } ملفًا
    }

panels-resolve-conflicts-to-commit =
    { $count ->
        [zero] حل { $count } تعارضات للإيداع
        [two] حل { $count } تعارضات للإيداع
        [one] حل { $count } تعارض للإيداع
        [few] حل { $count } تعارضات للإيداع
        [many] حل { $count } تعارضًا للإيداع
       *[other] حل { $count } تعارضًا للإيداع
    }

panels-commit-and-merge = إيداع ودمج
panels-no-changes-to-commit = لا تغييرات للالتزام بها
panels-stage-files-to-commit = تجهيز الملفات للإيداع
panels-type-a-message-to-commit = كتابة رسالة للإيداع
panels-amend-previous-commit = تعديل الإيداع السابق
panels-amend-previous-commit-and-push = تعديل الإيداع السابق والدفع

panels-commit-changes-to-files =
    { $count ->
        [zero] إيداع التغييرات في { $count } ملف
        [two] إيداع التغييرات في { $count } ملف
        [one] إيداع التغييرات في { $count } ملف
        [few] إيداع التغييرات في { $count } ملفات
        [many] إيداع التغييرات في { $count } ملفًا
       *[other] إيداع التغييرات في { $count } ملفًا
    }

panels-commit-changes-to-files-and-push =
    { $count ->
        [zero] إيداع التغييرات في { $count } ملف والدفع
        [two] إيداع التغييرات في { $count } ملف والدفع
        [one] إيداع التغييرات في { $count } ملف والدفع
        [few] إيداع التغييرات في { $count } ملفات والدفع
        [many] إيداع التغييرات في { $count } ملفًا والدفع
       *[other] إيداع التغييرات في { $count } ملفًا والدفع
    }

panels-wait-for-the-running-commit-to = انتظر حتى ينتهي الإيداع الجاري قبل الإيداع مرة أخرى.
panels-resolve-and-stage-every-conflicted-file = حل وتجهيز كل ملف متضارب قبل الإيداع.
panels-amend-a-published-commit = تعديل إيداع منشور؟
panels-this-commit-is-already-on-its = هذا الإيداع موجود بالفعل على فرع المصدر الخاص به. التعديل عليه يغير معرّفه وقد يتطلب دفع إجباري.
panels-amend-commit = تعديل الإيداع
panels-filter-visible-files = تصفية الملفات المرئية
panels-retry-folder-load = إعادة محاولة تحميل المجلد
panels-submodule-at = مستودع فرعي في { $commit }
panels-this-path-contains-bytes-outside-utf = يحتوي هذا المسار على بايت خارج UTF-8 ولا يمكن فتحه.
panels-loading-commit = تحميل إيداع…
panels-commit-label = إيداع:
panels-copy-commit-sha = نسخ تجزئة الإيداع
panels-close-esc = إغلاق (Esc)
panels-explain-this-commit-with-ai = شرح هذا الإيداع بواسطة الذكاء الاصطناعي
panels-verified-signature = توقيع مُتحقق منه
panels-bad-signature = توقيع سيء
panels-valid-signature-unknown-trust = توقيع صحيح، ثقة غير معروفة
panels-expired-signature = توقيع انتهت مدته
panels-signature-key-expired = انتهت صلاحية مفتاح التوقيع
panels-signature-key-revoked = مفاتيح توقيع ملغاة
panels-signature-could-not-be-checked = لم يتسن التحقق من التوقيع
panels-authored-date = مؤلف { $date }
panels-based-on = استنادا إلى
panels-parent = الأب
panels-more-parents = + { $count } المزيد
panels-compare-with-2 = قارن مع
panels-parent-2 = الوالد { $number } · { $sha }
panels-delete-reviewed-stash = حذف حفظ مؤقت تمت مراجعته
panels-delete-the-saved-copy-after-reviewing = احذف النسخة المحفوظة بعد مراجعة ملفاتها
panels-resolve-the-conflicts-first = حل النزاعات أولا
panels-modified-count = { $count } مُعدَّل
panels-added-count = + { $count } مُضاف
panels-deleted-count = − { $count } محذوف
panels-files = الملفات
panels-include-unchanged-files = تضمين الملفات دون تغيير
panels-browse-every-file-in-this-commit = تصفح كل ملف في هذا الإيداع، بما في ذلك الملفات التي لم يقم بتغييرها
panels-loading-files-2 = تحميل الملفات…
panels-no-file-changes-to-show = لا توجد تغييرات في الملف للعرض.
panels-the-stash-or-conflict-state-changed = تغيرت حالة الحفظ المؤقت أو التعارض. راجعها مرة أخرى قبل الحذف.
panels-delete-the-saved-stash-after-reviewing = هل تحذف الحفظ المؤقت { $sha } ({ $message }) بعد مراجعة الملفات المطبقة مرة أخرى؟
panels-delete-reviewed-stash-2 = حذف حفظ مؤقت تمت مراجعته؟
panels-delete-stash = حذف حفظ مؤقت
panels-resolve-the-current-conflicts-before-deleting = حل التعارضات الحالية قبل حذف الحفظ المؤقت المحفوظ.
panels-compare-with-upstream = قارن مع المصدر
panels-viewing-diff-between-a-commit-and = عرض الاختلاف بين إيداع و WIP
panels-combined-changes = التغييرات المدمجة
panels-viewing-diff-between-2-commits = عرض الفرق بين 2 إيداع
panels-close-comparison-esc = مقارنة دقيقة (Esc)
panels-from = من
panels-to = إلى
panels-working-directory = دليل العمل
panels-copy = نسخ { $sha }
panels-the-upstream-is-a-local-branch = وهناك فرع محلي في أعلى المجرى.
panels-comparison-uses-a-snapshot-of-fetch = المقارنة تستخدم لقطة من { $remote }. حالة الجلب عند الطلب: { $status }
panels-swap-endpoints = تبديل نقاط النهاية

panels-files-changed =
    { $count ->
        [zero] { $count } ملفات تم تغييرها
        [two] { $count } ملف تم تغييرها
        [one] عدد الملفات المتغيرة: { $count }
        [few] { $count } ملفات تم تغييرها
        [many] تم تغيير { $count } ملفًا
       *[other] تم تغيير { $count } ملفًا
    }

panels-clear-selection-esc = مسح التحديد (Esc)
panels-selected-commit-actions = إجراءات الإيداع المختار
panels-interactive-rebase = إعادة الأساس التفاعلية

panels-drop-commits =
    { $count ->
        [zero] حذف { $count } إيداعات
        [two] حذف { $count } إيداع
        [one] حذف { $count } إيداع
        [few] حذف { $count } إيداعات
        [many] حذف { $count } إيداع
       *[other] حذف { $count } إيداع
    }

panels-commits-selected =
    { $count ->
        [zero] { $count } إيداعات محددة
        [two] { $count } إيداع محددة
        [one] عدد الإيداعات المحددة: { $count }
        [few] تم اختيار { $count } إيداعات
        [many] تم اختيار { $count } إيداع
       *[other] تم اختيار { $count } إيداع
    }

panels-select-consecutive-commits-to-see-their = اختر إيداعات متتالية لرؤية التغييرات المجمعة لها
panels-commit-summary = ملخص الإيداع
panels-description = وصف المشروع
panels-no-spelling-suggestions = لا توجد اقتراحات للتهجئة
