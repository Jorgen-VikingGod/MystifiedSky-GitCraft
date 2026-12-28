diff-unstaged = آماده‌نشده
diff-staged = آماده
diff-working-folder = پوشه کاری
diff-copy-previous-path = رونوشت مسیر قبلی
diff-previous-path = مسیر قبلی
diff-copy-current-path = رونوشت مسیر جاری
diff-current-path = مسیر جاری
diff-size-gib = { $size } GiB
diff-size-mib = { $size } MiB
diff-size-kib = { $size } KiB

diff-size-bytes =
    { $count ->
        [one] { $count } بایت
       *[other] { $count } بایت
    }

diff-cached-locally = کش شده محلی
diff-download-required = بارگیری مورد نیاز است
diff-git-lfs-status-unavailable = وضعیت Git LFS در دسترس نیست
diff-git-lfs-object = شیء Git LFS
diff-object = شیء { $oid }
diff-object-2 = صص { $old }-{ $oid }.
diff-install-or-enable-git-lfs-to = نصب یا فعال کردن Git LFS برای بازیابی شیء ذخیره شده.
diff-the-working-file-contains-a-pointer = پروندۀ کاری شامل یک اشاره‌گر است. شیء را قبل از بازگرداندن آن بارگیری کنید.
diff-gitcraft-could-not-verify-this-pointer = GitCraft نتوانست این اشاره‌گر را با فایل‌های آماده و کامیت شده مقایسه کند. نسخه‌های آن و هرگونه افزونه Git LFS را بررسی کنید.
diff-restore-the-working-file-to-replace = بازگرداندن پرونده کاری برای جایگزینی اشاره گر آن با محتوای نهانگاه.
diff-download-this-revisions-object-to-the = بارگیری شیء این بازنگری به نهان‌گاه محلی.
diff-the-object-is-available-in-the = شیء در نهان‌گاه برای این بازنگری در دسترس است.
diff-download-object = دانلود شیء
diff-restore-working-file = بازگرداندن پرونده کاری
diff-reveal-working-file = نمایش فایل کاری
diff-file-exceeds-the-preview-limit = فایل از محدودیت پیش‌نمایش { $limit } فراتر رفت
diff-binary-file = پروندۀ دودویی
diff-after = بعد از
diff-before = قبل از
diff-load-preview-up-to-20-mib = بارگذاری پیش‌نمایش (تا 20 MiB)
diff-the-file-no-longer-matches-the = فایل دیگر با پیش‌نمایش کدگذاری مطابقت ندارد. قبل از ذخیره، فرمت را دوباره بررسی کنید.
diff-encoding = کدگذاری
diff-keep-current-encoding = کدگذاری جاری را نگه دارید
diff-utf-8-with-bom = UTF-8 با BOM
diff-line-endings = پایان خطوط
diff-keep-normal-save-behavior = رفتار ذخیرۀ عادی را حفظ کنید
diff-convert-all-to-lf = تبدیل همه به LF
diff-convert-all-to-crlf = تبدیل همه به CRLF

diff-only-the-line-endings-changed =
    فقط پایان‌بندی خطوط تغییر کرده است. هر خط به صورت بدون تغییر نمایش داده می‌شود.
    { $old ->
        [crlf] CRLF
        [lf] LF
       *[mixed] ترکیبی از CRLF و LF
    } → { $new ->
        [crlf] CRLF
        [lf] LF
       *[mixed] ترکیبی از CRLF و LF
    }

diff-preview = پیش‌نمایش
diff-review-file-format = بازنگری قالب پرونده
diff-file-format-preview-unavailable = پیش‌نمایش فرمت فایل در دسترس نیست

diff-file-format-summary =
    { $file }

    رمزگشای مخزن · { $decoder }
    خطوط ویرایشگر جدید · { $editor_endings }

    روی دیسک
    { $original_encoding } · { $original_lines } · { $original_bytes ->
        [one] { $original_bytes } بایت
       *[other] { $original_bytes } بایت
    }

    پس از ذخیره
    { $output_encoding } · { $output_lines } · { $output_bytes ->
        [one] { $output_bytes } بایت
       *[other] { $output_bytes } بایت
    }

