diff-unstaged = Поза індексом
diff-staged = В індексі
diff-working-folder = Робоча тека
diff-copy-previous-path = Копіювати попередній шлях
diff-previous-path = Попередній шлях
diff-copy-current-path = Скопіювати поточний шлях
diff-current-path = Поточний шлях
diff-size-gib = { $size } GiB
diff-size-mib = { $size } MiB
diff-size-kib = { $size } KiB

diff-size-bytes =
    { $count ->
        [one] { $count } байт
        [few] { $count } байти
        [many] { $count } байтів
       *[other] { $count } байтів
    }

diff-cached-locally = Кешовано локально
diff-download-required = Потрібне завантаження
diff-git-lfs-status-unavailable = Статус Git LFS недоступний
diff-git-lfs-object = Об’ єкт Git LFS
diff-object = Об' єкт { $oid }
diff-object-2 = Об'єкт { $old } → { $oid }
diff-install-or-enable-git-lfs-to = Встановити або увімкнути Git LFS для відновлення збереженого об’ єкта.
diff-the-working-file-contains-a-pointer = Робочий файл містить вказівник. Звантажити об’ єкт перед його відновленням.
diff-gitcraft-could-not-verify-this-pointer = GitCraft не зміг перевірити цей вказівник проти стадінгових та зафіксованих файлів. Перевірте ці версії та будь-які розширення Git LFS.
diff-restore-the-working-file-to-replace = Відновити робочий файл, щоб замінити його вказівник вмістом кешу.
diff-download-this-revisions-object-to-the = Звантажити об' єкт цієї редагування до локального кешу.
diff-the-object-is-available-in-the = Об’ єкт доступний у кеші для цієї версії.
diff-download-object = Звантажити об' єкт
diff-restore-working-file = Відновити робочий файл
diff-reveal-working-file = Показати робочий файл
diff-file-exceeds-the-preview-limit = Файл перевищує обмеження попереднього перегляду { $limit }
diff-binary-file = Двійковий файл
diff-after = Після
diff-before = Перед
diff-load-preview-up-to-20-mib = Завантажити попередній перегляд (до 20 МБ)
diff-the-file-no-longer-matches-the = Файл більше не відповідає кодуванню, що показано у перегляді. Перевірте формат ще раз перед збереженням.
diff-encoding = Кодування
diff-keep-current-encoding = Зберегти поточне кодування
diff-utf-8-with-bom = UTF-8 з BOM
diff-line-endings = Роздільники рядків
diff-keep-normal-save-behavior = Зберегти звичайну поведінку збереження
diff-convert-all-to-lf = Перетворити всі на LF
diff-convert-all-to-crlf = Перетворити все на CRLF

diff-only-the-line-endings-changed =
    Змінилися лише кінці рядків. Кожен рядок відображається як незмінний.
    { $old ->
        [crlf] CRLF
        [lf] LF
       *[mixed] змішані CRLF та LF
    } → { $new ->
        [crlf] CRLF
        [lf] LF
       *[mixed] змішані CRLF та LF
    }

diff-preview = Перегляд
diff-review-file-format = Формат файла перегляду
diff-file-format-preview-unavailable = Перегляд формату файлу недоступний

diff-file-format-summary =
    { $file }

    Декодер сховища · { $decoder }
    Нові рядки редактора · { $editor_endings }

    На диску
    { $original_encoding } · { $original_lines } · { $original_bytes ->
        [one] { $original_bytes } байт
        [few] { $original_bytes } байти
        [many] { $original_bytes } байтів
       *[other] { $original_bytes } байтів
    }

    Після збереження
    { $output_encoding } · { $output_lines } · { $output_bytes ->
        [one] { $output_bytes } байт
        [few] { $output_bytes } байти
        [many] { $output_bytes } байтів
       *[other] { $output_bytes } байтів
    }

