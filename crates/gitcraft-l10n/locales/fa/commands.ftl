commands-select-a-commit-before-creating-a = قبل از ایجاد برچسب ، یک commit را انتخاب کنید.
commands-git-signs-all-tags = Git تمام برچسبها را امضا می‌کند
commands-git-signs-annotated-tags = برچسب‌های توضیحی Git را امضا می‌کند
commands-git-tag-signing-is-off = امضا کردن برچسب Git غیرفعال است
commands-gits-default-key = کلید پیش‌فرض Git

commands-commit-signing-on-open =
    کامیت { $sha }
    { $summary }

    امضا در باز · { $signing }

commands-the-local-branch-is-no-longer = شاخه محلی { $name } دیگر در دسترس نیست.
commands-has-no-upstream-branch-configured = { $name } شاخه upstream تنظیم شده ندارد.
commands-the-upstream-is-missing-locally-fetch = { $upstream } بالا در محلی وجود ندارد. از ریموت آن را واکشی کنید یا upstream شاخه را به‌روزرسانی نمایید.
commands-unresolved-gitlink-conflict = تضاد حل نشده gitlink
commands-no-checkout = چک‌اوت
commands-checkout-has-local-changes = چک‌اوت دارای تغییرات محلی است
commands-checkout-is-clean = چک‌اوت تمیز است
commands-checkout-status-unavailable = وضعیت چک‌اوت در دسترس نیست

commands-path-configured-url-recorded-in-parent =
    مسیر { $file }
    آدرس پیکربندی شده { $url }

    در HEAD والد { $recorded } ثبت شده است
    در ایندکس والد آماده شده است { $staged }
    چک اوت شده { $checked_out }
    { $status }

commands-submodule-details = جزئیات زیرماژول
commands-leave-empty-to-inspect-only = خالی بگذارید تا فقط بررسی شود
commands-new-remote-url = آدرس ریموت جدید
commands-close = بستن
commands-review-url-change = بررسی تغییر URL
commands-git-will-also-synchronize-the-remote = گیت همچنین آدرس URL ریموت برای این زیرماژول ثبت شده را همزمان می‌کند.
commands-git-will-use-the-new-url = گیت دفعه بعد که این زیرماژول مقداردهی اولیه می‌شود، از URL جدید استفاده خواهد کرد.

commands-gitmodules-submodule-url-current-new-the =
    { "." }gitmodules · submodule.{ $name }.url

    فعلی
    { $url }

    جدید
    { $new_url }

    { $sync }
    نسخه ثبت شده و فایل‌های کاری همان‌طور که هستند باقی می‌مانند.

commands-review-submodule-url-change = بررسی تغییر URL زیرماژول
commands-update-url = به‌روزرسانی URL
commands-copied-to-clipboard = کپی شده به کلیپ‌بورد

commands-name-already-exists =
    { $kind ->
        [branch] شاخه { $name } از قبل وجود دارد.
       *[tag] تگ { $name } از قبل وجود دارد.
    }

