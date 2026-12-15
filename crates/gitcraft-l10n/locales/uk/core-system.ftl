core-system-could-not-identify-the-discarded-changes = Не вдалося визначити відкинуті зміни.
core-system-choose-a-gitcraft-discard-backup = Виберіть резервну копію файла GitCraft discard.
core-system-this-discard-backup-is-no-longer = Цей резервний варіант більше недоступний.
core-system-could-not-read-the-files-in = Не вдалося прочитати файли з цього резервного копіювання.
core-system-there-are-no-files-in-this = У цій резервній копії відновлення немає файлів.
core-system-the-files-have-changed-since-the = Після відновлення файли було змінено. Збережіть ці зміни перед відновленням резервної копії.
core-system-an-untracked-file-would-be-overwritten = Непереслідуваний файл буде перезаписано. Пересунути його перед відновленням резервної копії.

core-system-could-not-reset-the-working-files =
    { $message }
    Не вдалося скинути робочі файли після невдалого відновлення.: { $detail }
    Резервна копія все ще доступна.

core-system-could-not-start = Не вдалося запустити { $program }: { $error }
core-system-choose-an-editor-executable = Виберіть редактор.
core-system-the-executable-was-not-found-browse = Виконуваний файл не знайдено. Перейдіть до його повного шляху або використовуйте команду в PATH.
core-system-this-editor-has-no-launcher-on = Цей редактор не має лаунчера на цій платформі.
core-system-via-launch-services-use-open-sample = { $app } через службу запуску. Скористайтеся Open sample для перевірки.
core-system-the-launcher-was-not-found-on = Лаунчер { $cmd } не знайдено в PATH. Виберіть кастомний виконуваний файл, якщо редактор встановлено.
core-system-could-not-create-a-temporary-folder = Не вдалося створити тимчасову теку: { $error }
core-system-could-not-write-the-sample-file = Не вдалося записати файл прикладу: { $error }
core-system-the-temporary-folder-path-is-not = Шлях тимчасової папки не є дійсним UTF-8.
core-system-choose-the-editor-executable-in-preferences = Виберіть редактор, який слід виконати, за допомогою пункту меню Параметри > Зовнішні інструменти.
core-system-choose-a-supported-editor-in-preferences = Виберіть редактор, який підтримується, за допомогою пункту меню Параметри > Зовнішні інструменти.
core-system-editor-launcher-wasnt-found = Запуск редактора { $cmd } не знайдено.
core-system-editor-launcher-wasnt-found-choose-its = Не знайдено запуску редактора { $cmd }. Виберіть його файл виконання у Параметри > Зовнішні інструменти.
core-system-could-not-open = Не вдалося відкрити { $app }: { $stderr }
core-system-choose-the-terminal-executable-in-preferences = Виберіть програму для виконання у терміналі за допомогою пункту меню Параметри > Зовнішні інструменти.
core-system-choose-a-supported-terminal-in-preferences = Виберіть термінал, який підтримується, за допомогою пункту меню Параметри > Зовнішні інструменти.
core-system-no-terminal-launcher-found-choose-one = Не знайдено запуску термінала. Виберіть його за допомогою пункту меню Параметри > Зовнішні інструменти.
core-system-git-bash-wasnt-found-next-to = Не знайдено Git Bash поруч із налаштованим виконуваним файлом Git.
core-system-custom-flags-contain-an-unclosed-quote = Нетипові прапорці містять незакриті лапки.
core-system-this-file-has-no-changes-to = У цьому файлі немає змін для експорту.
core-system-there-are-no-uncommitted-changes-to = Немає незафіксованих змін для створення патча (нові файли спочатку потрібно поставити в індекс).
core-system-merge-commits-cannot-be-exported-as = Коміти злиття не можна експортувати як патчі для пошти. Оберіть окремі коміти замість цього.
core-system-the-patch-series-exceeds-the-64 = Серія латок перевищує обмеження експорту 64 МБ. Виберіть менше зобов’ язань.
core-system-the-patch-contains-a-path-that = Патч містить шлях, який не є дійсним UTF-8.
core-system-git-could-not-list-all-paths = Git не вдалося перерахувати всі шляхи в латку.
core-system-git-could-not-identify-both-paths = Git не вдалося визначити обидва шляхи у файлі з перейменованою назвою.
core-system-no-paths-found-in-the-patch = У латку не знайдено шляхів.
core-system-could-not-open-the-git-commit = Не вдалося відкрити шаблон передачі Git: { $error }
core-system-git-commit-templates-must-be-text = Шаблони комітів Git мають бути текстом обсягом менше 64 КБ.
core-system-the-git-commit-template-is-not = Шаблон Git коміту не є UTF-8.
core-system-select-a-regular-file = Виберіть звичайний файл
core-system-could-not-read-the-patch-for = Не вдалося прочитати латку для перегляду: { $error }
core-system-the-temporary-patch-path-contains-unsupported = Тимчасовий шлях до латки містить символи, які не підтримуються.
core-system-could-not-read-the-patch-preview = Не вдалося прочитати попередній перегляд латки: { $error }
core-system-the-file-summary-is-unavailable-for = Зведення файлів недоступно для цієї пошти. Git розшифрує повідомлення при їх імпорті.
core-system-the-patch-file-changed-after-you = Файл патча змінився після його перегляду. Відкрийте попередній перегляд ще раз перед застосуванням.
core-system-could-not-read-the-patch-file = Не вдалося прочитати файл латки: { $error }
core-system-the-patch-filename-contains-unsupported-characte = Назва файла латки містить символи, які не підтримуються.
core-system-finish-or-abort-the-current-git = Завершити або скасувати поточну дію Git перед імпортуванням латки поштової скриньки.
core-system-the-saved-path-is-a-file = Шлях до збереженого файла. Виберіть теку сховища.
core-system-the-repository-folder-could-not-be = Не вдалося знайти теку сховища.
core-system-could-not-open-the-repository-folder = Не вдалося відкрити теку сховища. { $error }
core-system-enter-each-range-as-base-tip = Вводити кожен діапазон як base..tip, використовуючи два ID комітів, гілки або теги.
core-system-git-could-not-resolve-to-a = Git не зміг розв'язати { $reference } до коміту.
core-system-conflict-prevention-is-off-while-is = Запобігання конфліктам вимкнено, поки { $head } розгорнуто.
core-system-no-branch-matches-this-repositorys-base = Жодна гілка не відповідає базовим гілкам цього сховища.
core-system-no-target-branch-to-compare-with = Немає цільової гілки для порівняння.
core-system-git-could-not-resolve-both-commits = Git не зміг розв'язати обидва коміти для попереднього перегляду.
core-system-git-reported-a-merge-conflict-without = Git повідомив про конфлікт об’ єднання без назви файла.
core-system-the-displayed-diff-has-changed-refresh = Показаний файл diff змінено. Перезавантажте його і знову оберіть зміну.
core-system-partial-staging-requires-utf-8-text = Часткове стадінгу вимагає тексту UTF-8. Станьте в індекс весь файл, щоб зберегти його оригінальну кодування.
core-system-that-change-is-no-longer-there = Ці зміни вже не існують. Файл змінено; спробуйте ще раз.
core-system-invalid-hunk-header = Некоректний заголовок
core-system-invalid-old-hunk-range = Некоректний старий діапазон частин
core-system-invalid-new-hunk-range = Некоректний новий діапазон частин
core-system-hunk-at-line-did-not-apply = Хунк на рядку { $start } не застосувався.
core-system-hunk-range-overflow = Переповнення діапазону
core-system-the-temporary-index-path-is-not = Тимчасовий шлях індексу не є дійсним UTF-8.
core-system-the-original-path-already-exists-move = Оригінальний шлях вже існує. Перемістіть його перед відкладанням перейменування.
core-system-could-not-open-a-temporary-rename = Не вдалося відкрити тимчасову латку перейменування.
core-system-there-are-no-unstaged-changes-to = Немає незафіксованих змін для відкидання.
core-system-the-rename-or-its-working-file = Перейменування або зміна назви робочого файла. Перезавантажте і спробуйте знову.
core-system-git-kept-the-snapshot-in-stashes = Git зберег знімок у Stashes до невдачі очищення. { $message }
core-system-there-are-no-untracked-files-to = Немає невідстежуваних файлів для збереження у stash.
core-system-could-not-read-all-untracked-paths = Не вдалося безпечно прочитати всі невідстежені шляхи.
core-system-an-untracked-file-overlaps-a-staged = Невідстежуваний файл перекриває стадіноване видалення. Спочатку зафіксуйте або віднесіть це видалення.
core-system-the-displayed-diff-changed-refresh-it = Показаний список відмінностей змінено. Перезавантажте його і знову оберіть зміну.
core-system-the-selected-hunk-is-unavailable = Вибраний хунк недоступний.
core-system-the-selected-change-overlaps-staged-changes = Обранена зміна перекриває стадіновані зміни. Спочатку відкладіть файл або віднесіть перекриваючі зміни.
core-system-no-changed-lines-were-selected = Не було вибрано змінених рядків.
core-system-the-selection-was-saved-to-the = Вибір було збережено у stash. Git не зміг видалити його з робочої папки.: { $error }
core-system-the-file-is-too-large-for = Файл занадто великий для перегляду формату.
core-system-utf-8-with-bom = UTF-8 з BOM
core-system-no-line-endings = Без кінців рядків
core-system-git-could-not-verify-the-file = Git не вдалося перевірити атрибут кодування working-tree файла.
core-system-git-specifies-a-working-tree-encoding = Git вказує кодування робочого дерева для цього файла. Перегляньте .gitattributes перед перетворенням його на UTF-8.
core-system-the-file-changed-outside-this-editor = Файл змінено поза цим редактором. Ваш чернетка збережена; відкрийте файл та порівняйте перед збереженням.
core-system-file-has-no-parent-directory = Файл не має батьківської директорії
core-system-file-has-no-name = Файл не має назви
core-system-the-file-resolves-outside-this-repository = Файл розв’ язується поза цим сховищем і його не можна зберегти тут.
core-system-the-file-resolves-into-the-repositorys = Файл розв’ язується у метадані Git сховища і його не можна зберегти тут.
core-system-the-resolved-path-is-not-valid = Розділений шлях не є дійсним UTF-8, і його атрибути не можуть бути перевірені.
core-system-could-not-verify-the-git-lfs = Не вдалося перевірити блокування Git LFS для { $file }: { $error }
core-system-lock-with-git-lfs-before-editing = Заблокувати { $file } з Git LFS перед редагуванням.
core-system-the-output-format-or-destination-changed = Формат виводу або призначення змінився після перегляду. Перевірте формат файлу ще раз перед збереженням.
core-system-existing-bytes-cannot-be-decoded = Існуючі байти не можуть бути розшифровані за цією кодуванням. Виберіть правильне кодування репозиторію або явно перетворіть переглянутий текст на UTF-8; оригінальний файл збережено.
core-system-reload-the-file-history-to-continue = Перезавантажити історію файлів, щоб продовжити.
core-system-this-history-position-is-invalid = Ця позиція історії недійсна.
core-system-choose-a-commit-to-blame = Оберіть коміт для blame.
core-system-could-not-read-this-file-for = Не вдалося прочитати цей файл для blame.
core-system-this-file-exceeds-the-2-mb = Цей файл перевищує ліміт blame 2 МБ. Відкрийте його в зовнішньому редакторі.
core-system-this-file-exceeds-the-100-000 = Цей файл перевищує ліміт blame 100000 рядків.
core-system-is-not-a-file-in-this = « { $file } » не є файлом у цьому сховищі
core-system-could-not-read-this-file-it = Не вдалося прочитати цей файл. Ймовірно, його було пересунуто або вилучено.
core-system-this-file-is-too-large-to = Цей файл занадто великий для копіювання.
core-system-this-is-a-binary-file-so = Це двійковий файл, отже його не можна скопіювати як текст.
core-system-git-version-check-timed-out = Час очікування перевірки версії Git вичерпано.
core-system-git-could-not-start-requirement = Для роботи з GitCraft потрібна версія Git 2. 38 або новіша. Не вдалося запустити Git. Перевірте параметри > Експериментальний > Виконуваний файл Git.
core-system-git-is-too-old = GitCraft потребує Git 2. 38 або новішого. Налаштований виконуваний файл повідомляє про Git { $version }.
core-system-git-reported-no-version = GitCraft потребує Git 2. 38 або новішого. Налаштований програмний файл не повідомив версію Git.
core-system-history-filters-must-be-at-most = Фільтри історії мають бути не більше 4096 байтів і не можуть містити символів NUL.
core-system-enter-dates-in-yyyy-mm-dd = Вводьте дати у форматі YYYY-MM-DD.
core-system-the-end-date-must-be-on = Кінцева дата має бути на або після початкової дати.
core-system-choose-a-supported-content-search-mode = Виберіть режим пошуку вмісту, який підтримується.
core-system-enter-a-repository-relative-path-using = Введіть шлях відносно сховища, використовуючи косі смужки.
core-system-a-git-read-stopped-unexpectedly = читання Git неочікувано припинилося
core-system-git-status-read-stopped-unexpectedly = Неочікуване зупинення читання стану Git
core-system-file-mode-changed = Режим файла змінено з { $old } на { $new }
core-system-partial-changes-and-text-patch-export = Часткові зміни та експорт текстового патча вимагають вмісту патча у форматі UTF-8. Стангуйте весь файл, щоб зберегти його оригінальні байти, або спочатку явно перетворіть його на UTF-8.
core-system-large-diff-use-the-virtualized-comparison = Великий diff: використовуйте віртуалізоване порівняння або дії на весь файл.
core-system-binary-file = Двійковий файл
core-system-history-changed-reload-the-repository-to = Історія змінилася; перезавантажте сховище, щоб продовжити.
core-system-could-not-create-a-cancellable-git = Не вдалося створити скасоване завдання Git: { $error }
core-system-could-not-start-git = Не вдалося запустити git: { $error }
core-system-could-not-read-the-selected-git = Не вдалося прочитати вибраний вказівник Git LFS. Будь ласка, оновіть файл і спробуйте знову.
core-system-the-lfs-pointer-changed-refresh-the = Вказівник LFS змінився. Оновіть файл і перевірте новий ІД об’ єкта.
core-system-git-lfs-kept-the-pointer-because = Git LFS зберіг вказівник, оскільки не вдалося кешувати об’ єкт. Перевірте параметри кінцевої точки LFS і звантаження.
core-system-the-working-copy-no-longer-has = У робочій копії більше немає цього вказівника. Існуючий вміст файла було збережено.
core-system-this-pointer-uses-a-git-lfs = Цей вказівник використовує розширення Git LFS. Відновіть його за допомогою налаштувань Git LFS сховища.
core-system-the-pointer-differs-from-the-current = Вказівник відрізняється від поточного коміту або версії в індексі. Перегляньте файл перед відновленням.
core-system-the-working-pointer-is-unavailable = Вказівник робочої області недоступний.
core-system-the-working-pointer-changed-review-the = Робочий вказівник змінився. Перегляньте файл перед тим, як відновити його.
core-system-git-lfs-did-not-report-a = Git LFS не повідомив про локальний кеш.
core-system-download-the-git-lfs-object-before = Звантажити об’ єкт Git LFS перед заміною його вказівника робочої копії.
core-system-the-cached-lfs-object-is-larger = Кешований об’ єкт LFS більший за розмір, який було переглянуто.
core-system-the-cached-lfs-object-failed-verification = Перевірка кешованого об’ єкта LFS зазнала невдачі. Робочий вказівник було збережено.
core-system-the-working-pointer-changed-while-reading = Під час читання об’ єкта кешу змінився робочий вказівник.
core-system-repository-scan-canceled = Сканування сховища скасовано.
core-system-could-not-scan-this-folder = Не вдалося сканувати цю теку: { $error }
core-system-branch-is-required = Потрібна гілка { $branch }

