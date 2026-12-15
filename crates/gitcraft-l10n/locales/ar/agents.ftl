agents-choose-a-coding-agent-in-preferences = اختار وكيل الترميز في الأفضليات > الأدوات الخارجية.
agents-this-session-has-an-invalid-resume = هذه الجلسة تحتوي على معرف استئناف غير صالح.
agents-choose-powershell-in-terminal-preferences-to = اختار PowerShell في تفضيلات الطرفية لاستخدام هذا المسار القابل للتنفيذ.
agents-no-saved-sessions = لا توجد جلسات محفوظة
agents-recent-saved-activity = النشاط الذي تم حفظه مؤخرا
agents-saved-turn-completed = تم حفظ العملية
agents-older-saved-activity = النشاط المحفوظ الأقدم
agents-agent = الوكيل
agents-new-branch-name = اسم فرع جديد
agents-start = البدء
agents-start-an-agent-session-in-a = بدء جلسة وكيل في شجرة عمل جديدة
agents-start-an-agent-session-for-this = ابدأ جلسة وكيل لهذه المشكلة
agents-adding-worktree = إضافة شجرة عمل…
agents-open-a-repository-to-see-its = فتح مستودع لرؤية أشجار العمل وجلسات الترميز المحفوظة الخاصة به.
agents-coding-agent = وكيل الترميز
agents-worktrees = أشجار العمل
agents-filter-worktrees-and-sessions = تصفية أشجار العمل والجلسات
agents-sort-as-git-lists-them = الترتيب: حسب قائمة Git
agents-sort-by-branch-name = الترتيب: حسب اسم الفرع
agents-sort-latest-agent-activity-first = الترتيب: آخر نشاط للوكيل أولا
agents-choose-coding-agent = اختار وكيل الترميز
agents-agent-preferences = تفضيلات الوكيل
agents-start-in-this-repositorys-terminal = ابدأ في طرفية هذا المستودع
agents-more-agent-options = خيارات أكثر للوكيل
agents-choose-a-coding-agent = اختار وكيل الترميز
agents-start-session = بدء الدورة { $agent }
agents-start-in-a-new-worktree-now = البدء في شجرة عمل جديدة الآن
agents-start-in-new-worktree = البدء في شجرة عمل جديدة…
agents-finding-saved-sessions = العثور على الجلسات المحفوظة…
agents-could-not-read-saved-sessions = تعذر قراءة الجلسات المحفوظة.
agents-no-recent-hook-reports = لا توجد تقارير عن حادثة حديثة
agents-enable-the-hook-for-claude-code = تمكين الخطاف لـ Claude Code أو Codex CLI، ثم إعادة تشغيل الوكيل في شجرة العمل الخاصة به.
agents-agent-preferences-2 = أفضليات الوكيل
agents-no-matching-worktrees-or-sessions = لا توجد أشجار عمل أو جلسات مطابقة.
agents-codex-cli-and-claude-code-session = سجل جلسة Codex CLI و Claude Code
agents-runs-in-the-terminal = { " " }· يعمل { $agent } في الطرفية.
agents-open-worktree = فتح شجرة العمل
agents-view-working-changes = عرض التغييرات قيد العمل
agents-worktree-actions = إجراءات شجرة العمل
agents-start-here = ابدأ { $agent } هنا
agents-show-agent-terminal = عرض المحطة الطرفية للوكيل
agents-no-terminal-is-running-in-this = لا يوجد طرفية قيد التشغيل في شجرة العمل هذه.
agents-copy-worktree-path = نسخ مسار شجرة العمل
agents-view-changes = عرض التغييرات
agents-locked = مقفل
agents-no-file-changes = لا تغييرات في الملفات
agents-changes-unavailable = التغييرات غير متاحة
agents-loading-changes = تحميل التغييرات…
agents-running = قيد التشغيل
agents-waiting-for-you = في انتظارك
agents-asking-permission = طلب الإذن
agents-done = تم
agents-hook-report = تقرير الخطاف · { $when }

agents-reported-worktree-working-folder =
    تم الإبلاغ عن { $recorded }
    شجرة عمل· { $path }
    مجلد العمل · { $cwd }

agents-wants-to-use = يرغب في استخدام { $tool }
agents-allow = السماح
agents-deny = رفض

agents-sessions =
    { $count ->
        [zero] { $count } جلسات
        [two] { $count } جلسات
        [one] { $count } جلسة
        [few] { $count } جلسات
        [many] { $count } جلسة
       *[other] { $count } جلسة
    }

agents-session-history-reflects-activity-saved-by = يعكس تاريخ الجلسة النشاط الذي حفظه الوكيل.
agents-resume = استئناف
agents-copy-resume-command = نسخ أمر الاستئناف
agents-copy-session-id = نسخ رقم الدورة
agents-resume-session = استئناف الجلسة

agents-browse-all-sessions =
    { $count ->
        [zero] استعراض جميع { $count } جلسات
        [two] استعراض جميع { $count } جلسات
        [one] تصفح { $count } جلسة
        [few] استعراض جميع { $count } جلسات
        [many] استعراض جميع { $count } جلسة
       *[other] استعراض جميع { $count } جلسة
    }

agents-show-recent-sessions = أظهر الجلسات الأخيرة
agents-terminal = المحطة الطرفية { $number }
agents-new-terminal = طرفية جديدة
agents-kill-this-terminal-session = أقتل هذه الجلسة الطرفية
agents-minimize-the-terminal = تصغير الطرفية
agents-restore-the-terminal = استعادة الطرفية
agents-find-in-terminal-ctrl-shift-f = البحث في الطرفية (Ctrl+Shift+F)
agents-hide-the-terminal-ctrl = إخفاء الطرفية (Ctrl+`)
agents-the-terminal-could-not-start = لم يتمكن المحطة من البدء: { $error }
agents-the-shell-has-exited-open-a = لقد خرجت القشرة. افتح محطة طرفية جديدة بـ +.
agents-input-not-sent = لم ترسل المدخلات: { $error }
agents-copy = نسخ
agents-paste = لصق
agents-clear = مسح
agents-find-in-terminal = البحث في الطرفية
agents-no-match = لا توجد مطابقة
agents-previous-match-shift-enter = المباراة السابقة (Shift+Enter)
agents-next-match-enter = التوافق التالي (الضغط على Enter)
agents-close-terminal-search-esc = إغلاق البحث في الطرفية (Esc)
