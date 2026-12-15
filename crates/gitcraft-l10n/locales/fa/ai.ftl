ai-your-draft-changed-while-this-was =
    { "" }

    پیش‌نویس شما در حین تولید این فایل تغییر کرده است.

ai-generated-commit-message = پیام کامیت تولید شده
ai-use-generated-message = استفاده از پیام تولیدشده
ai-the-ai-size-limit-was-reached = به حد اندازه AI رسیده شد. GitCraft خلاصه‌ای از پرونده‌های تغییر یافته را آماده کرد.

ai-your-stash-title-changed-while-this =
    { $text }

    عنوان استاش شما در حین تولید تغییر کرده است.

ai-generated-stash-title = عنوان ذخیره موقت تولید شده
ai-use-generated-title = استفاده از عنوان تولید شده

ai-generated-using-your-selected-ai-connection =
    { $text }

    با استفاده از اتصال هوش مصنوعی انتخاب‌شده شما تولید شد. پیش از استفاده ، نتیجه را بررسی کنید.

ai-create-commits-button =
    { $count ->
        [one] ایجاد { $count } کامیت
       *[other] ایجاد { $count } کامیت
    }

ai-create-commits-list =
    { $list }

    می‌توانید با { app-undo } این کار را لغو کنید.

ai-create-commits-title =
    { $count ->
        [one] ایجاد { $count } کامیت؟
       *[other] ایجاد { $count } کامیت؟
    }

ai-the-request-returned-no-error-details = درخواست هیچ جزئیات خطایی برنگرداند. دوباره تلاش کنید یا اتصال را در { core-ai-settings } آزمایش کنید.
ai-could-not-generate-a-commit-message = نتوانست پیام commit را تولید کند. { $error }
ai-checking-which-files-to-share = بررسی فایل‌هایی که باید به اشتراک گذاشته شوند…
ai-send-and-continue = ارسال و ادامه
ai-send-these-untracked-files-to-ai = این فایل‌های ردیابی‌نشده را به هوش ارسال کنید؟
ai-writing-a-commit-message = نوشتن پیام commit…
ai-naming-the-stash = نام‌گذاری ذخیره موقت…
ai-grouping-your-changes-into-commits = گروه‌بندی تغییرات شما به commitها…
ai-review-commit-ai-context = بازبینی متن AI commit
ai-close = بستن
ai-preset-name = نام پیش‌تنظیم
ai-instructions = دستورالعمل‌ها
ai-ai-instruction-preset = پیش‌فرض دستورالعمل AI
ai-save-preset = ذخیرۀ پیش‌تنظیم
ai-an-instruction-preset-already-has-that = یک پیش‌فرض دستورالعمل از قبل این نام را برای این ویژگی دارد.
ai-delete-preset = حذف پیش‌فرض
ai-explain-again = دوباره توضيح بده
ai-explain = توضیح: { $summary }
ai-explaining-the-commit = توضیح کامیت…
ai-what-changes = { $branch } چيزايي رو تغيير ميده
ai-explaining = توضیح { $branch }…
ai-no-branch-to-compare-with = شاخه‌ای برای مقایسه وجود ندارد
ai-commit-or-stash-your-working-changes = تغییر یا stash تغییرات کاری خود را اول، بنابراین فقط این commits دوباره ترکیب می‌شوند.

ai-recompose-commits-text =
    { $count ->
        [one] جدیدترین کامیت این شاخه لغو خواهد شد و تغییرات آن در پوشهٔ کاری باقی خواهد ماند. هوش مصنوعی تغییرات را به کامیت‌های جدید تقسیم خواهد کرد. پیش از ثبت می‌توانید نتیجه را بررسی کنید و با «{ app-undo }» کامیت اصلی را برگردانید.
       *[other] تعداد { $count } کامیت آخر این شاخه لغو خواهند شد و تغییرات آن‌ها در پوشهٔ کاری باقی خواهد ماند. هوش مصنوعی تغییرات را به کامیت‌های جدید تقسیم خواهد کرد. پیش از ثبت می‌توانید نتیجه را بررسی کنید و با «{ app-undo }» کامیت‌های اصلی را برگردانید.
    }

ai-recompose = بازسازی

ai-recompose-commits-title =
    { $count ->
        [one] بازسازی { $count } کامیت با هوش مصنوعی؟
       *[other] بازسازی { $count } کامیت با هوش مصنوعی؟
    }

ai-explain-working-changes = توضیح تغییرات کاری
ai-explaining-the-working-changes = توضیح تغییرات کاری…
ai-merging-both-sides = ادغام دو طرف…
ai-writing-the-pull-request = نوشتن درخواست ادغام…