core-system-gitflow-name-is-required =
    { $kind ->
        [feature] Потрібна назва об’ єкта
        [release] Потрібна назва версії
       *[hotfix] Потрібна назва латки
    }

core-system-unknown-gitflow-branch-type = невідомий тип гілки Gitflow

core-system-gitflow-branch-required-to-start =
    { $kind ->
        [feature] Для запуску можливості потрібна гілка { $branch }
        [release] Для початку випуску потрібна гілка { $branch }
       *[hotfix] Для запуску латки потрібна гілка { $branch }
    }

core-system-unknown-gitflow-branch-type-2 = Невідомий тип гілки Gitflow.
core-system-the-tag-is-invalid = Мітка { $tag } є некоректною.
core-system-tag-exists-and-does-not-point = Тег { $tag } існує і не вказує на коміт.

core-system-gitflow-branch-required-to-finish-this =
    { $kind ->
        [feature] Для завершення цієї можливості потрібна гілка { $branch }.
        [release] Гілка { $branch } потрібна для завершення цього випуску.
       *[hotfix] Для завершення цієї латки потрібна гілка { $branch }.
    }

core-system-the-target-branch-is-checked-out = Цільову гілку { $branch } уже взято для роботи в { $path }.
core-system-tag-already-exists-and-does-not = Мітка { $tag } вже існує і не відповідає цій незавершеній операції.

