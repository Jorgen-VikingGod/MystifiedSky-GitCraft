ai-your-draft-changed-while-this-was =
    { "" }

    تغيّرت مسودة رسالة الالتزام أثناء إنشاء الرسالة.

ai-generated-commit-message = رسالة الإيداع المُولَّدة
ai-use-generated-message = استخدام الرسالة المولدة
ai-the-ai-size-limit-was-reached = تم الوصول إلى الحد الأقصى لحجم AI. GitCraft أعد ملخصا من الملفات المتغيرة.

ai-your-stash-title-changed-while-this =
    { $text }

    تم تغيير عنوان حفظك المؤقت أثناء إنشائه.

ai-generated-stash-title = عنوان الحفظ المؤقت المُولَّد
ai-use-generated-title = استخدام العنوان المولد

ai-generated-using-your-selected-ai-connection =
    { $text }

    تم توليده باستخدام اتصال الذكاء الاصطناعي الذي اخترته. انظر إلى النتيجة قبل استخدامها.

ai-create-commits-button =
    { $count ->
        [zero] إنشاء { $count } إيداعات
        [two] إنشاء { $count } إيداع
        [one] إنشاء { $count } إيداع
        [few] إنشاء { $count } إيداعات
        [many] إنشاء { $count } إيداع
       *[other] إنشاء { $count } إيداع
    }

ai-create-commits-list =
    { $list }

    يمكنك إلغاء هذا مع إلغاء.

ai-create-commits-title =
    { $count ->
        [zero] إنشاء { $count } إيداعات؟
        [two] إنشاء { $count } إيداع؟
        [one] إنشاء إيداع واحد ({ $count })؟
        [few] إنشاء { $count } إيداعات؟
        [many] إنشاء { $count } إيداع؟
       *[other] إنشاء { $count } إيداع؟
    }

ai-the-request-returned-no-error-details = لم يرد الطلب أي تفاصيل خطأ. حاول مرة أخرى أو اختبر الاتصال في { core-ai-settings }.
ai-could-not-generate-a-commit-message = تعذر إنشاء رسالة إيداع. { $error }
ai-checking-which-files-to-share = التحقق من الملفات المراد مشاركتها…
ai-send-and-continue = إرسال ومتابعة
ai-send-these-untracked-files-to-ai = أرسل هذه الملفات غير المتتبعة إلى "الذكاء الاصطناعي"؟
ai-writing-a-commit-message = كتابة رسالة إيداع…
ai-naming-the-stash = تسمية الحفظ المؤقت…
ai-grouping-your-changes-into-commits = تجميع التغييرات في إيداعات…
ai-review-commit-ai-context = مراجعة سياق إيداع الذكاء الاصطناعي
ai-close = إغلاق
ai-preset-name = اسم الإعداد المسبق
ai-instructions = التعليمات
ai-ai-instruction-preset = إعداد تعليمات الذكاء الاصطناعي
ai-save-preset = حفظ الإعداد
ai-an-instruction-preset-already-has-that = وهناك مجموعة تعليمات مسبقة لها بالفعل ذلك الاسم لهذه الخاصية.
ai-delete-preset = حذف الإعداد
ai-explain-again = اشرح مرة أخرى
ai-explain = اشرح: { $summary }
ai-explaining-the-commit = شرح الإيداع…
ai-what-changes = ما الذي يتغير في { $branch }
ai-explaining = شرح { $branch }…
ai-no-branch-to-compare-with = لا يوجد فرع للمقارنة معه
ai-commit-or-stash-your-working-changes = قم بإيداع أو حفظ التغييرات قيد العمل أولاً، حتى يتم إعادة تركيب هذه الإيداعات فقط.

ai-recompose-commits-text =
    { $count ->
        [zero] يتم التراجع عن أحدث { $count } إيداعات على هذا الفرع (تبقى تغييراتها في مجلد العمل) وتجميعها مرة أخرى في إيداعات جديدة مع الذكاء الاصطناعي. يمكنك مراجعة النتيجة قبل إيداعها، وإلغاء ({ app-undo }) يعيد الإيداعات الأصلية.
        [two] يتم التراجع عن أحدث { $count } إيداع على هذا الفرع (تبقى تغييراتها في مجلد العمل) وتجميعها مرة أخرى في إيداعات جديدة مع الذكاء الاصطناعي. يمكنك مراجعة النتيجة قبل إيداعها، وإلغاء ({ app-undo }) يعيد الإيداعات الأصلية.
        [one] الإيداع الأحدث على هذا الفرع ملغى (تظل التغييرات في مجلد العمل) وتم تركيبها مرة أخرى في إيداعات جديدة مع الذكاء الاصطناعي. يمكنك مراجعة النتيجة قبل إيداعها، وإلغاء ({ app-undo }) يعيد الإيداع الأصلي.
        [few] تم إلغاء { $count } أحدث إيداعات على هذا الفرع (تبقى تغييراتها في مجلد العمل) وتجميعها مرة أخرى في إيداعات جديدة مع الذكاء الاصطناعي. يمكنك مراجعة النتيجة قبل الالتزام بها، وإلغاء ({ app-undo }) يعيد الإيداعات الأصلية.
        [many] تم إلغاء { $count } أحدث إيداعًا على هذا الفرع (تبقى تغييراتها في مجلد العمل) وتجميعها مرة أخرى في إيداعات جديدة مع الذكاء الاصطناعي. يمكنك مراجعة النتيجة قبل الالتزام بها، وإلغاء ({ app-undo }) يعيد الإيداعات الأصلية.
       *[other] يتم التراجع عن أحدث { $count } إيداع على هذا الفرع (تبقى تغييراتها في مجلد العمل) وتجميعها مرة أخرى في إيداعات جديدة مع الذكاء الاصطناعي. يمكنك مراجعة النتيجة قبل إيداعها، وإلغاء ({ app-undo }) يعيد الإيداعات الأصلية.
    }

ai-recompose = إعادة التكوين

ai-recompose-commits-title =
    { $count ->
        [zero] إعادة تركيب { $count } إيداعات مع الذكاء الاصطناعي؟
        [two] إعادة تركيب { $count } إيداع مع الذكاء الاصطناعي؟
        [one] إعادة تركيب { $count } إيداع مع الذكاء الاصطناعي؟
        [few] إعادة تركيب { $count } إيداعات مع الذكاء الاصطناعي؟
        [many] إعادة تركيب { $count } إيداع مع الذكاء الاصطناعي؟
       *[other] إعادة تركيب { $count } إيداع مع الذكاء الاصطناعي؟
    }

ai-explain-working-changes = اشرح التغييرات قيد العمل
ai-explaining-the-working-changes = شرح التغييرات في العمل…
ai-merging-both-sides = دمج الجانبين…
ai-writing-the-pull-request = كتابة طلب السحب…