diff-preview-file-format = Формат файла перегляду
diff-save-reviewed-format = Зберегти формат перегляду
diff-the-editor-changed-review-the-file = Редактор змінено. Перевірте формат файла ще раз.
diff-saved = Збережено { $name }
diff-save-this-file-as-utf-8 = Зберегти цей файл як UTF-8?
diff-the-current-encoding-cannot-represent-every = Поточна кодування не може представити кожен символ. Оригінальний файл не змінюється. Перетворити цей файл на UTF-8 з маркером порядку байтів для збереження тексту?
diff-save-as-utf-8 = Зберегти як UTF-8
diff-some-bytes-could-not-be-decoded = Деякі байти не вдалося декодувати. Перед редагуванням виберіть правильну кодування сховища.
diff-back-to-commit-details-esc = Повернутися до деталей коміту (Esc)
diff-back-to-comparison-esc = Назад до порівняння (Esc)
diff-back-to-working-changes-esc = Повернутися до робочих змін (Esc)
diff-unstage-file = Прибрати файл з індексу
diff-stage-file = Додати файл до індексу
diff-binary = Двійковий
diff-previous-change = Попередня зміна
diff-next-change = Наступна зміна
diff-previous-change-shortcut = Попередня зміна ({ $shortcut })
diff-next-change-shortcut = Наступна зміна ({ $shortcut })
diff-diff-view = Перегляд різниці
diff-file-view = Перегляд файлу
diff-hunk-view = Перегляд хука
diff-inline-view = Інлайн-перегляд
diff-split-view = Розділити перегляд
diff-diff-display-settings = Параметри показу відмінностей
diff-display = Показувати
diff-word-wrap = Перенесення слів
diff-moved-to-line = Пересунуто до рядка { $line }
diff-moved-from-line = Пересунуто з рядка { $line }
diff-collapse-unchanged-lines = Згорнути не змінені рядки

diff-show-hidden-unchanged-lines =
    { $count ->
        [one] Показати { $count } незмінений рядок
        [few] Показати { $count } незмінені рядки
        [many] Показати { $count } незмінених рядків
       *[other] Показати { $count } рядків, які не змінено
    }

diff-diff-options = Опції різниці
diff-whitespace = Пробіли
diff-show-all-whitespace-changes = Показати всі зміни пропусків
diff-ignore-whitespace-at-line-ends = Ігнорувати пробіли в кінці рядка
diff-ignore-changes-in-indentation-and-spacing = Ігнорувати зміни відступів і інтервалів
diff-ignore-all-whitespace = Ігнорувати всі пробіли
diff-line-matching = Збіг рядків
diff-algorithm-git-default = Типовий Git
diff-algorithm-myers = Myers
diff-algorithm-minimal = Мінімальний
diff-algorithm-patience = Терпіння
diff-algorithm-histogram = Гістограма
diff-context-lines = Рядки контексту
diff-reset-diff-options = Опції скидання різниці
diff-preview-the-markdown = Переглянути Markdown
diff-show-the-markdown-code = Показати код Markdown
diff-find-in-file = Знайти у файлі
diff-lfs-locked-by-you = LFS заблоковано вами
diff-another-user = інший користувач
diff-lfs-locked-by = LFS заблоковано { $owner }
diff-could-not-verify-lfs-lock = Не вдалося перевірити блокування LFS
diff-checking-lfs-lock = Перевірка блокування LFS…
diff-lfs-read-only = LFS тільки для читання
diff-lock-file = Заблокувати файл
diff-edit-in-working-directory = Редагувати у робочому каталозі
diff-edit-this-file = Редагувати цей файл
diff-edit-the-working-folder-copy-of = Редагувати копію цього файла у робочій теці
diff-save-changes = Зберегти зміни
diff-save-ctrl-s = Зберегти (Ctrl+S)
diff-cancel = Скасувати
diff-review-format = Формат перегляду…
diff-blame = Blame
diff-history = Історія
diff-open-the-current-file-in-your = Відкрити поточний файл у налаштованому редакторі
diff-open-working-copy = Відкрити робочу копію
diff-this-file-does-not-exist-in = Цей файл не існує у робочому каталозі.
diff-loading = Завантаження…
diff-this-diff-exceeded-the-hunk-limit = Цей diff перевищив обмеження на кількість фрагментів. Показується повне порівняння з діями на рівні файла.
diff-find-in-modified = Знайти у зміненому
diff-find-in-original = Знайти в оригіналі
diff-comparing = Порівняння…
diff-loading-diff = Завантаження diff…
diff-no-text-changes-to-show = Не показувати зміни тексту

diff-show-unchanged-lines-above =
    { $count ->
        [one] Показати ще { $count } рядок без змін вище
        [few] Показати ще { $count } рядки без змін вище
        [many] Показати ще { $count } рядків без змін вище
       *[other] Показати ще { $count } рядків без змін вище
    }

diff-show-unchanged-lines-below =
    { $count ->
        [one] Показати ще { $count } незмінний рядок
        [few] Показати ще { $count } незмінні рядки
        [many] Показати ще { $count } рядків без змін
       *[other] Показати ще { $count } рядків без змін
    }

diff-stage-hunk = Стангувати фрагмент

diff-stage-lines =
    { $count ->
        [one] Стангувати { $count } рядок
        [few] Стангувати { $count } рядки
        [many] Стангувати { $count } рядків
       *[other] Стангувати { $count } рядків
    }