core-system-gitflow-nothing-to-finish =
    { $kind ->
        [feature] Немає функції для завершення
        [release] Немає релізу для завершення
       *[hotfix] Немає хотфіксу для завершення
    }

core-system-branch-is-required-to-finish-feature = Для завершення функції потрібна гілка { $branch }

core-system-gitflow-branch-required-to-finish =
    { $kind ->
        [feature] Для завершення функціональності потрібна гілка { $branch }
        [release] Для завершення випуску потрібна гілка { $branch }
       *[hotfix] Для завершення латки потрібна гілка { $branch }
    }

core-system-a-default-branch-could-not-be = Не вдалося визначити основну гілку. Для порівняння потрібна основна гілка.
core-system-git-returned-an-incomplete-branch-record = Git повернув незавершений запис гілки.
core-system-could-not-inspect-gitmodules = Не вдалося перевірити .gitmodules: { $error }
core-system-gitmodules-must-be-a-regular-file = .gitmodules має бути звичайним файлом.
core-system-could-not-read-gitmodules = Не вдалося прочитати .gitmodules: { $error }
core-system-gitmodules-exceeds-the-1-mib-review = .gitmodules перевищує ліміт перевірки 1 MiB.
core-system-the-path-is-no-longer-listed = Шлях більше не вказано у .gitmodules.
core-system-more-than-one-submodule-uses-this = Цей шлях використовується більш ніж одним підмодулем у .gitmodules.
core-system-enter-a-remote-url-or-path = Введіть віддалену адресу URL або шлях без контрольних символів.
core-system-could-not-resolve-repository-folder = Не вдалося розв' язати теку сховища: { $error }
core-system-resolve-the-linked-submodule-folder-before = Розв’ язати теку підмодуля, до якого було зроблено посилання, перед оновленням його адреси URL.
core-system-gitmodules-changed-since-this-review-open = Зміни до .gitmodules з часу цього перегляду. Відкрийте подробиці підмодуля знову.
core-system-this-revision-uses-git-lfs = Ця версія використовує Git LFS. Встановіть Git LFS, виконайте git lfs install, а потім спробуйте checkout знову.
core-system-git-lfs-version-check-timed-out = Час очікування перевірки версії Git LFS вичерпано.
core-system-could-not-check-the-target-tree = Не вдалося перевірити дерево призначення на атрибути Git LFS.
core-system-could-not-read-the-target-trees = Не вдалося прочитати атрибути Git LFS дерева призначення.
core-system-git-lfs-configuration-check-timed-out = Перевірка конфігурації Git LFS вичерпала час.
core-system-git-lfs-did-not-report-its = Git LFS не повідомив про розташування кешу.
core-system-cache-cleanup-is-unavailable-for-a = Очищення кешу недоступне для користувацької або спільної директорії зберігання Git LFS.
core-system-git-lfs-returned-an-unrecognized-cache = Git LFS повернув нерозпізнаний кандидат кешу. Оновіть Git LFS і спробуйте знову.
core-system-a-git-lfs-cache-object-points = Об’ єкт кешу Git LFS вказує на місце, яке знаходиться за межами очікуваного.
core-system-git-lfs-returned-incomplete-cache-details = Git LFS повернув неповний кеш. Оновіть Git LFS і спробуйте знову.
core-system-git-returned-incomplete-lockable-attributes = Git повернув неповну кількість атрибутів блокування.
core-system-the-git-lfs-lock-server-did = Сервер блокування Git LFS не відповів.
core-system-the-git-lfs-server-did-not = Сервер Git LFS не повернув перевіреного власника блокування.
core-system-missing-git-lfs-lock-id = Відсутній ідентифікатор блокування Git LFS.
core-system-missing-git-lfs-lock-path = Відсутній шлях блокування Git LFS.
core-system-an-ignore-rule-must-be-a = Правило ігнорування має бути у вигляді одного рядка тексту.
core-system-could-not-read-gitignore-its-contents = Не вдалося прочитати .gitignore; його вміст було збережено: { $error }
core-system-this-gitignore-contains-binary-or-unsupported = Цей .gitignore містить двійкові або не підтримувані кодовані дані. Його вміст було збережено.
core-system-choose-an-empty-folder-for-a = Виберіть порожню теку для нового сховища. Існуючі файли не було змінено.
core-system-repository-created-but-git-lfs-setup = Репозиторій створено, але налаштування Git LFS не завершилися: { $message }. Перевірте встановлення Git LFS та наявний pre-push хук, а потім спробуйте Initialize LFS в налаштуваннях репозиторію.
core-system-text-cannot-be-saved-as = Цей текст не можна зберегти як { $encoding }. Збережіть як UTF-8 для збереження всіх символів.
core-system-set-your-name-and-email-profiles = Спочатку встановіть ваше ім’ я і адресу електронної пошти (Профілі або Облікові записи).
core-system-a-gpg-passphrase-cannot-contain-line = Пароль GPG не може містити переривань рядків.
core-system-the-key-was-created-but-could = Ключ було створено, але його не вдалося знайти.
core-system-no-public-key-found-for = Не знайдено відкритого ключа для { $key }
core-system-the-backup-files-or-git-operation = Резервні файли або операції Git змінилися. Перегляньте кандидатів ще раз перед тим, як їх вилучити.
core-system-gitcraft-is-closing = GitCraft закривається.
core-system-request-cancelled = Запит скасовано
core-system-the-request-timed-out = Запит вичерпав час.
core-system-read-cancelled-or-timed-out = Читання скасовано або вичерпав час
core-system-git-command-timed-out-review-the = Перевищено час очікування команди Git. Перевірте стан сховища перед повторенням спроби.
core-system-git-read-cancelled-or-timed-out = Git read скасовано або вичерпав час.
core-system-git-output-exceeded-the-read-budget = Вивід Git перевищив бюджет читання
core-system-these-commits-include-a-merge-interactive = Ці коміти включають злиття. Інтерактивний ребейз над комітами злиття не підтримується.
core-system-could-not-locate-the-repositorys-git = Не вдалося знайти каталог Git сховища.
core-system-finish-or-abort-the-current-replay = Завершити або скасувати поточний повтор перед початком іншого плану.
core-system-each-replay-step-must-identify-a = Кожен крок відтворення повинен ідентифікувати коміт його повним хешем.
core-system-a-replay-command-must-be-one = Команда відтворення має бути одним непуким рядком до 8192 байт.
core-system-the-replay-plan-contains-a-merge = План відтворення містить коміт злиття. Виконайте cherry-pick окремо, щоб вибрати батька.
core-system-could-not-prepare-a-merge-conflict = Не вдалося підготувати конфлікт об’ єднання. { $error }
core-system-the-folder-doesnt-exist = Теки { $path } не існує
core-system-is-not-a-git-repository = { $path } не є сховищем Git
core-system-the-selected-commit-is-no-longer = Вибраний коміт більше недоступний.
core-system-the-selected-commit-is-invalid = Вибраний коміт недійсний.
core-system-this-repositorys-remote-isnt-on-a = Віддалене сховище не знаходиться на з’ єднаній службі ({ core-hosting-settings }).
core-system-enter-a-folder-name-without-parent = Введіть назву теки, без батьківських каталогів.
core-system-no-available-clone-folder-name-was = Не знайдено вільної назви теки клону. Виберіть іншу назву або батьківську теку.
core-system-enter-a-repository-url-or-path = Введіть адресу URL сховища або шлях до нього без параметрів команди.
core-system-use-a-single-valid-folder-name = Використовувати одну коректну назву теки у вибраній батьківській теці.
core-system-folder-already-exists-try = Тека { $name } вже існує. Спробуйте { $available }.
core-system-lfs-required-history-downloaded = { core-system-this-revision-uses-git-lfs } Історія Git була завантажена до { $folder }.
core-system-the-repository-was-cloned-but-its = Сховище було клоновано, але його підмодулів не вдалося ініціалізувати: { $message }
core-system-the-repository-was-cloned-but-the = Репозиторій був клонований, але розсіяний checkout не вдалося встановити.: { $message }
core-system-settings-path-has-no-parent = Шлях параметрів не має батьківського файла
core-system-invalid-preferences-were-preserved-in = Недійсні налаштування були збережені в { $saved }.
core-system-could-not-read-the-existing-preferences = Не вдалося прочитати { $path }: { $error }. Існуючі параметри було збережено.
core-system-restored-preferences-from-the-last-readable = Відновлено параметри з останньої доступної для читання резервної копії.
core-system-no-readable-backup-was-available = { $warning } Не знайдено резервної копії, яку можна прочитати.
core-system-preferences-must-be-a-json-object = Параметри мають бути об’ єктом JSON.
core-system-preferences-on-disk-are-invalid-restart = Налаштування на диску недійсні. Перш ніж зберігати зміни, перезапустіть програму для відновлення налаштувань.
core-system-could-not-lock-the-preferences = Не вдалося заблокувати параметри: { $error }
core-system-failed-to-open-path = Не вдалося відкрити шлях
core-system-failed-to-open = Не вдалося відкрити: { $error }
core-system-the-stash-message-contains-an-invalid = Повідомлення про stash містить недійсний символ.
core-system-git-could-not-resolve-the-stash = Git не зміг розв'язати шлях до stash.
core-system-this-repository-does-not-have-a = Цей репозиторій не має логу stash на основі файлів, який GitCraft може безпечно редагувати.
core-system-could-not-lock-the-stash-list = Не вдалося заблокувати список stash.: { $error }
core-system-that-stash-no-longer-exists = Цей stash більше не існує.
core-system-the-selected-stash-moved-refresh-and = Вибране відкладення переміщено. Оновіть та спробуйте ще раз.
core-system-the-stash-log-is-incomplete = Журнал stash неповний.
core-system-the-stash-log-entry-has-no = Запис у лозі відкладень не має поля повідомлення.
core-system-the-stash-order-changed-refresh-and = Порядок відкладень змінився. Оновіть та спробуйте ще раз.
core-system-the-repository-window-has-closed = Вікно сховища було закрито.
core-system-paste-at-most-256-kb-at = Вставляйте не більше 256 КБ за раз у термінал.
core-system-that-terminal-has-closed = Цей термінал був закритий
core-system-terminal-input-is-busy-or-closed = Вхід до терміналу зайнятий або закритий. Зачекайте перед надсиланням вводу.
core-system-the-update-feed-names-an-invalid = Подачі оновлення надано невірну назву версії.
core-system-the-newest-release-has-no-update = Найновіша версія не має оновлень для цієї платформи.
core-system-the-update-feed-has-an-invalid = Подачі оновлення містять некоректну адресу звантаження.
core-system-the-update-feed-has-an-insecure = Потік оновлень містить небезпечну адресу завантаження.
core-system-the-update-signature-is-malformed = Підпис оновлення неправильно сформований.
core-system-the-update-public-key-is-invalid = Неправильний відкритий ключ оновлення.
core-system-the-updates-signature-doesnt-match-it = Підпис оновлення не збігається. Його не встановлено.
core-system-the-update-is-signed-for-version = Оновлення підписано для версії { $signed }, а не { $version }.
core-system-this-copy-was-installed-from-a = Цю копію було встановлено з пакунка. Встановіть новіший пакунок DEB або RPM з GitHub Releases.
core-system-updates-arent-available-on-this-platform = Оновлення недоступні для цієї платформи.
core-system-the-update-feed-answered = Потік оновлень повернув { $status }.
core-system-the-update-feed-is-too-large = Подія оновлення занадто велика.
core-system-the-update-feed-is-not-valid = Подача оновлення не є коректною.
core-system-could-not-save-the-update = Не вдалося зберегти оновлення: { $error }
core-system-the-download-answered = Завантаження повернуло { $status }.
core-system-the-update-is-too-large = Оновлення занадто велике.
core-system-could-not-find-gitcraft = Не вдалося знайти GitCraft: { $error }
core-system-could-not-identify-this-gitcraft-process = Не вдалося визначити цей процес GitCraft: { $error }
core-system-could-not-schedule-the-installer = Не вдалося запланувати встановлення: { $error }
core-system-this-copy-is-not-an-appimage = Ця копія не є штампом AppImage.
core-system-could-not-find-gitcrafts-application-bundle = Не вдалося знайти пакунок програми GitCraft.
core-system-could-not-locate-windows-powershell = Не вдалося знайти Windows PowerShell.
core-system-could-not-find-the-installed-gitcraft = Не вдалося знайти встановлений GitCraft.
core-system-could-not-start-gitcraft-again = Не вдалося знову запустити GitCraft: { $error }
core-system-the-update-is-not-an-appimage = Оновлення не є штампом AppImage.
core-system-the-appimage-has-no-folder = AppImage не містить папки.
core-system-could-not-write-the-update-next = Не вдалося записати оновлення поруч з штампом AppImage: { $error }
core-system-could-not-replace-the-appimage = Не вдалося замінити штамп AppImage: { $error }
core-system-could-not-find-a-package-manager = Не вдалося знайти менеджер пакунків для встановлення оновлення.
core-system-could-not-find-pkexec = Не вдалося знайти pkexec, який запитує права адміністратора. Встановіть оновлення за допомогою вашого менеджера пакетів.
core-system-could-not-ask-for-administrator-permission = Не вдалося запитати права адміністратора: { $error }
core-system-the-package-installer-failed = Спроба встановлення пакунка зазнала невдачі: { $error }
core-system-the-package-installer-exited-with = Програма встановлення пакунків завершила роботу з кодом { $code }.
core-system-the-application-has-no-folder = У програмі немає папки.
core-system-could-not-unpack-the-update-next = Не вдалося розпакувати оновлення поруч з GitCraft: { $error }
core-system-could-not-unpack-the-update = Не вдалося розпакувати оновлення: { $error }
core-system-the-update-holds-no-application = Оновлення не містить програми.
core-system-could-not-move-the-current-gitcraft = Не вдалося пересунути поточний GitCraft на бік: { $error }
core-system-could-not-install-the-update = Не вдалося встановити оновлення: { $error }
core-system-cannot-watch = Неможливо спостерігати за { $directory }: { $error }
core-system-workspace = Робочий простір
core-system-could-not-write-the-workspace = Не вдалося записати робочий простір: { $error }
core-system-the-workspace-file-is-larger-than = Файл робочого простору більший за 1 МБ.
core-system-could-not-read-the-workspace = Не вдалося прочитати робочий простір: { $error }
core-system-this-is-not-a-gitcraft-workspace = Це не файл робочого простору GitCraft.
core-system-imported-workspace = Імпортований робочий простір
core-system-the-workspace-file-is-larger-than-2 = Файл робочого простору більший за 8 МБ.
core-system-could-not-read-the-workspace-folders = Не вдалося прочитати теки робочих просторів: { $error }
core-system-folder-path-is-missing = Відсутній шлях до теки
core-system-a-block-comment-in-the-workspace = Коментар блоку у робочому просторі є незавершеним.
core-system-this-linked-worktree-is-no-longer = Цей пов'язаний робоче дерево більше не зареєстроване.
core-system-choose-a-worktree-folder-and-enter = Виберіть папку робочого дерева та введіть дійсне ім'я гілки.
core-system-the-folder-already-has-a-worktree = Папка { $path } вже має робоче дерево.
core-system-is-already-checked-out-at = { $branch } уже проверен на { $path }.
core-system-the-folder-already-contains-files-choose = Тека { $path } вже містить файли. Будь ласка, виберіть порожню або нову теку.
core-system-could-not-use = Не вдалося використати { $path }. { $error }
core-system-enter-a-valid-name-for-the = Введіть дійсне ім'я для нової гілки.
core-system-the-branch-already-exists-choose-the = Гілка { $branch } вже існує. Будь ласка, виберіть існуючу гілку або введіть нову назву.
core-system-the-worktree-is-locked-disconnected-or = Робоче дерево заблоковано, відключено або було переміщено. Оновіть та перегляньте його знову.
core-system-could-not-remove-the-stale-worktree = Не вдалося видалити застарілу реєстрацію робочого дерева. { $error }
core-system-the-worktree-registry-is-outside-the = Реєстр робочих дерев знаходиться поза репозиторієм.
core-system-the-worktree-is-locked-or-its = Робоче дерево заблоковано або його Git-посилання змінилося.
core-system-the-worktree-registration-is-ambiguous-or = Реєстрація робочого дерева неоднозначна або перенаправлена.
core-system-gits-registration-for-this-folder-could = Реєстрація Git для цієї папки не була знайдена.
core-system-the-worktree-was-reconnected-or-locked = Робоче дерево було повторно підключено або заблоковано. Оновіть та спробуйте ще раз.
core-system-runtime-directory-not-private = Директорія виконання { $path } має належати поточній користувачеві та мати дозволи 0700.
core-system-storage-directory-changed = Каталог зберігання { $path } змінено. Перезапустіть GitCraft перед збереженням у нього.
core-system-storage-entry-not-file = Запис { $path } у сховищі не є звичайним файлом.
core-system-storage-entry-not-owned = Запис { $path } у сховищі має належати поточному користувачеві і не може бути доступним для запису іншими користувачами.
core-system-storage-record-invalid = Метадані сховища в { $path } недійсні або несумісні. Відновіть їх перед продовженням.
core-system-storage-lock-not-owned = Блокування зберігання { $path } має належати поточному користувачеві.
core-system-storage-directory-not-owned = Каталог зберігання { $path } має належати поточному користувачеві.
core-system-migration-conflict = Перенесення, записане на { $path }, викликає конфлікти з цим профілем. Відновіть його початкове розташування або відновіть незавершений профіль вручну.
core-system-migration-no-readable-preferences = Вибраний застарілий профіль не має читабельних налаштувань або резервної копії. Відновіть його налаштування перед початком GitCraft.
core-system-sample-path-not-utf8 = Тека даних { $path } містить символи, які GitCraft не може передати Git, отже, у цій теці неможливо створити приклад проекту.
core-system-formatter-executable = Виберіть програму форматування за її абсолютним шляхом.
core-system-formatter-input-limit = Зовнішній формататор приймає файли розміром до 1 МБ.
core-system-formatter-failed = Зовнішній форматер зазнав невдачі. { $error }
core-system-formatter-invalid = Форматер повернув порожній або недійсний текст UTF-8.
core-system-formatter-output-limit = Форматування перевищило обмеження виводу.
core-system-duplicate-job = Ця операція Git вже запущена.