commands-create-branch-2 = ایجاد شاخه
commands-create-branch-here = ایجاد شاخه در اینجا
commands-branch-name = نام شاخه
commands-create-annotated-tag = ایجاد برچسب با توضیحات
commands-create-tag-2 = ایجاد برچسب
commands-reading-the-target-commit-and-tag = خواندن تنظیمات امضای کامیت و تگ هدف…
commands-annotation-message = پیام توضیحات
commands-annotation-message-optional = پیام توضیح) اختیاری (
commands-tag-name = نام تگ
commands-enter-an-annotation-message = وارد کردن یک پیام توضیح.
commands-new-branch-name = نام شاخه جدید
commands-rename = تغییر نام { $name }
commands-rename-2 = تغییر نام
commands-create-branch-from-stash = ایجاد شاخه از استاش
commands-stash-changes-and-keep-staged = ذخیرهٔ موقت و حفظ تغییرات آماده‌شده
commands-stash-untracked-files-only-2 = ذخیرهٔ موقت فقط برای پرونده‌های ردیابی‌نشده
commands-stash-changes = ذخیره تغییرات
commands-stash-title-optional = عنوان استاش (اختیاری)
commands-set-an-upstream-branch-before-pulling = تنظیم یک شاخه پیش از کشیدن.
commands-choose-the-remote-branch-this-local = شاخه ریموت را انتخاب کنید که این شاخه محلی باید از آن دریافت کند.
commands-choose-upstream = انتخاب upstream
commands-set-an-upstream-branch = تنظیم شاخۀ بالادست؟
commands-compare-with-upstream = مقایسه با upstream
commands-reading-the-local-and-upstream-branch = خواندن نوک شاخه‌های محلی و upstream…
commands-fetch-a-remote-to-list-its = واکشی یک ریموت برای لیست کردن شاخه‌های آن.
commands-stop-tracking = متوقف کردن ردیابی
commands-remote-branch-2 = شاخه راه دور
commands-choose-an-upstream-for = يه راه بالايي براي { $branch } انتخاب کنيد
commands-authors = نویسندگان
commands-name-or-email-one-per-line = نام یا نشانی رایانامه، یک در هر خط
commands-committer-date-from-utc = تاریخ commit از (UTC)
commands-committer-date-through-utc = تاریخ commit تا (UTC)
commands-file-or-folder-path = مسیر پرونده یا پوشه
commands-changes-containing = تغییرات شامل
commands-added-or-removed-lines-matching-a = خطوط اضافه یا حذف‌شده که با یک عبارت منظم تطابق دارند
commands-added-or-removed-text = متن اضافه یا حذف شده
commands-content-search = جستجو در محتوا
commands-filter-commit-history = فیلتر تاریخچه کامیت
commands-search-the-selected-branches-across-their = شاخه‌های انتخاب شده را در کل تاریخچه آن‌ها جستجو کنید. برای تطبیق با هر کدام، یک نویسنده در هر خط وارد کنید.
commands-save-filter = ذخیرۀ پالایۀ…
commands-enter-at-least-one-history-filter = قبل از ذخیره ، حداقل یک پالایۀ تاریخچه را وارد کنید.
commands-saved-filters = پالایه ذخیره‌شده…
commands-apply-filters = اعمال فیلترها
commands-filter-name = نام پالایه
commands-save-and-apply = ذخیره و اعمال
commands-save-history-filter = ذخیرۀ پالایۀ تاریخچه
commands-enter-a-filter-name-of-1 = یک نام فیلتر با طول 1 تا 80 کاراکتر وارد کنید.
commands-that-name-already-exists-choose-another = این نام از قبل وجود دارد. نام دیگری را انتخاب کنید یا پالایۀ ذخیره‌شده را حذف کنید.
commands-saved-filter = پالایۀ ذخیره‌شده
commands-filters-are-saved-for-this-repository = فیلترها برای این مخزن ذخیره می‌شوند.
commands-saved-history-filters = پالایههای تاریخچه ذخیره‌شده
commands-delete-saved-filter = حذف پالایه ذخیره‌شده
commands-apply-filter = اعمال فیلتر
commands-remote-details = جزئیات دور· { $name }
commands-reading-remote-destinations = خواندن مقصدهای دور…
commands-fetch = واکشی
commands-tracking-branches = شاخه‌های دنبال‌کننده
commands-no-local-branches-track-this-remote = هیچ شاخه محلی‌ای این ریموت را دنبال نمی‌کند.
commands-current = جاری
commands-tracks = دنبال می‌کند
commands-missing-locally = در محلی وجود ندارد
commands-edit-remote = ویرایش دور
commands-fetch-url = آدرس فچ
commands-name = نام
commands-push-url = آدرس پوش
commands-use-gits-configured-default = از پیش‌فرض پیکربندی شده گیت استفاده کنید
commands-save = ذخیره
commands-enter-a-fetch-url = آدرس فچ را وارد کنید.
commands-remove = حذف { $name }؟
commands-remove-2 = برداشتن
commands-the-remote-and-its-remote-tracking = ریموت و شاخه‌های ردیابی ریموت آن از این مخزن حذف می‌شوند. هیچ تغییری در سرور رخ نمی‌دهد.
commands-create-a-new-branch-from = ایجاد یک شاخه جدید از { $start }
commands-create-this-as-a-new-branch = ایجاد این به عنوان شاخه‌ای جدید از commit چک‌شده
commands-folder-for-the-worktree = پوشه برای درخت کاری
commands-branch = شاخه
commands-existing-branch-or-a-new-branch = شاخه موجود، یا نام شاخه جدید
commands-a-worktree-is-a-second-working = یک درخت کاری پوشه کاری دوم برای همان مخزن است که شاخه خود را چک‌اوت کرده است.
commands-create-worktree = ایجاد درخت کاری
commands-checking-the-folder-and-branch = بررسی پوشه و شاخه…
commands-worktree-already-exists = درخت کاری از قبل وجود دارد
commands-edit-details = ویرایش جزئیات
commands-open-worktree = باز کردن درخت کاری
commands-lock = قفل کردن
commands-lock-worktree = قفل کردن درخت کاری
commands-message-optional = پیام) اختیاری (:
commands-checking-the-folder-and-its-git = بررسی پوشه و وضعیت Git آن…
commands-review-worktree-removal = بررسی حذف درخت کاری
commands-could-not-check-worktree = نتوانست درخت کاری را بررسی کند

commands-this-worktree-is-locked-unlock-it =
    این درخت کاری قفل شده است. قبل از حذف آن، آن را از منوی Worktrees باز کنید.

    { $path }

commands-worktree-is-locked = درخت کاری قفل شده است

commands-the-worktree-folder-is-missing-only =
    پوشه درخت کاری وجود ندارد. فقط ثبت قدیمی آن حذف خواهد شد.

    { $path }

commands-the-git-link-is-missing-the =
    پیوند Git گم شده است. پوشه و پرونده‌های آن نگه داشته می‌شوند.

    { $path }

commands-unresolved-conflicts = { " " }· منازعات حل نشده

commands-staged-unstaged-untracked-deleting-these-changes =
    آماده { $staged } · آماده‌نشده { $unstaged } · ردیابی‌نشده { $untracked }{ $conflicts }

    حذف این تغییرات نیازمند تأیید Force Remove جداگانه است.

commands-no-staged-unstaged-or-untracked-changes = هیچ تغییر آماده، آماده‌نشده یا ردیابی نشده‌ای وجود ندارد. پوشه و فایل‌های آن، از جمله فایل‌های نادیده گرفته شده، حذف خواهند شد.
commands-remove-registration = حذف ثبت
commands-remove-worktree = حذف درخت کاری
commands-remove-worktree-2 = حذف درخت کاری؟

commands-the-branch-will-be-kept =
    { $intro }

    شاخه نگه داشته ميشه

commands-also-delete-the-branch = همچنین حذف شاخه { $branch }
commands-also-delete-from-the-remote = همچنین { $upstream } را از ریموت حذف کنید.
commands-save-or-discard-open-editor-changes = تغییرات ویرایشگر باز شده در درخت کاری را قبل از حذف آن ذخیره یا دور بریزید.

commands-local-branch-will-also-be-deleted =
    { "" }

    شاخه محلی { $branch } نیز حذف خواهد شد.

commands-remote-branch-will-also-be-deleted = { " " }شاخه راه دور { $remote_branch } نیز حذف خواهد شد.

commands-this-worktree-has-local-changes-force =
    این درخت کاری تغییرات محلی دارد. حذف اجباری به طور دائم پوشه و تمام فایل‌ها در مسیر زیر را حذف می‌کند:

    { $path }

    تغییرات آماده، تغییرات آماده‌نشده، فایل‌های ردیابی نشده و فایل‌های نادیده گرفته شده در این پوشه از بین خواهند رفت. قبل از ادامه، هر چیزی را که می‌خواهید نگه دارید کامیت یا پشتیبان‌گیری کنید.{ $branches }

commands-force-remove = اجبار به حذف
commands-force-remove-worktree = حذف اجباری درخت کاری؟
commands-path = مسیر
commands-remote-url = آدرس ریموت (Remote URL)
commands-reading-revisions-and-working-tree = خواندن بازنگریها و درخت کاری…
commands-initialize-gitflow = مقداردهی اولیه Gitflow
commands-update-gitflow-config = به روزرسانی پیکربندی Gitflow
commands-main-master = Main/Master
commands-develop = توسعه
commands-feature-prefix = پیشوند ویژگی
commands-release-prefix = پیشوند انتشار
commands-hotfix-prefix = پیشوند Hotfix
commands-version-tag-prefix = پیشوند تگ نسخه
commands-changing-these-prefixes-will-cause-any = تغییر این پیشوندها باعث می‌شود که هر شاخه‌ای که پیشوندهای متفاوتی دارد توسط Gitflow نادیده گرفته شود.

commands-gitflow-name =
    { $kind ->
        [feature] نام ویژگی
        [release] نسخه انتشار
       *[hotfix] نسخهٔ Hotfix
    }

commands-gitflow-start =
    { $kind ->
        [feature] شروع ویژگی
        [release] شروع انتشار
       *[hotfix] شروع Hotfix
    }

commands-gitflow-finish-named =
    { $kind ->
        [feature] پایان ویژگی· { $name }
        [release] پایان انتشار· { $name }
       *[hotfix] پایان Hotfix · { $name }
    }

commands-delete-branch = حذف شاخه
commands-tag-message = پیام تگ
commands-tag-message-2 = پیام تگ
commands-review-finish = پایان بازبینی
commands-gitflow-finish-unavailable = پایان Gitflow در دسترس نیست
commands-review-gitflow-finish = پایان بازبینی Gitflow· { $name }

commands-source =
    منبع· { $branch }
    { $sha }

commands-previously-merged-into =
    { "" }

    قبلاً در { $branch } ادغام شده است

commands-merge-into =
    { "" }

    ادغام با { $branch }
    { $sha }

commands-gitflow-finish =
    { $kind ->
        [feature] پایان ویژگی
        [release] اتمام انتشار
       *[hotfix] اتمام اصلاح فوری
    }

commands-reuse-tag-at =
    { "" }
    استفاده مجدد از تگ { $tag } در { $existing }

commands-create-annotated-tag-on-the-merge =
    { "" }
    تگ حاشیه‌نویسی شده { $tag } را روی نتیجه ادغام ایجاد کنید.

commands-delete-the-source-branch-after-the =
    { "" }

    پس از ادغام موفق، شاخه منبع را حذف کنید.

commands-keep-the-source-branch =
    { "" }

    شاخه منبع را نگه دارید.

commands-optimize-local-git-data-rebuild-the = داده‌های Git محلی را بهینه کنید، گراف کامیت را بازسازی کنید، یا شاخه‌های ردیابی از راه دور منسوخ را پاکسازی کنید.
commands-run-garbage-collection = اجرای جمع‌آوری زباله
commands-run-git-garbage-collection = اجرا کردن جمع‌آوری زباله Git؟
commands-git-may-remove-unreachable-objects-according = Git ممکن است شیءهای غیرقابل دسترس را بر اساس زمان انقضا پیکربندی شده حذف کند. شاخه‌های نام‌گذاری شده، برچسب‌ها و مدخل‌های stash در دسترس باقی می‌مانند.
commands-run-maintenance = اجرای نگهداری
commands-write-commit-graph = نوشتن گراف کامیت
commands-fetch-and-prune-remotes = واکشی و پاکسازی ریموت‌ها
commands-add-a-remote-before-fetching-history = افزودن یک ریموت قبل از واکشی تاریخچه.
commands-fetch-500-more-commits = واکشی 500 کامیت دیگر
commands-fetch-all-history = واکشی تمام تاریخچه
commands-download-filtered-objects = بارگیری اشیا پالایش‌شده
commands-this-repository-already-has-complete-history = این مخزن از قبل دارای تاریخچه کامل است.
commands-choose-how-much-to-download-full = انتخاب مقدار بارگیری. تاریخچه کامل یا شیءهای پالایش‌شده می‌توانند بزرگ باشند.
commands-no-discarded-changes-to-recover = هیچ تغییر از دست رفته برای بازیابی وجود ندارد.
commands-backup = پشتیبان‌گیری
commands-recover-discarded-changes = بازگرداندن تغییرات دور انداخته شده
commands-restores-the-files-and-staging-from = فایل‌ها و مرحله‌بندی را از این پشتیبان بازیابی می‌کند. اگر تغییرات فعلی شما تداخل داشته باشند، گیت ممکن است بازیابی را رد کند یا تداخل‌ها را گزارش دهد.
commands-restore = بازیابی
commands-after = بعد از
commands-before = قبل از
commands-compare = مقایسه
commands-compare-two-versions-of-a-series = مقایسه دو نسخه از یک سری commitها، مانند قبل و بعد از یک rebase.
commands-no-commits-to-compare = هیچ commit برای مقایسه وجود ندارد.
commands-compare-commit-ranges-2 = مقایسه بازه‌های کامیت: { $before } → { $after }
commands-search-the-last-200-entries = جستجو در 200 ورودی اخیر
commands-pattern-for-example-psd-or-assets = الگو (برای مثال *.psd یا assets/**)
commands-track = ردیابی
commands-track-with-git-lfs = ردیابی با Git LFS
commands-checking-the-local-cache = بررسی نهانگاه محلی…
commands-git-lfs-cache = نهانگاه Git LFS
commands-git-lfs-found-no-cached-objects = Git LFS هیچ شیء کش‌شده‌ای برای پاکسازی یافت نشد.

commands-git-lfs-found-cached-totaling-older =
    { $path }

    { $count ->
        [one] Git LFS تعداد { $count } شیء با حجم کل { $size } در حافظهٔ پنهان یافت.
       *[other] Git LFS تعداد { $count } شیء با حجم کل { $size } در حافظهٔ پنهان یافت.
    }
    نسخه‌های قدیمی‌تر ممکن است نیاز به دانلود مجدد این فایل‌ها داشته باشند.

commands-has-no-git-lfs-batch-endpoint =
    { $estimate }

    { $remote } هیچ نقطه پایانی دسته‌ای Git LFS برای تأیید این پشتیبان‌ها ندارد. می‌توان کش را در اینجا بررسی کرد.

commands-before-clearing-the-cache-git-lfs =
    { $estimate }

    قبل از پاک کردن کش، Git LFS بررسی می‌کند که هر کاندیدایی در { $remote } پشتیبان‌گیری شده باشد. در صورت شکست تأیید، پاکسازی متوقف می‌شود.

commands-review-git-lfs-cache-cleanup-2 = بررسی پاکسازی نهان‌گاه Git LFS
commands-verify-and-prune = تأیید و پاکسازی
commands-more-actions = کنشهای بیشتری
commands-reset-to-this-commit = ریست کردن { $branch } به این کامیت
commands-soft-keep-all-changes = نرم - نگه داشتن همه تغییرات
commands-mixed-keep-working-copy-but-reset = ترکیبی - کپی کاری را نگه دارید اما ایندکس را بازنشانی کنید
commands-hard-discard-all-changes = سخت - دور انداختن همه تغییرات
commands-reset-to-this-commit-2 = ریست کردن { $branch } به این کامیت؟
commands-hard-reset-throws-away-all-uncommitted = بازنشانی سخت همهٔ تغییراتی را که هنوز کامیت نشده‌اند حذف می‌کند. واگرد می‌تواند شاخه را به جای قبلی برگرداند، اما تغییرات حذف‌شده را بازیابی نمی‌کند.
commands-reset-hard = بازنشانی سخت
commands-fast-forward-to = سریع به جلو { $branch } تا { $to }
commands-merge-into-2 = ادغام { $branch } در { $into }
commands-rebase-onto = ریبیس کردن { $branch } روی { $onto }
commands-push-2 = ارسال { $branch }
commands-move-to-without-a-merge-commit = { $branch } را بدون کامیت ادغام به { $to } منتقل کنید.
commands-merge-into-git-fast-forwards-when = { $branch } را به { $into } ادغام کنید. Git در صورت امکان سریع‌الگشو (fast-forward) می‌کند.
commands-replay-s-commits-on-top-of = کامیت‌های { $branch } را روی { $onto } بازپخش کنید.
commands-send-to-its-configured-push-destination = { $branch } را به مقصد ارسال push پیکربندی شده‌اش ارسال کنید.
commands-runs-in = { " " }در { $worktree } اجرا می‌شود.
commands-checks-out-in-this-worktree = { " " }{ $branch } را در این درخت کاری چک‌اوت می‌کند.
commands-updates-the-current-worktree = { " " }درخت کاری فعلی را به‌روزرسانی می‌کند.
commands-one-of-the-selected-refs-is = یکی از مراجع انتخاب شده دیگر در دسترس نیست.
commands-one-of-the-selected-branches-changed = یکی از شاخه‌های انتخاب شده تغییر کرده است. شاخه‌های فعلی را بررسی کرده و دوباره تلاش کنید.
commands-check-out-or-first-to-merge = ابتدا { $target } یا { $source } را چک‌اوت کنید تا آن‌ها را ادغام یا ریبیس کنید.
commands-start-a-pull-request-from-into = یک درخواست ادغام از { $source } به { $into } شروع کنید.
commands-open-the-pull-request-form-with = فرم درخواست ادغام را با انتخاب این شاخه‌ها باز کنید.
commands-branch-actions-2 = اعمال شاخه…
commands-checkout-2 = رفتن به { $name }
commands-open-worktree-for = درخت کاری برای { $name } باز کنید
commands-squash-merge-into = ادغام فشردهٔ { $branch } در { $into } (Squash)
commands-interactive-rebase-onto = ریبیس تعاملی { $branch } روی { $onto }
commands-push-3 = ارسال { $name }
commands-compare-with-upstream-2 = مقایسه با upstream · { $upstream }
commands-pull-fast-forward-only = { $name } را بکشید (تنها به جلو)
commands-start-a-pull-request-from = درخواست کشش از { $name } را آغاز کنید
commands-the-hosting-service = سرویس میزبانی
commands-view-pull-request-on = مشاهده درخواست ادغام #{ $number } در { $host }
commands-copy-link-for-pull-request = رونوشت پیوند برای درخواست pull # { $number }
commands-explain-branch-changes-preview = توضیح تغییرات شاخه با هوش مصنوعی (پیش‌نمایش)
commands-set-upstream-now-deleted = تنظیم Upstream (اکنون { $upstream }، حذف شده)
commands-set-upstream-now = تنظیم Upstream (اکنون { $upstream })
commands-create-worktree-from = درخت کاری از { $name } ایجاد کنید
commands-rename-commit = تغییر نام commit
commands-create-tag-here = ایجاد برچسب در اینجا
commands-remove-worktree-and-delete = درخت کاری را حذف کرده و { $name } را پاک کنید…
commands-delete = حذف { $name }
commands-delete-2 = حذف { $n }؟
commands-delete-3 = حذف
commands-the-branch-label-is-removed-you = برچسب شاخه حذف شد. می‌توانید با { app-undo } آن را بازگردانید.
commands-delete-and = حذف { $branch } و { $upstream }…
commands-delete-and-2 = حذف { $branch } و { $upstream }؟
commands-the-local-branch-is-removed-undo = شاخهٔ محلی حذف خواهد شد و پس از حذف می‌توانید آن را با «{ app-undo }» بازیابی کنید. شاخهٔ { $upstream } روی سرور راه دور برای همه حذف خواهد شد.
commands-delete-both = حذف هر دو
commands-delete-from-the-remote = { $branch } رو از کنترل از راه دور حذف کنم؟
commands-this-removes-the-branch-on-the = این شاخه را برای همه روی سرور راه دور حذف می‌کند.
commands-hide-in-the-graph = مخفی کردن در گراف
commands-show-in-the-graph = نمایش در نمودار
commands-solo = تنها
commands-stop-soloing-this-branch = توقف تک‌نوازی این شاخه
commands-pin-to-left = پین کردن به چپ
commands-unpin-from-left = حذف پین از چپ
commands-stop-soloing-all-branches = توقف تک‌نفره کردن همه شاخه‌ها
commands-copy-branch-name = کپی نام شاخه
commands-copy-commit-sha = رونوشت commit sha
commands-copy-link-to-branch = رونوشت پیوند به شاخه
commands-checkout-the-commit-at = چک‌اوت کامیت در { $name }
commands-stop-solo = توقف تنها
commands-show-annotation = نمایش حاشیه
commands-this-tag-has-no-annotation = این برچسب هیچ توضیحی ندارد.
commands-push-to-remote = پوش { $name } به ریموت
commands-delete-from-remote = حذف { $name } از ریموت
commands-delete-from = حذف { $tag } از { $remote }؟
commands-delete-remote-tag = حذف برچسب دور
commands-this-deletes-the-tag-on-the = این تگ را روی راه دور برای همه حذف می‌کند. تگ محلی شما حفظ می‌شود.
commands-delete-locally = حذف { $name } به صورت محلی
commands-copy-tag-name = رونوشت نام برچسب
commands-copy-link-to-this-tag = رونوشت پیوند به این برچسب
commands-cherry-pick-commit = اعمال کامیت انتخابی
commands-revert-commit = معکوس کردن تغییرات کامیت
commands-relative-to-parent = نسبت به والد { $number }: { $sha }{ $summary }
commands-relative-to-parent-2 = { $action } نسبت به والد { $number }?
commands-cherry-pick-merge-against-parent = تغییرات ادغام را در مقایسه با والد { $number } ({ $parent }) اعمال کنید.
commands-revert-merge-against-parent = تغییرات ادغام را در مقایسه با والد { $number } ({ $parent }) لغو کنید.
commands-cherry-pick = چری پیک
commands-revert = ریورت
commands-bisect = تقسیم‌بندی
commands-mark-this-commit-good = علامت زدن این commit به عنوان خوب
commands-mark-this-commit-bad = علامت زدن این commit به عنوان بد
commands-skip-this-commit = پرش از این commit
commands-start-bisect-here-bad = شروع تقسیم‌بندی در اینجا (بد)
commands-known-good-commit-branch-or-tag = commit، شاخه یا برچسب شناخته‌شده
commands-start-bisect = شروع تقسیم‌بندی

commands-squash-commits =
    { $count ->
        [one] اسکوچ کردن { $count } کامیت
       *[other] اسکوچ کردن { $count } کامیت
    }

commands-cherry-pick-commits =
    { $count ->
        [one] چری پیک { $count } کامیت
       *[other] چری پیک { $count } کامیت
    }

commands-checkout-branch = چک‌اوت شاخه
commands-checkout-this-commit-detached-head = چک‌اوت این کامیت (HEAD جدا شده)
commands-this-commit = این commit
commands-create-worktree-from-2 = ایجاد worktree از
commands-create-annotated-tag-here = ایجاد برچسب شرح‌دار در اینجا
commands-copy-commit-message = رونوشت پیام commit
commands-copy-link-to-this-commit = رونوشت پیوند به این commit
commands-create-fixup-commit-for-this-commit = ایجاد commit fixup برای این commit
commands-commit-the-currently-staged-changes-as = تغییرات آماده‌شده فعلی را به عنوان یک fixup برای "{ $summary }" کامیت کنید؟
commands-create-fixup = ایجاد Fixup
commands-create-fixup-commit = ایجاد commit fixup
commands-rebase-onto-this-commit = Rebase { $branch } روی این کامیت
commands-edit-commit-history = ویرایش تاریخچه کامیت
commands-create-patch-from-commit = ایجاد وصله از کامیت
commands-share-a-private-patch = به اشتراک‌گذاری یک پچ خصوصی
commands-push-and-start-a-pull-request = { $branch } را Push کنید و یک درخواست ادغام (pull request) را شروع کنید.
commands-compare-commit-against-working-directory = مقایسه commit با شاخۀ کاری
commands-copy-branch-name-2 = کپی نام شاخه: { $name }
commands-pin-to-left-2 = پین کردن به چپ: { $name }
commands-unpin-from-left-2 = حذف پین { $name } از چپ
commands-solo-2 = تنها: { $name }
commands-select-a-commit-on-the-checked = یک کامیت را روی شاخه چک‌اوت شده انتخاب کنید.

commands-interactive-rebase-children-of =
    { $count ->
        [one] Interactive Rebase { $count } فرزند از { $sha }
       *[other] Interactive Rebase { $count } فرزند از { $sha }
    }

commands-interactive-rebase-from-here = Interactive Rebase { $branch } از اینجا

commands-recompose-commits-with-ai =
    { $count ->
        [one] ترکیب { $count } کامیت از اینجا با هوش مصنوعی
       *[other] { $count } کامیت را از اینجا با هوش مصنوعی بازسازی کنید.
    }

commands-squash-into-the-commit-below = فشرده‌سازی در کامیت زیر
commands-drop-commit = رها کردن commit
commands-move-commit-up = جابجایی کامیت به بالا
commands-move-commit-down = حرکت commit به پایین
commands-apply-stash = اعمال Stash
commands-create-branch-from-stash-2 = ایجاد شاخه از استاش…
commands-edit-stash-message = ویرایش پیام stash
commands-stash-message = پیام stash
commands-delete-stash = حذف Stash
commands-delete-this-stash = حذف این stash؟
commands-copy-stash-sha = کپی sha stash
commands-apply-stashed-file = اعمال فایل stash شده
commands-restore-file-from-this-commit = بازگرداندن پرونده از این commit
commands-replace-in-the-working-folder-with = { $file } در پوشه کاری را با نسخه { $sha } جایگزین کنید؟ تغییرات فعلی به عنوان پشتیبان باقی می‌مانند که می‌توانید از Actions بازیابی کنید.
commands-restore-this-file = این پرونده را بازگردانید؟
commands-unstage = لغو آماده‌سازی
commands-stage = آماده‌سازی
commands-stash-file = Stash کردن فایل
commands-discard-changes = حذف تغییرات
commands-discard-unstaged-changes-to-the-rename = تغییرات آماده‌نشده در { $file } را دور بریزید؟ تغییر نام (rename) آماده باقی می‌ماند. می‌توانید این کار را لغو کنید.
commands-discard-all-changes-to-you-can = تمام تغییرات در { $file } را دور بریزید؟ می‌توانید این کار را لغو کنید.
commands-discard = نادیده گرفتن تغییرات
commands-discard-changes-2 = تغییرها را دور بیاندازم؟
commands-ignore-this-file = نادیده گرفتن این پرونده
commands-ignore-all-files-in = همه فایل‌های در "{ $folder }" را نادیده بگیرید.
commands-ignore-all-files-with-extension = همه فایل‌هایی با پسوند { $extension } را نادیده بگیرید.
commands-ignore = & نادیده گرفتن‌
commands-ignore-and-stop-tracking = نادیده گرفتن و متوقف کردن ردیابی
commands-track-files-with-git-lfs = فایل‌های { $extension } را با Git LFS ردیابی کنید.
commands-create-patch-from-file-changes = ایجاد وصله از تغییرات فایل
commands-delete-file = حذف پرونده
commands-delete-file-2 = حذف پرونده
commands-delete-this-file = این پرونده حذف شود؟
commands-permanently-delete-from-the-working-directory = آیا { $file } برای همیشه از پوشهٔ کاری حذف شود؟ محتوای آماده‌نشده یا ردیابی‌نشده از دست می‌رود. تغییرات آماده‌شده حفظ می‌شوند.
commands-lock-file = قفل کردن پرونده
commands-unlock-file = باز کردن قفل فایل
commands-track-this-extension-and-require-a = دنبال کردن این پسوند و درخواست قفل
commands-git-lfs = Git LFS
commands-open-in-external-diff-tool = باز کردن در ابزار Diff خارجی
commands-open-in-external-merge-tool = باز کردن در ابزار ادغام خارجی
commands-copy-file-path = رونوشت مسیر پرونده

commands-stage-files =
    { $count ->
        [one] آماده‌سازی { $count } فایل
       *[other] آماده‌سازی { $count } فایل
    }

commands-unstage-files =
    { $count ->
        [one] آماده‌نشده کردن { $count } فایل
       *[other] آماده‌نشده کردن { $count } فایل
    }

commands-stash-files =
    { $count ->
        [one] Stash کردن { $count } فایل
       *[other] Stash کردن { $count } فایل
    }

commands-discard-changes-to-files =
    { $count ->
        [one] دور ریختن تغییرات در { $count } فایل
       *[other] دور ریختن تغییرات در { $count } فایل
    }

commands-discard-all-changes-to-files =
    { $count ->
        [one] تمام تغییرات در { $count } فایل را دور بریزید؟ می‌توانید این کار را لغو کنید.
       *[other] تمام تغییرات در { $count } فایل را دور بریزید؟ می‌توانید این کار را لغو کنید.
    }

commands-delete-files =
    { $count ->
        [one] حذف { $count } فایل
       *[other] حذف { $count } فایل
    }

commands-delete-these-files = این پرونده ها را حذف کنم؟

commands-permanently-delete-files =
    { $count ->
        [one] { $count } فایل را به طور دائم از دایرکتوری کاری حذف کنید؟
       *[other] { $count } فایل را به طور دائم از دایرکتوری کاری حذف کنید؟
    }

commands-delete-files-2 = حذف پرونده‌ها
commands-copy-file-paths = رونوشت مسیر پرونده
commands-copy-file-contents-to-clipboard = رونوشت محتوای پرونده به تخته یادداشت
commands-open-in = باز کردن در { $editor }
commands-open-file-in-default-program = باز کردن پرونده در برنامۀ پیش‌فرض
commands-file-history-2 = تاریخچه پرونده
commands-containing-folder-history = شامل تاریخچه پوشه‌ها
commands-repo-actions = اقدامات مخزن
commands-navigation = ناوش
commands-command-palette = پالت فرمان
commands-ui = UI
commands-fetch-all = واکشی همه
commands-pull = دریافت و ادغام
commands-push = ارسال
commands-create-branch = ایجاد شاخه
commands-checkout = تغییر شاخه
commands-switch-branch = تغییر شاخه
commands-branch-actions = اعمال شاخه
commands-merge-rebase-fast-forward-compare-branches = merge rebase fast forward مقایسه شاخه‌ها کشیدن و رها کردن
commands-create-tag = ایجاد برچسب
commands-stash = ذخیرهٔ موقت
commands-stash-and-keep-staged-changes = ذخیرهٔ موقت و حفظ تغییرات آماده‌شده
commands-stash-untracked-files-only = ذخیرهٔ موقت فقط برای پرونده‌های ردیابی‌نشده
commands-pop-stash = Stash pop
commands-stage-all-changes = آماده‌سازی همه
commands-unstage-all-changes = لغو آماده‌سازی همه
commands-discard-all-changes = نادیده گرفتن همهٔ تغییرات
commands-reset-hard-all = بازنشانی سخت همه
commands-undo = واگرد
commands-redo = انجام دوباره
commands-focus-commit-message = تمرکز بر پیام کامیت
commands-view-working-directory-changes-wip = نمایش تغییرات پوشۀ کاری wip
commands-search-commits = جستجوی کامیت‌ها
commands-review-commit-ai-context = بررسی زمینه هوش کامیت
commands-file-history = تاریخچه پرونده
commands-history = تاریخچه
commands-blame = بلایم
commands-open-repo-in-vs-code = باز کردن مخزن در VS Code
commands-command-line-console = کنسول خط فرمان
commands-open-external-terminal = باز کردن پایانۀ خارجی
commands-folder-explorer-finder = یابنده مرورگر پوشه‌ها
commands-open-in-file-manager = باز کردن در مدیر پرونده
commands-open-in-external-diff-merge-tool = باز کردن در ابزار خارجی ادغام/تفاوت
commands-configure-gitflow = پیکربندی Gitflow
commands-configure-lfs = پیکربندی lfs
commands-initialize-lfs-on-this-repo = LFS را روی این مخزن مقداردهی اولیه کنید.
commands-prune-lfs-storage = پاکسازی ذخیره‌سازی lfs
commands-review-git-lfs-cache-cleanup = بررسی پاکسازی مخزن نهان Git LFS
commands-configure-commit-signing = پیکربندی امضای کامیت
commands-gpg-ssh-accounts-identity = هویت حسابهای gpg ssh
commands-add-remote = افزودن مخزن راه دور
commands-set-upstream = تنظیم Upstream
commands-add-a-new-worktree = افزودن یک درخت کاری جدید
commands-add-submodule = افزودن زیرماژول
commands-compare-commit-ranges = مقایسه محدوده‌های commit
commands-repository-maintenance = نگهداری مخزن
commands-go-to-head = بروید به HEAD
commands-go-to-line = رفتن به خط
commands-next-change = تغییر بعدی
commands-previous-change = تغییر قبلی
commands-fetch-more-repository-history = واکشی تاریخچه مخزن بیشتر
commands-recover-commits-from-reflog = بازیابی commit از reflog
commands-clean-up-local-branches = مرتب‌سازی شاخه‌های محلی
commands-github-gitlab-bitbucket-azure-jira-trello = github gitlab bitbucket azure jira trello اتصال
commands-integrations = یکپارچه‌سازی‌ها
commands-sparse-checkout = چک‌اوت پراکنده
commands-new-tab = زبانهٔ جدید
commands-close-tab = بستن زبانه
commands-reopen-closed-tab = باز کردن تب بسته شده
commands-open-tabs-list = باز کردن فهرست تبها
commands-jump-to-the-next-open-tab = پرش به زبانۀ باز بعدی
commands-jump-to-the-previous-open-tab = پرش به زبانۀ باز قبلی
commands-move-tab-left = انتقال زبانه به چپ
commands-reorder-rearrange = مرتب‌سازی مجدد
commands-move-tab-right = انتقال زبانه به راست
commands-select-tab-1 = انتخاب تب 1
commands-select-tab-2 = انتخاب تب 2
commands-select-tab-3 = انتخاب تب 3
commands-select-tab-4 = انتخاب تب 4
commands-select-tab-5 = انتخاب تب 5
commands-select-tab-6 = انتخاب تب 6
commands-select-tab-7 = انتخاب تب 7
commands-select-tab-8 = انتخاب تب 8
commands-select-tab-9 = انتخاب تب 9
commands-open-repo = باز کردن مخزن
commands-search-for-a-repository-to-open = جستجو برای باز کردن مخزن
commands-clone-repo = شبیه‌سازی مخزن
commands-init-repo = ایجاد مخزن
commands-initialize-create = مقداردهی اولیه ایجاد
commands-open-workspaces = باز کردن فضاهای کاری
commands-manage-workspaces = مدیریت فضاهای کاری
commands-workspace-group-repositories-create-delete-expor = گروه کاربری مخازن ایجاد حذف خروجی
commands-open-repo-management = باز کردن مدیریت مخزن
commands-repositories-favorites-recent-fetch-all-pull = مخازن مورد علاقه اخیر واکشی همه درخواست‌های ادغام همه
commands-open-favorite-repo-1 = باز کردن مخزن مورد علاقه 1
commands-open-favorite-repo-2 = باز کردن مخزن مورد علاقه 2
commands-open-favorite-repo-3 = باز کردن مخزن مورد علاقه 3
commands-open-favorite-repo-4 = باز کردن مخزن مورد علاقه 4
commands-open-favorite-repo-5 = باز کردن مخزن مورد علاقه 5
commands-open-favorite-repo-6 = باز کردن مخزن مورد علاقه 6
commands-open-favorite-repo-7 = باز کردن مخزن مورد علاقه 7
commands-open-favorite-repo-8 = باز کردن مخزن مورد علاقه 8
commands-open-favorite-repo-9 = باز کردن مخزن مورد علاقه 9
commands-toggle-command-palette = نمایش یا پنهان کردن پالت فرمان‌ها
commands-toggle-left-panel = فعال/غیرفعال کردن پنل چپ
commands-toggle-commit-details-panel = فعال/غیرفعال کردن پنل جزئیات کامیت
commands-in-app-terminal-command-line-console = کنسول خط فرمان پایانه در برنامه
commands-toggle-terminal-panel = فعال/غیرفعال کردن پنل ترمینال
commands-new-terminal-tab = زبانۀ پایانۀ جدید
commands-close-terminal-tab = بستن زبانۀ پایانه
commands-next-terminal-tab = زبانۀ پایانۀ بعدی
commands-previous-terminal-tab = زبانۀ پایانۀ قبلی
commands-select-terminal-tab-1 = انتخاب تب ترمینال 1
commands-select-terminal-tab-2 = انتخاب تب ترمینال 2
commands-select-terminal-tab-3 = انتخاب تب ترمینال 3
commands-select-terminal-tab-4 = انتخاب تب ترمینال 4
commands-select-terminal-tab-5 = انتخاب تب ترمینال 5
commands-select-terminal-tab-6 = انتخاب تب ترمینال 6
commands-select-terminal-tab-7 = انتخاب تب ترمینال 7
commands-select-terminal-tab-8 = انتخاب تب ترمینال 8
commands-select-terminal-tab-9 = انتخاب تب ترمینال 9
commands-increase-zoom = افزایش زوم
commands-decrease-zoom = کوچک کردن بزرگنمایی
commands-reset-zoom = ریست زوم
commands-toggle-toolbar-labels = زدن ضامن برچسبهای میله ابزار
commands-toggle-menus-in-title-bar = فعال/غیرفعال کردن منوها در نوار عنوان
commands-switch-theme = تغییر تم
commands-switch-to-profile = سودهی به پروفایل
commands-keyboard-shortcuts = میان‌برهای صفحه‌کلید
commands-preferences-options = گزینه‌های ترجیحات
commands-settings = تنظیمات
commands-activity-log = ثبت فعالیت
commands-logs = لاگ‌ها
commands-filter-the-left-panel = پالایش قاب چپ
commands-toggle-full-screen = فعال/غیرفعال کردن حالت تمام صفحه
commands-global = جهانی
commands-repository = مخزن
commands-terminal = پایانه
commands-open-a-repository-first = ابتدا یک مخزن باز کنید
commands-open-a-files-changes-first = باز کردن تغییرات یک پرونده
commands-external-comparison-of-saved-commits-ranges = مقایسهٔ خارجی commitها ، محدوده‌ها و stashes ذخیره‌شده در دسترس نیست. از diff در برنامه برای این گزینش استفاده کنید.
commands-there-is-no-favorite-repository = هیچ مخزن مورد علاقه { $number } وجود ندارد.
commands-editor-ide = ویرایشگر { $group } ide
commands-open-repo-in = باز کردن مخزن در { $name }
commands-local-branch = شاخه محلی
commands-remote-branch = شاخه راه دور
commands-tag = برچسب
commands-current-choice = جاری
commands-workspace = فضای کاری

commands-workspace-repositories =
    { $count ->
        [one] { $count } مخزن
       *[other] { $count } مخزن
    }

commands-local = محلی
commands-remote = راه دور
commands-branches = شاخه‌ها
commands-tags = برچسب‌ها
commands-files = پرونده‌ها
commands-search-for-commands-and-actions-e = جستجوی دستورها و عملیات (مانند باز کردن مخزن)
commands-search-for-a-branch-to-checkout = جستجو برای شاخه برای چک‌اوت
commands-choose-the-source-branch = انتخاب شاخه منبع
commands-choose-the-target-branch-or-tag = برگزیدن شاخه یا برچسب هدف
commands-search-for-a-file-to-view = جستجو برای یک فایل برای مشاهده تاریخچه / blame آن
commands-search-for-a-file-to-view-2 = جستجو برای یک فایل برای مشاهده اینکه چه کسی چه کرده است (یعنی blame آن)
commands-search-for-a-theme-to-switch = به دنبال تم برای تغییر آن بگردید.
commands-search-for-a-profile-to-switch = جستجو برای یک پروفایل برای تغییر به
commands-search-for-a-workspace-to-open = جستجوی یک فضای کاری برای باز کردن
commands-loading-files = در حال بارگذاری فایل‌ها…
commands-no-matches = هیچ تطابقی یافت نشد
commands-filter-shortcuts-f = میان‌برهای پالایه ({ $menu } + F)
commands-preview-default-for = پیش‌نمایش پیش‌فرض برای { $command }
commands-reset = بازنشانی
commands-press-keys = فشردن کلیدها…
commands-click-then-press-the-new-keys = کلیک کنید، سپس کلیدهای جدید را فشار دهید (Esc لغو می‌کند، Backspace حذف می‌کند).
commands-same-scope-conflict = تضاد در همان دامنه
commands-context-overlap = همپوشانی زمینه
commands-available-throughout-gitcraft-including-its-text = در دسترس در سراسر GitCraft، از جمله فیلدهای متنی آن.
commands-available-throughout-gitcraft-when-a-text = در تمام GitCraft در دسترس است وقتی یک فیلد متنی تمرکز ندارد.
commands-requires-an-open-repository-editor-shortcuts = نیازمند یک مخزن باز است. میان‌برهای ویرایشگر وقتی که قاب آن‌ها کلید را مدیریت می‌کند، اولویت دارند.
commands-controls-the-built-in-terminal-for = ترمینال داخلی را برای مخزن فعال کنترل می‌کند.

commands-also-assigned-to =
    { $scope }
    { $hint }

    همچنین به
    { $others }

commands-no-shortcut = هیچ میانبر
commands-default = پیش‌فرض · { $shortcut }
commands-restore-default = بازگرداندن پیش‌فرض
commands-cancel = لغو
commands-default-also-assigned-to = پیش‌فرض نیز به { $overlaps } اختصاص داده شده است.
commands-built-in = داخلی
commands-select-a-graph-row = برگزیدن سطرِ گراف
commands-stage-or-unstage-the-file-in = آماده کردن یا آماده‌نشده کردن فایل در دیف
commands-save-file-edits = ذخیره‌ی ویرایشهای پرونده
commands-custom-shortcuts-need-ctrl-alt-or = میانبرهای سفارشی نیاز به Ctrl، Alt، یا تغییر دهنده پلت فرم (یا یک کلید F) دارند.
commands-arrow-keys-or-j-k = ↑ / ↓ یا J / K
commands-home-end-keys = Home / End
commands-select-the-first-or-last-graph-row = برگزیدن اولین یا آخرین سطر بارشده نمودار
commands-clear-the-graph-selection-or-close = پاک کردن گزینش نمودار یا بستن نمای فعال
commands-commit-from-the-summary-or-description = commit از خلاصه یا توصیف

commands-discard-review-details =
    { $prompt }

    { $items }

commands-discard-inverse-preview =
    تغییراتی که به { $file } اعمال خواهد شد (+ یک خط را بازیابی می‌کند، - یک خط را حذف می‌کند)

    { $changes }

commands-discard-preview-limited = پیش‌نمایش کوتاه شد. کنش شامل گزینش کامل است.
commands-select-the-line-in-the-file-editor = برگزیدن خط در ویرایشگر پرونده ، سپس بعدی
commands-insert-a-line-below-or-above-in-the = درج یک خط در زیر یا بالای ویرایشگر پرونده‌ها
commands-indent-or-outdent-lines-in-the-file = باز کردن یا بستن خطوط در ویرایشگر پرونده
commands-expand-or-shrink-the-selection-in-the = گسترش یا کاهش گزینش در ویرایشگر پرونده

commands-discard-inverse-with-mode =
    دور ریختن این خطوط در { $file } همچنین تغییر حالت فایل زیر را معکوس می‌کند.
    { $mode }

    خطوط برای بازیابی (+) یا حذف (-)
    { $changes }