diff-discard-hunk = Відкинути хунк

diff-discard-lines =
    { $count ->
        [one] Відкинути { $count } рядок
        [few] Відкинути { $count } рядки
        [many] Відкинути { $count } рядків
       *[other] Відкинути { $count } рядків
    }

diff-stash-hunk = Відкласти фрагмент
diff-stash-selected-lines = Відкласти вибрані рядки
diff-unstage-hunk = Видалити з індексу фрагмент

diff-unstage-lines =
    { $count ->
        [one] Видалити { $count } рядок з індексу
        [few] Видалити { $count } рядки з індексу
        [many] Видалити { $count } рядків з індексу
       *[other] Видалити { $count } рядків з індексу
    }

diff-stash-lines =
    { $count ->
        [one] Відкласти { $count } рядок
        [few] Відкласти { $count } рядки
        [many] Відкласти { $count } рядків
       *[other] Відкласти { $count } рядків
    }

diff-select-all-changes-in-hunk = Вибрати всі зміни у частині
diff-clear-line-selection = Спорожнити вибране

diff-copy-lines =
    { $count ->
        [one] Скопіювати { $count } рядок
        [few] Скопіювати { $count } рядки
        [many] Скопіювати { $count } рядків
       *[other] Скопіювати { $count } рядків
    }

diff-copy-hunk = Скопіювати хунк
diff-revert-hunk-in-working-tree = Відкотити фрагмент у робочому дереві

diff-revert-lines-in-working-tree =
    { $count ->
        [one] Повернути { $count } рядок у робочому дереві
        [few] Повернути { $count } рядки у робочому дереві
        [many] Повернути { $count } рядків у робочому дереві
       *[other] Повернути { $count } рядків у робочому дереві
    }

diff-apply-the-inverse-of-this-hunk = Застосувати обернену цю частину до вашого робочого каталогу

diff-discard-lines-confirm =
    { $count ->
        [one] Відкинути { $count } рядок?
        [few] Відкинути { $count } рядки?
        [many] Відкинути { $count } рядків?
       *[other] Відкинути { $count } рядків?
    }

diff-discard-this-hunk = Відкинути цей хунк?
diff-discard = Відкинути
diff-these-changes-are-removed-from-the = Ці зміни буде вилучено з робочої теки. Ви можете повернути їх за допомогою пункту Скасувати.

diff-fold-line =
    { $action ->
        [unfold] Розгорнути рядок { $line }
       *[fold] Згорнути рядок { $line }
    }

diff-go-to-sticky-line = Перейти до рядка { $line }
diff-fold-all = Згорнути все
diff-unfold-all = Розгорнути все
diff-side-by-side = Поруч
# Порівняння зображень, у якому нове зображення зсувається поверх попереднього за роздільник.
diff-swipe = Свайп
# Порівняння зображень, у якому нове зображення плавно проступає поверх попереднього.
diff-onion-skin = Калька
# Порівняння зображень, що підсвічує пікселі, в яких дві версії різняться.
diff-difference = Різниця
# Панель «Зображення» для зміни картинки, поруч із панелями файла та різниці.
diff-image-view = Зображення
# Як програма читання з екрана називає роздільник свайпа та як його пересувати й переміщувати зображення.
diff-swipe-position = Положення свайпа
diff-swipe-how-to = Перетягніть, щоб пересунути роздільник, утримуйте Shift і перетягніть, щоб пересунути зображення, або перейдіть до нього та використовуйте клавіші зі стрілками.
# Чому режими «Свайп», «Калька» та «Різниця» вимкнені, коли бракує однієї з версій картинки.
diff-needs-both-versions = Потрібні обидві версії
diff-fit = Вмістити
diff-actual-size = Справжній розмір
diff-show-one-image-pixel-per-screen = Показувати один піксель зображення на піксель екрана
diff-linked-zoom = Збільшення посилання
diff-after-opacity = Після непрозорості
diff-drag-to-pan-both-images = Перетягніть, щоб пересунути обидва зображення
diff-drag-to-pan = Перетягніть, щоб пересунути
# Наскільки велика різниця за колірним каналом ще вважається незмінною в режимі «Різниця».
diff-image-sensitivity = Чутливість
diff-image-sensitivity-tip = Наскільки має відрізнятися піксель, щоб вважатися зміненим. Що нижче, то суворіше.
# Показується, поки дві версії картинки порівнюються поза потоком інтерфейсу.
diff-comparing-images = Порівняння зображень…