diff-preview-file-format = قالب پیش‌نمایش پرونده‌ها
diff-save-reviewed-format = ذخیره فرمت بازبینی شده
diff-the-editor-changed-review-the-file = ویرایشگر تغییر کرد. قالب پروندۀ را دوباره بررسی کنید.
diff-saved = ذخیره شده { $name }
diff-save-this-file-as-utf-8 = این فایل را به عنوان UTF-8 ذخیره کنید؟
diff-the-current-encoding-cannot-represent-every = کدگذاری فعلی نمی‌تواند تمام کاراکترها را نمایش دهد. فایل اصلی بدون تغییر است. آیا این فایل را با علامت ترتیب بایت به UTF-8 تبدیل کنید تا متن شما حفظ شود؟
diff-save-as-utf-8 = ذخیره به عنوان UTF-8
diff-some-bytes-could-not-be-decoded = برخی بایت‌ها قابل رمزگشایی نبودند. قبل از ویرایش، کدگذاری مخزن صحیح را انتخاب کنید.
diff-back-to-commit-details-esc = برگشت به جزئیات commit) Esc (
diff-back-to-comparison-esc = برگشت به مقایسه) Esc (
diff-back-to-working-changes-esc = بازگشت به تغییرات کاری (Esc)
diff-unstage-file = لغو آماده‌سازی پرونده
diff-stage-file = آماده‌سازی پرونده
diff-binary = باینری
diff-previous-change = تغییر قبلی
diff-next-change = تغییر بعدی
diff-previous-change-shortcut = تغییر قبلی ({ $shortcut })
diff-next-change-shortcut = تغییر بعدی ({ $shortcut })
diff-diff-view = نمای تفاوت
diff-file-view = نمای پرونده
diff-hunk-view = نمای تکه (Hunk View)
diff-inline-view = نمای در خط
diff-split-view = نمای تقسیم‌شده
diff-diff-display-settings = تنظیمات نمایش تفاوت
diff-display = نمایش
diff-word-wrap = شکستن کلمه
diff-moved-to-line = به خط { $line } منتقل شد
diff-moved-from-line = از خط { $line } منتقل شد
diff-collapse-unchanged-lines = فشرده‌سازی خطوط تغییرناپذیر

diff-show-hidden-unchanged-lines =
    { $count ->
        [one] نمایش 1 خط تغییرناپذیر
       *[other] نمایش { $count } خط تغییرناپذیر
    }

diff-diff-options = گزینه‌های Diff
diff-whitespace = فضای خالی
diff-show-all-whitespace-changes = نمایش همۀ تغییرات فضای خالی
diff-ignore-whitespace-at-line-ends = نادیده گرفتن & فاصله‌ی خالی در انتهای خط‌
diff-ignore-changes-in-indentation-and-spacing = نادیده گرفتن تغییرات در فروکشیدن و فاصله‌گذاری
diff-ignore-all-whitespace = نادیده گرفتن تمام فضاهای خالی
diff-line-matching = تطبیق خط
diff-algorithm-git-default = پیش‌فرض Git
diff-algorithm-myers = Myers
diff-algorithm-minimal = حداقل
diff-algorithm-patience = Patience
diff-algorithm-histogram = هیستوگرام
diff-context-lines = خطوط متنی
diff-reset-diff-options = بازنشانی گزینه‌های Diff
diff-preview-the-markdown = پیش‌نمایش Markdown
diff-show-the-markdown-code = نمایش کد Markdown
diff-find-in-file = پیدا کردن در پرونده
diff-lfs-locked-by-you = LFS توسط شما قفل شده است
diff-another-user = کاربر دیگر
diff-lfs-locked-by = LFS توسط { $owner } قفل شده
diff-could-not-verify-lfs-lock = نتوانست قفل LFS را تأیید کند
diff-checking-lfs-lock = بررسی قفل LFS…
diff-lfs-read-only = فقط خواندن LFS
diff-lock-file = قفل کردن پرونده
diff-edit-in-working-directory = ویرایش در پوشۀ کاری
diff-edit-this-file = ویرایش این پرونده
diff-edit-the-working-folder-copy-of = ویرایش رونوشت پوشه‌ی کاری از این پرونده
diff-save-changes = ذخیرۀ تغییرات
diff-save-ctrl-s = ذخیره (Ctrl+S)
diff-cancel = لغو
diff-review-format = فرمت بازبینی…
diff-blame = بلایم
diff-history = تاریخچه
diff-open-the-current-file-in-your = باز کردن پرونده‌ی جاری در ویرایشگر پیکربندی‌شده‌تان
diff-open-working-copy = باز کردن رونوشت کاری
diff-this-file-does-not-exist-in = این پرونده در فهرست راهنمای کاری وجود ندارد.
diff-loading = در حال بارگذاری…
diff-this-diff-exceeded-the-hunk-limit = این تفاوت از حد هنک تجاوز کرد. نمایش مقایسه کامل با اعمال سطح پرونده.
diff-find-in-modified = پیدا کردن در تغییرات
diff-find-in-original = پیدا کردن در اصلی
diff-comparing = در حال مقایسه…
diff-loading-diff = بارگذاری diff…
diff-no-text-changes-to-show = هیچ تغییر متنی برای نمایش وجود ندارد.

diff-show-unchanged-lines-above =
    { $count ->
        [one] نمایش 1 خط تغییرناپذیرتر بالاتر
       *[other] نمایش { $count } خط تغییرناپذیرتر بالاتر
    }

diff-show-unchanged-lines-below =
    { $count ->
        [one] نمایش 1 خط دیگر بدون تغییر
       *[other] نمایش { $count } خط تغییرناپذیرتر
    }

diff-stage-hunk = آماده‌سازی بخش

diff-stage-lines =
    { $count ->
        [one] آماده‌سازی { $count } خط
       *[other] آماده‌سازی { $count } خط
    }

diff-discard-hunk = حذف بخش (Hunk)

diff-discard-lines =
    { $count ->
        [one] حذف { $count } خط
       *[other] حذف { $count } خط
    }

diff-stash-hunk = ذخیرهٔ موقت بخش
diff-stash-selected-lines = ذخیرهٔ موقت خطوط انتخاب شده
diff-unstage-hunk = آماده‌نشده کردن بخش

diff-unstage-lines =
    { $count ->
        [one] آماده‌نشده کردن { $count } خط
       *[other] آماده‌نشده کردن { $count } خط
    }

diff-stash-lines =
    { $count ->
        [one] ذخیرهٔ موقت { $count } خط
       *[other] ذخیرهٔ موقت { $count } خط
    }

diff-select-all-changes-in-hunk = برگزیدن همه تغییرات در تکه
diff-clear-line-selection = پاک کردن گزینش خط

diff-copy-lines =
    { $count ->
        [one] کپی { $count } خط
       *[other] کپی { $count } خط
    }

diff-copy-hunk = کپی بخش (Hunk)
diff-revert-hunk-in-working-tree = بازگشت بخش در درخت کاری

diff-revert-lines-in-working-tree =
    { $count ->
        [one] بازگشت { $count } خط در درخت کاری
       *[other] بازگشت { $count } خط در درخت کاری
    }

diff-apply-the-inverse-of-this-hunk = معکوس این بخش را به دایرکتوری کاری خود اعمال کنید

diff-discard-lines-confirm =
    { $count ->
        [one] حذف { $count } خط؟
       *[other] حذف { $count } خط؟
    }

diff-discard-this-hunk = حذف این بخش (Hunk)؟
diff-discard = نادیده گرفتن تغییرات
diff-these-changes-are-removed-from-the = این تغییرات از پوشۀ کاری حذف می‌شوند. می‌توانید با استفاده از بازگرداندن ، آنها را برگردانید.

diff-fold-line =
    { $action ->
        [unfold] باز کردن خط { $line }
       *[fold] جمع کردن خط { $line }
    }

diff-go-to-sticky-line = برو به خط { $line }
diff-fold-all = جمع کردن همه
diff-unfold-all = باز کردن همه
diff-side-by-side = کنار هم
diff-swipe = کشویی
diff-onion-skin = پوست پیازی
diff-difference = تفاوت
diff-image-view = تصویر
diff-swipe-position = موقعیت کشویی
diff-swipe-how-to = جداکننده را برای جابه‌جایی بکشید، برای جابه‌جایی نما Shift را نگه دارید و بکشید، یا با فوکوس روی آن از کلیدهای جهت‌دار استفاده کنید.
diff-needs-both-versions = به هر دو نسخه نیاز دارد
diff-fit = تنظیم اندازه
diff-actual-size = اندازه واقعی
diff-show-one-image-pixel-per-screen = نمایش یک پیکسل تصویر در هر پیکسل صفحه نمایش
diff-linked-zoom = زوم پیوسته
diff-after-opacity = بعد از شفافیت
diff-drag-to-pan-both-images = کشیدن برای چرخاندن هر دو تصویر
diff-drag-to-pan = برای جابه‌جایی بکشید
diff-image-sensitivity = حساسیت
diff-image-sensitivity-tip = میزان تفاوتی که یک پیکسل باید داشته باشد تا تغییر‌یافته شمرده شود. مقدار کمتر سخت‌گیرانه‌تر است.
diff-comparing-images = در حال مقایسه تصاویر…

diff-image-pixels-changed =
    { $count ->
        [one] { $count } پیکسل تغییر کرد ({ $percent } %)
       *[other] { $count } پیکسل تغییر کرد ({ $percent } %)
    }

diff-images-identical = تصاویر یکسان هستند.
diff-image-different-sizes = اندازهٔ تصاویر متفاوت است؛ نواحی بیرون از هم‌پوشانی تغییر‌یافته به شمار می‌آیند.
diff-image-compared-reduced = در اندازهٔ کوچک‌شده مقایسه شد.
diff-could-not-compare-images = نتوانستیم این تصاویر را مقایسه کنیم: { $error }
diff-image-too-large = { $width } × { $height } پیکسل برای نمایش بسیار بزرگ است
diff-no-image = تصویری وجود ندارد
diff-loading-image = در حال بارگذاری تصویر…
diff-could-not-preview-this-image = نتوانستیم این تصویر را پیش‌نمایش کنیم
diff-json-syntax-error = خطای نحوی JSON. { $error }
diff-synchronize-scrolling = همگام‌سازی اسکرول
diff-resize-comparison-panes = تغییر اندازه پنل‌های مقایسه
diff-original = اصل
diff-modified = تغییریافته
diff-cursor-undo = لغو مکان‌نما
diff-cursor-redo = تکرار مکان‌نما
diff-copy-with-syntax-highlighting = رونوشت با مشخص‌سازی نحو
diff-previous = قبلی
diff-previous-match-shift-enter = تطابق قبلی (Shift+Enter)
diff-next = بعدی
diff-next-match-enter = تطابق بعدی) Enter (
diff-match-case = تطبیق حروف بزرگ و کوچک
diff-word = کلمه
diff-match-whole-word = تطابق کل کلمه
diff-use-regular-expression = استفاده از عبارت منظم
diff-invalid-regular-expression = عبارت منظم نامعتبر
diff-no-matches = هیچ تطابقی یافت نشد
diff-close-find = بستن جست‌وجو
diff-go-to-line-hint = خط (1–{ $lines }) یا خط:ستون
diff-enter-a-line-from-1-to = یک خط از 1 تا { $lines } وارد کنید
diff-close-go-to-line = بستن رفتن به خط
diff-open-a-text-file-to-go-to = باز کردن پروندۀ متن برای رفتن به یک خط
diff-replace = جایگزینی
diff-show-replacement-controls = نمایش کنترلهای جایگزین
diff-replace-with = جایگزینی با
diff-replace-match = جایگزینی تطبیقی
diff-replace-all = جایگزینی همۀ
diff-the-result-would-be-larger-than = نتیجه بزرگتر از 8 MiB خواهد بود، بنابراین هیچ چیز جایگزین نشده است.
diff-copy = کپی
diff-select-all = برگزیدن همه
diff-diff-overview = نمای کلی تفاوت
diff-minimap = مینی‌نقشه
diff-minimap-status = در سمت چپ، علامت‌های سبز اضافات، علامت‌های آبی ویرایش‌ها و علامت‌های قرمز حذف‌ها را نشان می‌دهند. دو خط سمت راست ابتدا تغییرات آماده و سپس تغییرات آماده‌نشده را نشان می‌دهند.
diff-gutter-staged = تغییر آماده. راست کلیک کنید تا بخش (hunk) آن را از آماده‌سازی خارج کنید.
diff-gutter-unstaged = تغییر آماده‌نشده. راست کلیک کنید برای اقدامات بخش (hunk).
diff-gutter-hunk = بخش { $number }
diff-more-unicode-characters-in-this-file = کاراکترهای یونیکد بیشتری در این فایل وجود دارد. اولین 1000 مورد نمایش داده می‌شود.
diff-invisible-unicode-character-u = کاراکتر نامرئی یونیکد U+{ $code }
diff-unicode-character-u-resembles = کاراکتر یونیکد U+{ $code } مشابه { $other } است.
diff-unicode-character-u-resembles-u = کاراکتر یونیکد U+{ $code } شبیه U+{ $other } است
diff-outline = طرح‌بندی
diff-filter-symbols = اعلامیه‌های پالایۀ و سرآیندها
diff-outline-empty = هیچ اعلامیه یا سرآیند تطابقی وجود ندارد.
diff-outline-limit = نتایج از { $count } مورد اول نمایش داده می‌شود.
diff-outline-entry = { $line }  { $label }
diff-search-every-line = همۀ خطوط
diff-search-deletions = خطوط حذف شده
diff-search-additions = خطوط اضافه‌شده
diff-search-context = خطوط بدون تغییر
diff-inline-blame = بلامی‌سازی درون خطی
diff-inline-blame-paused = بلام (blame) درون‌خطی در حالی که این فایل ویرایش‌های ذخیره نشده دارد، متوقف شده است.
diff-inline-blame-stale = Blame دیگر با این پرونده تطابق ندارد. برای دوباره تلاش کردن ، diff را بازیابی کنید.
diff-json-compare = مقادیر JSON را مقایسه کنید
diff-json-invalid = هر دو نسخه باید شامل JSON معتبر باشند. از diff متن برای بررسی این تغییرات استفاده کنید.
diff-json-same = مقادیر JSON تجزیه‌شده تطابق دارند. متن diff را برای کلیدهای تکراری و تفاوت‌ها در دقت عددی بررسی کنید.
diff-json-shortened = ... متن تفاوت را باز کنید تا تغییرات باقی‌مانده را بررسی کنید.

diff-json-result =
    هر مسیر مقدار قبلی) - (و مقدار جدید (+) را نشان می‌دهد. آرایه ها از موقعیت استفاده می‌کنند. کلیدهای تکراری از آخرین مقدار استفاده می‌کنند.

    { $changes }

diff-external-update = فایل خارج از GitCraft تغییر کرده است یا قابل تأیید نیست. قبل از ذخیره، نسخه دیسک را بررسی کنید.
diff-copy-unsaved = کپی متن ذخیره‌نشده
diff-reload-working = بارگذاری مجدد از دیسک
diff-format-buffer = قالب‌بندی با ابزار خارجی
diff-formatter-error = قالب‌بندی شکست خورد
diff-formatter-unchanged = فرمت‌دهنده متن یکسانی را برگرداند.
diff-formatter-title = پیش‌نمایش متن قالب‌بندی‌شده
diff-formatter-review = بررسی متن قالب‌بندی‌شده. اعمال آن ، پیش‌نویس را تغییر می‌دهد. برای نوشتن پروندۀ جداگانه ، ذخیره کنید.
diff-formatter-apply = اعمال به پیش‌نویس
diff-formatter-final-newline = خط جدید نهایی وجود دارد
diff-formatter-no-final-newline = خط جدید نهایی وجود ندارد
diff-formatter-endings = LF × { $lf }, CRLF × { $crlf }, { $final_break }
diff-formatter-endings-before = پایان‌بندی خط فعلی: { $details }
diff-formatter-endings-after = پایان‌بندی خط قالب‌بندی شده: { $details }
diff-ignore-blank-lines = نادیده گرفتن تغییرات در خطوط خالی
diff-character-marks = مشخص کردن نویسه‌های تغییریافته در کلمات
diff-recovery-found = GitCraft یک پیش‌نویس ذخیره‌نشده برای این پرونده پیدا کرد. بازگرداندن آن، پرونده را بدون تغییر بر روی دیسک باقی می‌گذارد.
diff-recovery-restore = بازگرداندن پیش‌نویس
diff-recovery-remove = حذف پیش‌نویس ذخیره‌شده
diff-recovery-unavailable = پشتیبان‌گیری پیش‌نویس در دسترس نیست. ممکن است پنجره دیگری در حال ویرایش این فایل باشد، یا پشتیبان‌گیری نتوانسته نوشته شود.
diff-recovery-conflict = فایل روی دیسک تغییر کرده است. قبل از بستن این پیش‌نویس، متن زیر را کپی کنید. GitCraft نسخه دیسک را حفظ خواهد کرد.
diff-recovery-loading = بررسی برای یک پیش‌نویس ذخیره‌نشده…
diff-recovery-cleanup = GitCraft نتوانست پشتیبان را حذف کند. برای بازبینی پیش‌نویس ذخیره‌شده، پرونده را دوباره باز کنید یا دوباره سعی کنید آن را حذفید.
diff-recovery-retry = تلاش مجدد از پشتیبان‌گیری پیش‌نویس
diff-structure-title = تغییرات ساختاری در { $file }
diff-structure-limit = مقایسه فایل‌ها تا 1 MiB در هر نسخه.
diff-compare-toml = مقادیر TOML را مقایسه کنید
diff-compare-json-lines = مقایسه خطوط JSON
diff-compare-blocks = مقایسه اعلامیه‌ها
diff-json-lines-invalid = هر خط در هر دو فایل باید یک مقدار JSON داشته باشد.

diff-json-lines-result =
    اولین عدد مسیر ، شاخص رکورد است ، که از صفر شروع می‌شود. مقادیر قبلی از - استفاده می‌کنند و مقادیر جدید از + استفاده می‌کنند. کلیدهای تکراری از آخرین مقدار استفاده می‌کنند.

    { $changes }

diff-toml-limit = مدخلهای TOML زیادی وجود دارد یا مسیرهای آنها بسیار طولانی است. در عوض از diff متن استفاده کنید.
diff-toml-invalid = هر دو نسخه باید دارای TOML معتبر باشند.
diff-toml-same = مقادیر تجزیه‌شده TOML تطابق دارند. توضیحات و ترتیب کلیدها نادیده گرفته می‌شوند.

diff-toml-result =
    هر مسیر مقدار قبلی) - (و مقدار جدید (+) را نشان می‌دهد. نمایه‌های آرایه از صفر شروع می‌شوند.

    { $changes }

diff-structure-source-limit = مقایسه تا 20000 خط در هر نسخه با حداکثر 2000 بایت در هر خط.
diff-structure-no-blocks = هیچ بلوک نام‌گذاری‌شده شناخته نشد. مقایسه متن را بررسی کنید.
diff-structure-order = ترتیب اعلان‌ها تغییر کرده است.
diff-structure-other = متن یا طرح‌بندی خارج از بلوک‌های شناخته شده تغییر کرد.
diff-structure-same-blocks = اعلامیۀ شناخته‌شده تطابق دارد. برای جزئیات ، متن diff را بررسی کنید.

diff-structure-blocks =
    محدوده خط قبلی) - (و جدید (+) برای اعلام تغییر یافته. این خلاصه ، بلوکهای نام‌گذاری شده را با یک پرانتز باز کردن در خط اعلام تشخیص می‌دهد. متن آنها را ، از جمله قالب‌بندی ، مقایسه می‌کند.

    { $changes }

diff-hunk-only-line-endings =
    فقط پایان خط‌ها تغییر کرده‌اند.
    { $old ->
        [crlf] CRLF
        [lf] LF
       *[mixed] ترکیبی از CRLF و LF
    } → { $new ->
        [crlf] CRLF
        [lf] LF
       *[mixed] ترکیبی از CRLF و LF
    }
