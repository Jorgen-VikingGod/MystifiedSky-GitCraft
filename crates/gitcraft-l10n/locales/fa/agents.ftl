agents-choose-a-coding-agent-in-preferences = یک عامل کدگذاری را در ترجیحات > ابزارهای خارجی انتخاب کنید.
agents-this-session-has-an-invalid-resume = این نشست شناسۀ ادامه نامعتبری دارد.
agents-choose-powershell-in-terminal-preferences-to = برای استفاده از این مسیر اجرایی ، در ترجیحات پایانه ، PowerShell را انتخاب کنید.
agents-no-saved-sessions = هیچ نشست ذخیره‌شده‌ای وجود ندارد
agents-recent-saved-activity = فعالیت ذخیره‌شده اخیر
agents-saved-turn-completed = نوبت ذخیره‌شده تکمیل شد
agents-older-saved-activity = فعالیت ذخیره شده قدیمی‌تر
agents-agent = عامل
agents-new-branch-name = نام شاخه جدید
agents-start = آغاز
agents-start-an-agent-session-in-a = شروع یک جلسه عامل در یک درخت کاری جدید
agents-start-an-agent-session-for-this = یک جلسه Agent برای این مسئله را شروع کنید
agents-adding-worktree = افزودن درخت کاری…
agents-open-a-repository-to-see-its = یک مخزن را باز کنید تا درخت‌های کاری و جلسات کدنویسی ذخیره‌شده آن را مشاهده کنید.
agents-coding-agent = عامل کدنویسی
agents-worktrees = درخت‌های کاری
agents-filter-worktrees-and-sessions = فیلتر درخت‌ها و جلسات
agents-sort-as-git-lists-them = مرتب‌سازی: مانند لیست‌های Git
agents-sort-by-branch-name = مرتب‌سازی: بر اساس نام شاخه
agents-sort-latest-agent-activity-first = مرتب‌سازی: اول آخرین فعالیت کارگزار
agents-choose-coding-agent = انتخاب عامل کدنویسی
agents-agent-preferences = ترجیحات عامل
agents-start-in-this-repositorys-terminal = در ترمینال این مخزن شروع کنید
agents-more-agent-options = گزینه‌های بیشتر عامل
agents-choose-a-coding-agent = انتخاب یک عامل کدنویسی
agents-start-session = شروع جلسه { $agent }
agents-start-in-a-new-worktree-now = شروع در یک درخت کاری جدید اکنون
agents-start-in-new-worktree = شروع در درخت کاری جدید…
agents-finding-saved-sessions = پیدا کردن نشست‌های ذخیره‌شده…
agents-could-not-read-saved-sessions = نمی‌توان نشست‌های ذخیره‌شده را خواند.
agents-no-recent-hook-reports = گزارش‌های کنکاش اخیری وجود ندارد
agents-enable-the-hook-for-claude-code = هوک را برای Claude Code یا Codex CLI فعال کنید، سپس عامل را در درخت کاری خود راه‌اندازی مجدد کنید.
agents-agent-preferences-2 = ترجیحات عامل
agents-no-matching-worktrees-or-sessions = درخت کاری یا جلسه‌ای مطابق یافت نشد.
agents-codex-cli-and-claude-code-session = Codex CLI و Claude تاریخچه نشست کد
agents-runs-in-the-terminal = { " " }· { $agent } در ترمینال اجرا می‌شود.
agents-open-worktree = باز کردن درخت کاری
agents-view-working-changes = نمایش تغییرات کار
agents-worktree-actions = اقدامات درخت کاری
agents-start-here = { $agent } اينجا شروع ميشه
agents-show-agent-terminal = نمایش پایانۀ کارگزار
agents-no-terminal-is-running-in-this = هیچ ترمینالی در این درخت کاری در حال اجرا نیست.
agents-copy-worktree-path = کپی مسیر درخت کاری
agents-view-changes = نمایش تغییرات
agents-locked = قفل شده
agents-no-file-changes = هیچ تغییر پرونده
agents-changes-unavailable = تغییرات در دسترس نیست
agents-loading-changes = در حال بارگذاری تغییرات…
agents-running = در حال اجرا
agents-waiting-for-you = منتظر تو
agents-asking-permission = درخواست مجوز
agents-done = انجام شد
agents-hook-report = گزارش هوک · { $when }

agents-reported-worktree-working-folder =
    { $recorded } گزارش شد
    درخت کاری· { $path }
    پوشه کاری · { $cwd }

agents-wants-to-use = ميخواد از { $tool } استفاده کنه
agents-allow = اجازه
agents-deny = رد

agents-sessions =
    { $count ->
        [one] { $count } جلسه
       *[other] { $count } جلسه
    }

agents-session-history-reflects-activity-saved-by = تاریخچه نشست بازتاب فعالیت ذخیره شده توسط عامل است.
agents-resume = ادامه
agents-copy-resume-command = رونوشت فرمان بازگشت
agents-copy-session-id = رونوشت شناسۀ نشست
agents-resume-session = ادامه جلسه

agents-browse-all-sessions =
    { $count ->
        [one] مرور { $count } جلسه
       *[other] مرور همه { $count } جلسه
    }

agents-show-recent-sessions = نمایش نشستهای اخیر
agents-terminal = ترمينال { $number }
agents-new-terminal = پایانۀ جدید
agents-kill-this-terminal-session = کشتن این نشست پایانه
agents-minimize-the-terminal = کوچک کردن پایانه
agents-restore-the-terminal = بازگرداندن پایانه
agents-find-in-terminal-ctrl-shift-f = پیدا کردن در پایانه (Ctrl+Shift+F)
agents-hide-the-terminal-ctrl = مخفی کردن پایانه (Ctrl+`)
agents-the-terminal-could-not-start = پایانه را نمی‌توان آغاز کرد: { $error }
agents-the-shell-has-exited-open-a = پوسته خارج شد. یک پایانۀ جدید را با + باز کنید.
agents-input-not-sent = ورودی ارسال نشد: { $error }
agents-copy = کپی
agents-paste = چسباندن
agents-clear = پاک کردن
agents-find-in-terminal = پیدا کردن در پایانه
agents-no-match = تطابقی وجود ندارد
agents-previous-match-shift-enter = تطابق قبلی (Shift+Enter)
agents-next-match-enter = تطابق بعدی) Enter (
agents-close-terminal-search-esc = بستن جستجوی پایانه) Esc (