# Наскільки змінилася картинка: $count пікселів, $percent відсотків.
diff-image-pixels-changed =
    { $count ->
        [one] Змінено { $count } піксель ({ $percent } %)
        [few] Змінено { $count } пікселі ({ $percent } %)
        [many] Змінено { $count } пікселів ({ $percent } %)
       *[other] Змінено { $count } пікселів ({ $percent } %)
    }

diff-images-identical = Зображення ідентичні.
diff-image-different-sizes = Зображення мають різні розміри; області за межами спільної частини вважаються зміненими.
diff-image-compared-reduced = Порівняно в зменшеному розмірі.
diff-could-not-compare-images = Не вдалося порівняти ці зображення: { $error }
# Показується, коли пікселів у картинці забагато, щоб порівнювати їх по одному.
diff-image-too-large = Зображення розміром { $width } × { $height } пікселів завелике для відображення
diff-no-image = Без зображення
diff-loading-image = Завантаження зображення…
diff-could-not-preview-this-image = Не вдалося переглянути це зображення
diff-json-syntax-error = Синтаксична помилка JSON. { $error }
diff-synchronize-scrolling = Синхронізувати прокрутку
diff-resize-comparison-panes = Змінити розмір панелі порівняння
diff-original = Оригінал
diff-modified = Змінено
diff-cursor-undo = Скасувати курсор
diff-cursor-redo = Повторити курсор
diff-copy-with-syntax-highlighting = Копіювати з підсвічуванням синтаксису
diff-previous = Попередній
diff-previous-match-shift-enter = Попередній збіг (Shift+Enter)
diff-next = Наступний
diff-next-match-enter = Наступний збіг (Enter)
diff-match-case = Збіг регістру
diff-word = Слово
diff-match-whole-word = Збігається з цілим словом
diff-use-regular-expression = Використовувати формальний вираз
diff-invalid-regular-expression = Некоректний формальний вираз
diff-no-matches = Не знайдено збігів
diff-close-find = Закрити пошук
diff-go-to-line-hint = Рядок (1– { $lines }) або рядок: стовпчик
diff-enter-a-line-from-1-to = Введіть рядок від 1 до { $lines }
diff-close-go-to-line = Закрити Перейти до рядка
diff-open-a-text-file-to-go-to = Відкрити текстовий файл, щоб перейти до рядка
diff-replace = Замінити
diff-show-replacement-controls = Показати керування заміни
diff-replace-with = Замінити на
diff-replace-match = Замінити збіг
diff-replace-all = Замінити всі
diff-the-result-would-be-larger-than = Результат буде більшим за 8 Мб, тому нічого не було замінено.
diff-copy = Копіювати
diff-select-all = Вибрати все
diff-diff-overview = Огляд відмінностей
diff-minimap = Мінікарта
diff-minimap-status = Ліворуч зелені позначки додавання, сині позначки редагування та червоні позначки видалення. Дві смуги праворуч показують спочатку стадінгові зміни, а потім незафіксовані зміни.
diff-gutter-staged = Стадінгова зміна. Клацніть правою кнопкою миші, щоб відкласти її з індексу.
diff-gutter-unstaged = Неіндексоване зміна. Клацніть правою кнопкою миші для дій по хуках.
diff-gutter-hunk = Фрагмент { $number }
diff-more-unicode-characters-in-this-file = Більше символів Unicode в цьому файлі. Показано перші 1000 збігів.
diff-invisible-unicode-character-u = Невидимий символ Юнікод U+{ $code }
diff-unicode-character-u-resembles = Символ Юнікод U+{ $code } схожий на { $other }
diff-unicode-character-u-resembles-u = Символ Unicode U+{ $code } схожий на U+{ $other }
diff-outline = Зміст
diff-filter-symbols = Оголошування і заголовки фільтрів
diff-outline-empty = Не знайдено відповідних декларацій або заголовків.
diff-outline-limit = Показ результатів з перших { $count } записів.
diff-outline-entry = { $line }  { $label }
diff-search-every-line = Усі рядки
diff-search-deletions = Видалені рядки
diff-search-additions = Додані рядки
diff-search-context = Рядки без змін
diff-inline-blame = Вбудоване blame
diff-inline-blame-paused = Інлайн-blame призупинено, оскільки цей файл має незафіксовані редагування.
diff-inline-blame-stale = Blame більше не відповідає цьому файлу. Оновіть diff, щоб спробувати знову.
diff-json-compare = Порівняти значення JSON
diff-json-invalid = Обидві версії повинні містити коректний JSON. Скористайтеся текстовим diff, щоб переглянути ці зміни.
diff-json-same = Оброблені значення JSON збігаються. Перевірте текст diff на наявність дублікатів ключів і відмінностей у точності чисел.
diff-json-shortened = ... Відкрийте текстовий diff для перегляду решти змін.

diff-json-result =
    У кожному шляху буде показано попереднє значення (-) і нове значення (+). У масивах використовується позиція. У випадках дублювання ключів буде використано останнє цінність.

    { $changes }

diff-external-update = Файл змінено поза GitCraft або його не вдалося перевірити. Перед збереженням перевірте версію файла на диску.
diff-copy-unsaved = Скопіювати незбережений текст
diff-reload-working = Перезавантажити з диска
diff-format-buffer = Форматування за допомогою зовнішнього інструменту
diff-formatter-error = Спроба форматування зазнала невдачі
diff-formatter-unchanged = Форматер повернув той самий текст.
diff-formatter-title = Перегляд форматованого тексту
diff-formatter-review = Перегляньте форматований текст. Застосування змінить чорновий текст. Збережіть окремо, щоб записати файл.
diff-formatter-apply = Застосувати до чернетки
diff-formatter-final-newline = присутній кінцевий новий рядок
diff-formatter-no-final-newline = немає кінцевого нового рядка
diff-formatter-endings = LF × { $lf }, CRLF × { $crlf }, { $final_break }
diff-formatter-endings-before = Кінець поточного рядка: { $details }
diff-formatter-endings-after = Форматовані кінці рядків: { $details }
diff-ignore-blank-lines = Ігнорувати зміни до порожніх рядків
diff-character-marks = Підсвічувати змінені символи у словах
diff-recovery-found = Програма GitCraft знайшла незбережений чернетку цього файла. Відновлення його залишить файл на диску незмінним.
diff-recovery-restore = Відновити чернетку
diff-recovery-remove = Вилучити збережений чернетку
diff-recovery-unavailable = Резервна копія чернетки недоступна. Інше вікно може редагувати цей файл, або резервну копію не вдалося записати.
diff-recovery-conflict = Файл на диску було змінено. Скопіюйте текст, наведений нижче, перед тим, як закрити цей чернетку. GitCraft збереже версію файла на диску.
diff-recovery-loading = Перевірка на незбережений чернетку…
diff-recovery-cleanup = GitCraft не вдалося вилучити резервну копію. Відкрийте файл знову, щоб переглянути збережений чернетку, або спробуйте вилучити його знову.
diff-recovery-retry = Повторити чернетку резервування
diff-structure-title = Структура змінилася в { $file }
diff-structure-limit = Порівнює файли розміром до 1 МБ на версію.
diff-compare-toml = Порівняти значення TOML
diff-compare-json-lines = Порівняти рядки JSON
diff-compare-blocks = Порівняти декларації
diff-json-lines-invalid = Кожен рядок у обох файлах має містити одне значення JSON.

diff-json-lines-result =
    Перший номер шляху — це індекс запису, починаючи з нуля. Для попередніх значень використовується значення -, а для нових значень — значення +. Для дублікатів ключів використовувалася остання позиція.

    { $changes }

diff-toml-limit = Існує забагато записів TOML або їх шляхи занадто довгі. Замість цього скористайтеся текстовим diff.
diff-toml-invalid = Обидві версії повинні містити коректний TOML.
diff-toml-same = Оброблені значення TOML збігаються. Коментарі і порядок ключів ігноруються.

diff-toml-result =
    У кожному шляху буде показано попереднє значення (-) і нове значення (+). Індекси масиву починаються з нуля.

    { $changes }

diff-structure-source-limit = Порівняння до 20000 рядків на версію з не більше 2000 байтів на рядок.
diff-structure-no-blocks = Не було розпізнано блоків з назвами. Перевірте текст diff.
diff-structure-order = Порядок оголошення змінено.
diff-structure-other = Текст або розкладка за межами розпізнаних блоків змінилися.
diff-structure-same-blocks = Розпізнані оголошення збігаються. Перевірте текст diff для отримання додаткових відомостей.

diff-structure-blocks =
    Попередній (-) і новий (+) діапазони рядків для змінених оголошення. Це резюме розпізнає блоки з назвою, які містять вступну дужку у рядку оголошення, і порівнює їх текст, зокрема форматування.

    { $changes }

diff-hunk-only-line-endings =
    Змінилися лише закінчення рядків.
    { $old ->
        [crlf] CRLF
        [lf] LF
       *[mixed] змішані CRLF та LF
    } → { $new ->
        [crlf] CRLF
        [lf] LF
       *[mixed] змішані CRLF та LF
    }
