commands-select-a-commit-before-creating-a = Виберіть коміт перед створенням тегу.
commands-git-signs-all-tags = Git підписує всі мітки
commands-git-signs-annotated-tags = Git підписує анотовані мітки
commands-git-tag-signing-is-off = Підписування міток Git вимкнено
commands-gits-default-key = Типовий ключ Git

commands-commit-signing-on-open =
    Коміт { $sha }
    { $summary }

    Підписатися при відкритті · { $signing }

commands-the-local-branch-is-no-longer = Локальна гілка { $name } більше не доступна.
commands-has-no-upstream-branch-configured = У { $name } не налаштовано гілки початкового коду.
commands-the-upstream-is-missing-locally-fetch = Upstream { $upstream } відсутній локально. Завантажте його з віддаленого репозиторію або оновіть upstream гілки.
commands-unresolved-gitlink-conflict = Нерозв’ язаний конфлікт gitlink
commands-no-checkout = Не переключено
commands-checkout-has-local-changes = Переключення має локальні зміни
commands-checkout-is-clean = Checkout чистий
commands-checkout-status-unavailable = Статус checkout недоступний

commands-path-configured-url-recorded-in-parent =
    Шлях { $file }
    Налаштований URL { $url }

    Зареєстровано в батьківському HEAD { $recorded }
    В індексі батьківської гілки { $staged }
    Перевірено { $checked_out }
    { $status }

commands-submodule-details = Подробиці підмодуля
commands-leave-empty-to-inspect-only = Залиште порожнім для перегляду
commands-new-remote-url = Новий віддалений URL
commands-close = Закрити
commands-review-url-change = Переглянути зміну адреси URL
commands-git-will-also-synchronize-the-remote = Git також синхронізує віддалену адресу URL для цього зареєстрованого підмодулю.
commands-git-will-use-the-new-url = Git використає нову адресу URL під час наступного ініціалізації цього підмодулю.

commands-gitmodules-submodule-url-current-new-the =
    { "." }gitmodules · submodule.{ $name }.url

    Поточний
    { $url }

    Новий
    { $new_url }

    { $sync }
    Зареєстрований ревізія та робочі файли залишаються без змін.

commands-review-submodule-url-change = Переглянути зміну адреси URL підмодуля
commands-update-url = Оновити адресу URL
commands-copied-to-clipboard = Скопійовано у буфер обміну

commands-name-already-exists =
    { $kind ->
        [branch] Гілка { $name } вже існує.
       *[tag] Тег { $name } вже існує.
    }

commands-create-branch-2 = Створити гілку
commands-create-branch-here = Створити гілку тут
commands-branch-name = Назва гілки
commands-create-annotated-tag = Створити анотований міток
commands-create-tag-2 = Створити мітку
commands-reading-the-target-commit-and-tag = Читання налаштувань підпису комітів та тегів цільового коміту.…
commands-annotation-message = Повідомлення анотації
commands-annotation-message-optional = Повідомлення анотації (необов' язкове)
commands-tag-name = Ім'я тегу
commands-enter-an-annotation-message = Введіть повідомлення з анотацією.
commands-new-branch-name = Нова назва гілки
commands-rename = Перейменувати { $name }
commands-rename-2 = Перейменувати
commands-create-branch-from-stash = Створити гілку з stash
commands-stash-changes-and-keep-staged = Відкласти зміни, зберігши зміни в індексі
commands-stash-untracked-files-only-2 = Відкласти лише невідстежувані файли
commands-stash-changes = Відкласти зміни
commands-stash-title-optional = Назва stash (опціонально)
commands-set-an-upstream-branch-before-pulling = Встановіть upstream гілку перед отриманням (pull).
commands-choose-the-remote-branch-this-local = Виберіть віддалену гілку, з якої має отриматися ця локальна гілка.
commands-choose-upstream = Вибрати upstream
commands-set-an-upstream-branch = Встановити upstream гілку?
commands-compare-with-upstream = Порівняти з upstream
commands-reading-the-local-and-upstream-branch = Читання заголовків локальної та upstream гілок.…
commands-fetch-a-remote-to-list-its = Завантажити віддалений репозиторій для перегляду його гілок.
commands-stop-tracking = Зупинити стеження
commands-remote-branch-2 = Віддалена гілка
commands-choose-an-upstream-for = Виберіть верхній потік для { $branch }.
commands-authors = Автори
commands-name-or-email-one-per-line = Ім' я або адреса електронної пошти, по одній на рядок
commands-committer-date-from-utc = Дата перенесення з (UTC)
commands-committer-date-through-utc = Дата перенесення до (UTC)
commands-file-or-folder-path = Шлях до файла або теки
commands-changes-containing = Зміни, що містять
commands-added-or-removed-lines-matching-a = Додано або вилучено рядки, що відповідають формальному виразу
commands-added-or-removed-text = Текст додано або вилучено
commands-content-search = Пошук вмісту
commands-filter-commit-history = Фільтрувати історію комітів
commands-search-the-selected-branches-across-their = Пошук вибраних гілок у їхній повній історії. Введіть одного автора на рядок, щоб співпасти з будь-якою з них.
commands-save-filter = Зберегти фільтр…
commands-enter-at-least-one-history-filter = Введіть принаймні один фільтр історії перед збереженням.
commands-saved-filters = Збережені фільтри…
commands-apply-filters = Застосувати фільтри
commands-filter-name = Назва фільтра
commands-save-and-apply = Зберегти і застосувати
commands-save-history-filter = Зберегти фільтр історії
commands-enter-a-filter-name-of-1 = Введіть назву фільтра з 1 до 80 символів.
commands-that-name-already-exists-choose-another = Ця назва вже існує. Будь ласка, виберіть іншу назву або вилучити збережений фільтр.
commands-saved-filter = Збережений фільтр
commands-filters-are-saved-for-this-repository = Фільтрування збережено для цього сховища.
commands-saved-history-filters = Фільтр збереженої історії
commands-delete-saved-filter = Вилучити збережений фільтр
commands-apply-filter = Застосувати фільтр
commands-remote-details = Віддалені подробиці· { $name }
commands-reading-remote-destinations = Читання віддалених призначення…
commands-fetch = Завантажити
commands-tracking-branches = Відстежувані гілки
commands-no-local-branches-track-this-remote = Жодна локальна гілка не стежить за цим віддаленим пристроєм.
commands-current = Поточний
commands-tracks = доріжки
commands-missing-locally = Відсутнє локально
commands-edit-remote = Редагувати віддалене
commands-fetch-url = URL для завантаження
commands-name = Назва
commands-push-url = URL для надсилання
commands-use-gits-configured-default = Використовувати типові налаштування Git
commands-save = Зберегти
commands-enter-a-fetch-url = Введіть URL для завантаження.
commands-remove = Вилучити { $name }?
commands-remove-2 = Прибрати
commands-the-remote-and-its-remote-tracking = Віддалене сховище і його гілки віддаленого стеження буде вилучено з цього сховища. На сервері нічого не зміниться.
commands-create-a-new-branch-from = Створити нову гілку з { $start }
commands-create-this-as-a-new-branch = Створіть це як нову гілку з переглянутого коміту.
commands-folder-for-the-worktree = Папка для робочого дерева
commands-branch = Гілка
commands-existing-branch-or-a-new-branch = Існуюча гілка або нова назва гілки
commands-a-worktree-is-a-second-working = Робоче дерево — це друга робоча папка для того ж репозиторію з власною вивантаженою гілкою.
commands-create-worktree = Створити робоче дерево
commands-checking-the-folder-and-branch = Перевірка теки і гілки…
commands-worktree-already-exists = Робоче дерево вже існує
commands-edit-details = Редагувати подробиці
commands-open-worktree = Відкрити робоче дерево
commands-lock = Заблокувати
commands-lock-worktree = Блокувати робоче дерево
commands-message-optional = Повідомлення (необов' язкове):
commands-checking-the-folder-and-its-git = Перевірка теки і її стану у Git…
commands-review-worktree-removal = Перегляд видалення робочого дерева
commands-could-not-check-worktree = Не вдалося перевірити worktree

commands-this-worktree-is-locked-unlock-it =
    Це робоче дерево заблоковано. Розблокуйте його з меню Worktrees перед видаленням.

    { $path }

commands-worktree-is-locked = Worktree заблоковано

commands-the-worktree-folder-is-missing-only =
    Папка робочого дерева відсутня. Буде видалено лише його застаріле зареєстрування.

    { $path }

commands-the-git-link-is-missing-the =
    Відсутній Git-посилання. Папка та її файли будуть збережені.

    { $path }

commands-unresolved-conflicts = { " " }· Нерозв’ язані конфлікти

commands-staged-unstaged-untracked-deleting-these-changes =
    В індексі { $staged } · Поза індексом { $unstaged } · Невідстежувані { $untracked }{ $conflicts }

    Видалення цих змін вимагає окремого підтвердження Force Remove.

commands-no-staged-unstaged-or-untracked-changes = Немає змін у індексі, поза індексом або невідстежених файлів. Папка та її файли, включаючи проігноровані файли, будуть видалені.
commands-remove-registration = Видалити Реєстрацію
commands-remove-worktree = Видалити Worktree
commands-remove-worktree-2 = Видалити worktree?

commands-the-branch-will-be-kept =
    { $intro }

    Гілка буде збережена.

commands-also-delete-the-branch = Також видалити гілку { $branch }
commands-also-delete-from-the-remote = Також вилучити { $upstream } з віддаленого
commands-save-or-discard-open-editor-changes = Збережіть або відкиньте зміни у відкритому редакторі в робочому дереві перед його видаленням.

commands-local-branch-will-also-be-deleted =
    { "" }

    Локальна гілка { $branch } також буде вилучена.

commands-remote-branch-will-also-be-deleted = { " " }Віддалена гілка { $remote_branch } також буде вилучена.

commands-this-worktree-has-local-changes-force =
    У цьому робочому дереві є локальні зміни. Примусове видалення остаточно видаляє папку та всі файли за шляхом:

    { $path }

    Файли в індексі, файли поза індексом, невідстежені файли та проігноровані файли в цій папці будуть втрачені. Зробіть коміт або збережіть те, що хочете залишити, перед продовженням.{ $branches }

commands-force-remove = Примусово вилучити
commands-force-remove-worktree = Примусово видалити worktree?
commands-path = Шлях
commands-remote-url = Віддалена адреса URL
commands-reading-revisions-and-working-tree = Читання ревізій і робочого дерева…
commands-initialize-gitflow = Ініціалізувати Gitflow
commands-update-gitflow-config = Оновити налаштування Gitflow
commands-main-master = Main/Master
commands-develop = Розробка
commands-feature-prefix = Префікс функції
commands-release-prefix = Префікс випуску
commands-hotfix-prefix = Префікс гарячих поправок
commands-version-tag-prefix = Версія Префікс мітки
commands-changing-these-prefixes-will-cause-any = Зміна цих префіксів призведе до того, що будь-які існуючі гілки з іншими префіксами будуть ігноруватися Gitflow.

commands-gitflow-name =
    { $kind ->
        [feature] Назва функції
        [release] Версія релізу
       *[hotfix] Версія хотфіксу
    }

commands-gitflow-start =
    { $kind ->
        [feature] Почати функцію
        [release] Почати випуск
       *[hotfix] Почати Hotfix
    }

commands-gitflow-finish-named =
    { $kind ->
        [feature] Завершити функцію· { $name }
        [release] Завершити реліз· { $name }
       *[hotfix] Завершити хотфікс· { $name }
    }

commands-delete-branch = Видалити гілку
commands-tag-message = Мітка повідомлення
commands-tag-message-2 = повідомлення тегу
commands-review-finish = Завершити перегляд
commands-gitflow-finish-unavailable = Gitflow finish недоступний
commands-review-gitflow-finish = Завершити перегляд Gitflow· { $name }

commands-source =
    Джерело· { $branch }
    { $sha }

commands-previously-merged-into =
    { "" }

    Раніше об' єднано з { $branch }

commands-merge-into =
    { "" }

    Об' єднати в { $branch }
    { $sha }

commands-gitflow-finish =
    { $kind ->
        [feature] Завершити функцію
        [release] Завершити реліз
       *[hotfix] Завершити хотфікс
    }

commands-reuse-tag-at =
    { "" }
    Повторне використання міток { $tag } і { $existing }

commands-create-annotated-tag-on-the-merge =
    { "" }
    Створити анотований міток { $tag } у результаті об’ єднання.

commands-delete-the-source-branch-after-the =
    { "" }

    Вилучати гілку джерела після успішного завершення об’ єднання.

commands-keep-the-source-branch =
    { "" }

    Зберегти вихідну гілку.

commands-optimize-local-git-data-rebuild-the = Оптимізувати локальні дані Git, перебудувати граф комітів або очистити застарілі гілки відстеження віддаленого репозиторію.
commands-run-garbage-collection = Запустити збирання сміття
commands-run-git-garbage-collection = Запустити збір сміття Git?
commands-git-may-remove-unreachable-objects-according = Git може видалити недосяжні об'єкти відповідно до налаштованого терміну дії. Названі гілки, теги та записи stash залишаються доступними.
commands-run-maintenance = Запустити обслуговування
commands-write-commit-graph = Записати графік комітів
commands-fetch-and-prune-remotes = Завантажити та обрізати віддалені
commands-add-a-remote-before-fetching-history = Додати віддалений пристрій перед отриманням історії.
commands-fetch-500-more-commits = Завантажити ще 500 комітів
commands-fetch-all-history = Завантажити всю історію
commands-download-filtered-objects = Звантажити відфільтровані об' єкти
commands-this-repository-already-has-complete-history = У цьому репозиторії вже є повна історія.
commands-choose-how-much-to-download-full = Виберіть, скільки завантажити. Повна історія або відфільтровані об'єкти можуть бути великими.
commands-no-discarded-changes-to-recover = Немає відкинутих змін для відновлення.
commands-backup = Резервне копіювання
commands-recover-discarded-changes = Відновити відкинуті зміни
commands-restores-the-files-and-staging-from = Відновлює файли та індекс з цього резервної копії. Якщо ваші поточні зміни перетинаються, Git може відмовити у відновленні або повідомити про конфлікти.
commands-restore = Відновити
commands-after = Після
commands-before = Перед
commands-compare = Порівняти
commands-compare-two-versions-of-a-series = Порівнює дві версії серії комітів, наприклад, до та після ребейзу.
commands-no-commits-to-compare = Комітів для порівняння немає.
commands-compare-commit-ranges-2 = Порівняти діапазони комітів: { $before } → { $after }
commands-search-the-last-200-entries = Шукати в останніх 200 записах
commands-pattern-for-example-psd-or-assets = Шаблон (наприклад *.psd або assets/**)
commands-track = Доріжка
commands-track-with-git-lfs = Відстеження з Git LFS
commands-checking-the-local-cache = Перевірка локального кешу…
commands-git-lfs-cache = Кеш Git LFS
commands-git-lfs-found-no-cached-objects = Git LFS не знайшов кешованих об'єктів, які підлягають очищенню.

commands-git-lfs-found-cached-totaling-older =
    { $path }

    { $count ->
        [one] Git LFS знайдено { $count } кешований об'єкт загальним розміром { $size }.
        [few] Git LFS знайдено { $count } кешовані об'єкти загальним розміром { $size }.
        [many] Git LFS знайдено { $count } кешованих об'єктів загальним розміром { $size }.
       *[other] Git LFS знайдено { $count } кешованих об'єктів загальним розміром { $size }.
    }
    Старіші ревізії можуть потребувати повторного завантаження цих файлів.

commands-has-no-git-lfs-batch-endpoint =
    { $estimate }

    { $remote } не має кінцевої точки пакетного Git LFS для перевірки цих резервних копій. Кеш можна переглянути тут.

commands-before-clearing-the-cache-git-lfs =
    { $estimate }

    Перед очищенням кешу Git LFS перевіряє, що кожен кандидат збережений на { $remote }. Якщо перевірка не вдається, очищення припиняється.

commands-review-git-lfs-cache-cleanup-2 = Перегляд очищення кешу Git LFS
commands-verify-and-prune = Перевірити та обрізати
commands-more-actions = Більше дій
commands-reset-to-this-commit = Скинути { $branch } до цього коміту
commands-soft-keep-all-changes = М' який — зберегти всі зміни
commands-mixed-keep-working-copy-but-reset = Змішане — зберегти робочу копію, але скинути індекс
commands-hard-discard-all-changes = Важко — відкинути всі зміни
commands-reset-to-this-commit-2 = Скинути { $branch } до цього коміту?
commands-hard-reset-throws-away-all-uncommitted = Жорстке скидання відкидає всі незакомічені зміни. Скасування може повернути гілку на попереднє місце, але не відновить відкинутих змін.
commands-reset-hard = Скинути жорстко
commands-fast-forward-to = Швидкий прохід вперед { $branch } до { $to }
commands-merge-into-2 = Об' єднати { $branch } у { $into }
commands-rebase-onto = Перебазувати { $branch } на { $onto }
commands-push-2 = Надіслати { $branch }
commands-move-to-without-a-merge-commit = Перемістити { $branch } у { $to } без коміту злиття.
commands-merge-into-git-fast-forwards-when = Злити { $branch } у { $into }. Git виконує fast-forward, коли це можливо.
commands-replay-s-commits-on-top-of = Відтворити коміти { $branch } поверх { $onto }.
commands-send-to-its-configured-push-destination = Надіслати { $branch } до налаштованого місця для push.
commands-runs-in = { " " }Запускається в { $worktree }.
commands-checks-out-in-this-worktree = { " " }Переключити { $branch } у цьому worktree.
commands-updates-the-current-worktree = { " " }Оновити поточний worktree.
commands-one-of-the-selected-refs-is = Одне з вибраних посилань більше не доступне.
commands-one-of-the-selected-branches-changed = Змінилася одна з вибраних гілок. Перегляньте поточні гілки та спробуйте ще раз.
commands-check-out-or-first-to-merge = Спочатку перевірте out { $target } або { $source } для злиття або перебазування їх.
commands-start-a-pull-request-from-into = Створити запит на злиття з { $source } у { $into }
commands-open-the-pull-request-form-with = Відкрити форму запиту на злиття з вибраними гілками.
commands-branch-actions-2 = Дії гілки…
commands-checkout-2 = Перемкнутися на { $name }
commands-open-worktree-for = Відкрити worktree для { $name }
commands-squash-merge-into = Підготувати об’єднані зміни з { $branch } у { $into } без створення коміту (squash)
commands-interactive-rebase-onto = Інтерактивне перебазування { $branch } на { $onto }
commands-push-3 = Надіслати { $name }
commands-compare-with-upstream-2 = Порівняти з початковим кодом · { $upstream }
commands-pull-fast-forward-only = Отримати { $name } (тільки fast-forward)
commands-start-a-pull-request-from = Створити запит на злиття з { $name }
commands-the-hosting-service = служба хостингу
commands-view-pull-request-on = Переглянути запит на злиття #{ $number } на { $host }
commands-copy-link-for-pull-request = Скопіювати посилання на запит на злиття #{ $number }
commands-explain-branch-changes-preview = Пояснити зміни гілки за допомогою ШІ (попередній перегляд)
commands-set-upstream-now-deleted = Встановити початковий (зараз { $upstream }, вилучено)
commands-set-upstream-now = Налаштувати Upstream (тепер { $upstream })
commands-create-worktree-from = Створити робоче дерево з { $name }
commands-rename-commit = Перейменувати коміт
commands-create-tag-here = Створити мітку тут
commands-remove-worktree-and-delete = Видалити робоче дерево та видалити { $name }…
commands-delete = Вилучити { $name }
commands-delete-2 = Вилучити { $n }?
commands-delete-3 = Видалити
commands-the-branch-label-is-removed-you = Мітка гілки видалена. Ви можете скасувати це за допомогою { app-undo }.
commands-delete-and = Вилучити { $branch } і { $upstream }…
commands-delete-and-2 = Вилучити { $branch } і { $upstream }?
commands-the-local-branch-is-removed-undo = Локальна гілка видаляється ({ app-undo } відновлює її), а { $upstream } видаляється на віддаленому сервері для всіх.
commands-delete-both = Вилучити обидва
commands-delete-from-the-remote = Вилучити { $branch } з віддаленого?
commands-this-removes-the-branch-on-the = Це видаляє гілку на віддаленому сервері для всіх.
commands-hide-in-the-graph = Приховати у графіку
commands-show-in-the-graph = Показати на графіку
commands-solo = Осольний
commands-stop-soloing-this-branch = Припинити соло- обробку цієї гілки
commands-pin-to-left = Пришпилити ліворуч
commands-unpin-from-left = Відв'язати з Лівого
commands-stop-soloing-all-branches = Зупинити всі одноосібні гілки
commands-copy-branch-name = Скопіювати назву гілки
commands-copy-commit-sha = Копіювати sha коміту
commands-copy-link-to-branch = Скопіювати посилання на гілку
commands-checkout-the-commit-at = Переключитися на коміт у { $name }
commands-stop-solo = Зупинити соло
commands-show-annotation = Показати анотацію
commands-this-tag-has-no-annotation = Ця мітка не має анотації.
commands-push-to-remote = Надіслати { $name } до репозиторію
commands-delete-from-remote = Вилучити { $name } з віддаленого
commands-delete-from = Вилучити { $tag } з { $remote }?
commands-delete-remote-tag = Вилучити віддалену мітку
commands-this-deletes-the-tag-on-the = Це видаляє тег на віддаленому сервері для всіх. Ваш локальний тег зберігається.
commands-delete-locally = Вилучити { $name } локально
commands-copy-tag-name = Скопіювати назву мітки
commands-copy-link-to-this-tag = Скопіювати посилання до цієї мітки
commands-cherry-pick-commit = Застосувати вибраний коміт
commands-revert-commit = Скасувати зміни коміту
commands-relative-to-parent = Відносно батька { $number }: { $sha }{ $summary }
commands-relative-to-parent-2 = { $action } відносно батька { $number }?
commands-cherry-pick-merge-against-parent = Застосувати зміни об’ єднання порівняно з батьківським { $number } ({ $parent }).
commands-revert-merge-against-parent = Скасувати зміни злиття порівняно з батьком { $number } ({ $parent }).
commands-cherry-pick = Cherry Pick
commands-revert = Відкотити
commands-bisect = Бісекція
commands-mark-this-commit-good = Позначити цей коміт як хороший
commands-mark-this-commit-bad = Позначити цей коміт як поганий
commands-skip-this-commit = Пропустити цей коміт
commands-start-bisect-here-bad = Почати бісекцію тут (погана)
commands-known-good-commit-branch-or-tag = Відомий хороший коміт, гілка або тег
commands-start-bisect = Почати бісекцію

commands-squash-commits =
    { $count ->
        [one] Скомбінувати { $count } коміт
        [few] Скомбінувати { $count } коміти
        [many] Скомбінувати { $count } комітів
       *[other] Скомбінувати { $count } комітів
    }

commands-cherry-pick-commits =
    { $count ->
        [one] Cherry pick { $count } коміт
        [few] Cherry pick { $count } коміти
        [many] Cherry pick { $count } комітів
       *[other] Cherry pick { $count } комітів
    }

commands-checkout-branch = Переключитися на гілку
commands-checkout-this-commit-detached-head = Переключитися на цей коміт (detached HEAD)
commands-this-commit = цей коміт
commands-create-worktree-from-2 = Створити робоче дерево з
commands-create-annotated-tag-here = Створити тут анотований міток
commands-copy-commit-message = Скопіювати повідомлення про коміт
commands-copy-link-to-this-commit = Скопіювати посилання на цей коміт
commands-create-fixup-commit-for-this-commit = Створити фікс-коміт для цього коміту
commands-commit-the-currently-staged-changes-as = Зафіксуйте поточні файли в індексі як фікс для “{ $summary }”?
commands-create-fixup = Створити Fixup
commands-create-fixup-commit = Створити фікс-коміт
commands-rebase-onto-this-commit = Rebase { $branch } на цей коміт
commands-edit-commit-history = Редагувати історію комітів
commands-create-patch-from-commit = Створити патч з коміту
commands-share-a-private-patch = Спільне використання приватного латку
commands-push-and-start-a-pull-request = Надіслати { $branch } та створити запит на злиття
commands-compare-commit-against-working-directory = Порівняти коміт із робочою директорією
commands-copy-branch-name-2 = Скопіювати назву гілки: { $name }
commands-pin-to-left-2 = Пришпилити ліворуч: { $name }
commands-unpin-from-left-2 = Розшпильки { $name } зліва
commands-solo-2 = Осольний: { $name }
commands-select-a-commit-on-the-checked = Вибрати коміт на переглянутій гілці

commands-interactive-rebase-children-of =
    { $count ->
        [one] Interactive Rebase { $count } дочірній коміт від { $sha }
        [few] Інтерактивне перебазування { $count } дочірніх { $sha }
        [many] Інтерактивне перебазування { $count } дочірніх { $sha }
       *[other] Інтерактивне перебазування { $count } дочірніх { $sha }
    }

commands-interactive-rebase-from-here = Interactive Rebase { $branch } звідси

commands-recompose-commits-with-ai =
    { $count ->
        [one] Recompose { $count } коміт звідси з AI
        [few] Recompose { $count } коміти звідси з AI
        [many] Перекомпонувати { $count } комітів звідси за допомогою ШІ
       *[other] Перекомпонувати { $count } комітів звідси за допомогою ШІ
    }

commands-squash-into-the-commit-below = Скомбінувати у коміт нижче
commands-drop-commit = Видалити коміт
commands-move-commit-up = Перемістити коміт вгору
commands-move-commit-down = Перемістити коміт вниз
commands-apply-stash = Застосувати Stash
commands-create-branch-from-stash-2 = Створити гілку з stash…
commands-edit-stash-message = Редагувати повідомлення Stash
commands-stash-message = Повідомлення про stash
commands-delete-stash = Видалити stash
commands-delete-this-stash = Видалити цей stash?
commands-copy-stash-sha = Копіювати sha stash
commands-apply-stashed-file = Застосувати файл зі stash
commands-restore-file-from-this-commit = Відновити файл з цього коміту
commands-replace-in-the-working-folder-with = Замінити { $file } у робочій теці версією з { $sha }? Поточні зміни збережено у резервній копії, яку ви можете відновити за допомогою пункту меню Дії.
commands-restore-this-file = Відновити цей файл?
commands-unstage = Прибрати з індексу
commands-stage = Додати до індексу
commands-stash-file = Відкласти файл
commands-discard-changes = Відкинути зміни
commands-discard-unstaged-changes-to-the-rename = Відкиньте файли поза індексом для { $file }? Перейменування залишиться в індексі. Ви можете скасувати це.
commands-discard-all-changes-to-you-can = Відкиньте всі зміни до { $file }? Ви можете скасувати це.
commands-discard = Відкинути
commands-discard-changes-2 = Відкинути зміни?
commands-ignore-this-file = Ігнорувати цей файл
commands-ignore-all-files-in = Ігнорувати всі файли у « { $folder } »
commands-ignore-all-files-with-extension = Ігнорувати всі файли з суфіксом { $extension }
commands-ignore = Ігнорувати
commands-ignore-and-stop-tracking = Ігнорувати і зупинити стеження
commands-track-files-with-git-lfs = Відстеження { $extension } файлів за допомогою Git LFS
commands-create-patch-from-file-changes = Створити латку зі змін файла
commands-delete-file = Видалити файл
commands-delete-file-2 = Видалити файл
commands-delete-this-file = Вилучити цей файл?
commands-permanently-delete-from-the-working-directory = Назавжди видалити { $file } з робочого каталогу? Вміст поза індексом або невідстежуваний вміст буде втрачено. Зміни в індексі збережуться.
commands-lock-file = Заблокувати файл
commands-unlock-file = Розблокувати файл
commands-track-this-extension-and-require-a = Відстежувати цю розширення та вимагати блокування
commands-git-lfs = Git LFS
commands-open-in-external-diff-tool = Відкрити у зовнішньому інструменті порівняння
commands-open-in-external-merge-tool = Відкрити у зовнішньому інструменті об' єднання
commands-copy-file-path = Копіювати шлях до файла

commands-stage-files =
    { $count ->
        [one] Додати { $count } файл в індекс
        [few] Додати { $count } файли в індекс
        [many] Додати { $count } файлів в індекс
       *[other] Додати { $count } файлів в індекс
    }

commands-unstage-files =
    { $count ->
        [one] Видалити з індексу { $count } файл
        [few] Видалити з індексу { $count } файли
        [many] Видалити з індексу { $count } файлів
       *[other] Видалити з індексу { $count } файлів
    }

commands-stash-files =
    { $count ->
        [one] Відкласти { $count } файл
        [few] Відкласти { $count } файли
        [many] Відкласти { $count } файлів
       *[other] Відкласти { $count } файлів
    }

commands-discard-changes-to-files =
    { $count ->
        [one] Відкинути зміни до { $count } файлу
        [few] Відкинути зміни у { $count } файлах
        [many] Відкинути зміни у { $count } файлах
       *[other] Відкинути зміни у { $count } файлах
    }

commands-discard-all-changes-to-files =
    { $count ->
        [one] Відкинути всі зміни в { $count } файлі? Ви можете скасувати це.
        [few] Відкинути всі зміни в { $count } файлах? Ви можете скасувати це.
        [many] Відкинути всі зміни в { $count } файлах? Ви можете скасувати це.
       *[other] Відкинути всі зміни в { $count } файлах? Ви можете скасувати це.
    }

commands-delete-files =
    { $count ->
        [one] Вилучити { $count } файл
        [few] Вилучити { $count } файли
        [many] Вилучити { $count } файлів
       *[other] Вилучити { $count } файлів
    }

commands-delete-these-files = Вилучити ці файли?

commands-permanently-delete-files =
    { $count ->
        [one] Назавжди вилучити { $count } файл з робочого каталогу?
        [few] Назавжди вилучити { $count } файли з робочого каталогу?
        [many] Назавжди вилучити { $count } файлів з робочого каталогу?
       *[other] Назавжди вилучити { $count } файлів з робочого каталогу?
    }

commands-delete-files-2 = Вилучити файли
commands-copy-file-paths = Копіювати шляхи до файлів
commands-copy-file-contents-to-clipboard = Копіювати вміст файла до буфера обміну
commands-open-in = Відкрити в { $editor }
commands-open-file-in-default-program = Відкрити файл у типовій програмі
commands-file-history-2 = Історія файлів
commands-containing-folder-history = Зміщує історію тек
commands-repo-actions = Дії сховища
commands-navigation = Навігація
commands-command-palette = Палітра команд
commands-ui = UI
commands-fetch-all = Завантажити все
commands-pull = Отримати
commands-push = Надіслати
commands-create-branch = Створити гілку
commands-checkout = Перемкнутися
commands-switch-branch = Переключити гілку
commands-branch-actions = Дії гілки
commands-merge-rebase-fast-forward-compare-branches = об’ єднати перебазувати швидко вперед порівняти гілки перетягнути і скинути
commands-create-tag = Створити мітку
commands-stash = Відкласти
commands-stash-and-keep-staged-changes = Відкласти зміни, зберігши зміни в індексі
commands-stash-untracked-files-only = Відкласти лише невідстежувані файли
commands-pop-stash = Stash pop
commands-stage-all-changes = Додати все до індексу
commands-unstage-all-changes = Прибрати все з індексу
commands-discard-all-changes = Відкинути всі зміни
commands-reset-hard-all = скинути всі
commands-undo = Скасувати дію
commands-redo = Повторити
commands-focus-commit-message = Фокусувати повідомлення про коміт
commands-view-working-directory-changes-wip = переглянути зміни робочого каталогу wip
commands-search-commits = Пошук комітів
commands-review-commit-ai-context = Перегляд контексту Коміту AI
commands-file-history = файл історії
commands-history = Історія
commands-blame = Blame
commands-open-repo-in-vs-code = Відкрити сховище у VS Code
commands-command-line-console = консоль командного рядка
commands-open-external-terminal = Відкрити зовнішній термінал
commands-folder-explorer-finder = Огляд папок
commands-open-in-file-manager = Відкрити в менеджері файлів
commands-open-in-external-diff-merge-tool = Відкрити у зовнішньому інструменті порівняння/ об' єднання
commands-configure-gitflow = Налаштувати Gitflow
commands-configure-lfs = налаштувати lfs
commands-initialize-lfs-on-this-repo = Ініціалізувати LFS на цьому сховищі
commands-prune-lfs-storage = Обрізати сховище LFS
commands-review-git-lfs-cache-cleanup = Перегляд очищення кешу Git LFS
commands-configure-commit-signing = Налаштування підпису Комітів
commands-gpg-ssh-accounts-identity = Профіль облікових записів gpg ssh
commands-add-remote = Додати віддалений репозиторій
commands-set-upstream = Встановити Upstream
commands-add-a-new-worktree = Додати нове робоче дерево
commands-add-submodule = Додати підмодул
commands-compare-commit-ranges = Порівняти діапазони комітів
commands-repository-maintenance = Обслуговування репозиторію
commands-go-to-head = Перейти до HEAD
commands-go-to-line = Перейти до рядка
commands-next-change = Наступна зміна
commands-previous-change = Попередня зміна
commands-fetch-more-repository-history = Завантажити більше історії репозиторію
commands-recover-commits-from-reflog = Відновити коміти з reflog
commands-clean-up-local-branches = Очистити локальні гілки
commands-github-gitlab-bitbucket-azure-jira-trello = github gitlab bitbucket azure jira trello підключити
commands-integrations = Інтеграції
commands-sparse-checkout = Розсіяний чекаут
commands-new-tab = Нова вкладка
commands-close-tab = Закрити вкладку
commands-reopen-closed-tab = Відкрити закритий розділ
commands-open-tabs-list = Відкрити список вкладок
commands-jump-to-the-next-open-tab = Перейти до наступної відкритої вкладки
commands-jump-to-the-previous-open-tab = Перейти до попередньої відкритої вкладки
commands-move-tab-left = Перемістити вкладку ліворуч
commands-reorder-rearrange = Переставити
commands-move-tab-right = Перемістити вкладку праворуч
commands-select-tab-1 = Вибрати вкладку 1
commands-select-tab-2 = Вибрати вкладку 2
commands-select-tab-3 = Вибрати вкладку 3
commands-select-tab-4 = Вибрати вкладку 4
commands-select-tab-5 = Вибрати вкладку 5
commands-select-tab-6 = Вибрати вкладку 6
commands-select-tab-7 = Вибрати вкладку 7
commands-select-tab-8 = Вибрати вкладку 8
commands-select-tab-9 = Вибрати вкладку 9
commands-open-repo = Відкрити репозиторій
commands-search-for-a-repository-to-open = Пошук сховища для відкриття
commands-clone-repo = Клонувати репозиторій
commands-init-repo = Створити репозиторій
commands-initialize-create = Ініціалізувати створити
commands-open-workspaces = Відкрити робочі простори
commands-manage-workspaces = Керування робочими просторами
commands-workspace-group-repositories-create-delete-expor = сховища груп робочих просторів створити вилучити експортувати
commands-open-repo-management = Керування відкритими сховищами
commands-repositories-favorites-recent-fetch-all-pull = Репозиторії у вибраному, останні завантаження, всі запити
commands-open-favorite-repo-1 = Відкрити улюблене сховище 1
commands-open-favorite-repo-2 = Відкрити улюблене сховище 2
commands-open-favorite-repo-3 = Відкрити улюблене сховище 3
commands-open-favorite-repo-4 = Відкрити улюблене сховище 4
commands-open-favorite-repo-5 = Відкрити улюблене сховище 5
commands-open-favorite-repo-6 = Відкрити улюблене сховище 6
commands-open-favorite-repo-7 = Відкрити улюблене сховище 7
commands-open-favorite-repo-8 = Відкрити улюблене сховище 8
commands-open-favorite-repo-9 = Відкрити улюблене сховище 9
commands-toggle-command-palette = Перемикач палітри команд
commands-toggle-left-panel = Перемкнути ліву панель
commands-toggle-commit-details-panel = Переключити панель деталей Коміту
commands-in-app-terminal-command-line-console = Консоль командного рядка термінала у програмі
commands-toggle-terminal-panel = Перемикач панелі термінала
commands-new-terminal-tab = Нова вкладка термінала
commands-close-terminal-tab = Закрити вкладку термінала
commands-next-terminal-tab = Наступна вкладка термінала
commands-previous-terminal-tab = Попередня вкладка термінала
commands-select-terminal-tab-1 = Вибрати вкладку 1 термінала
commands-select-terminal-tab-2 = Вибрати вкладку 2 термінала
commands-select-terminal-tab-3 = Вибрати вкладку 3 термінала
commands-select-terminal-tab-4 = Вибрати вкладку 4 термінала
commands-select-terminal-tab-5 = Вибрати вкладку термінала 5
commands-select-terminal-tab-6 = Вибрати вкладку 6 термінала
commands-select-terminal-tab-7 = Вибрати вкладку 7 термінала
commands-select-terminal-tab-8 = Вибрати вкладку 8 термінала
commands-select-terminal-tab-9 = Вибрати вкладку 9 термінала
commands-increase-zoom = Збільшити масштаб
commands-decrease-zoom = Зменшити масштаб
commands-reset-zoom = Скидання масштабу
commands-toggle-toolbar-labels = Перемикач міток панелі інструментів
commands-toggle-menus-in-title-bar = Увімкнути меню в панелі заголовка
commands-switch-theme = Змінити тему
commands-switch-to-profile = Перемкнути до профілю
commands-keyboard-shortcuts = Клавіатурні скорочення
commands-preferences-options = Налаштування
commands-settings = Налаштування
commands-activity-log = Журнал активності
commands-logs = Журнали
commands-filter-the-left-panel = Фільтр лівої панелі
commands-toggle-full-screen = Увімкнути повноекран
commands-global = Глобальний
commands-repository = Репозиторій
commands-terminal = Термінал
commands-open-a-repository-first = Спочатку відкрийте сховище
commands-open-a-files-changes-first = Спочатку відкрити зміни у файлі
commands-external-comparison-of-saved-commits-ranges = Зовнішнє порівняння збережених комітів, діапазонів та stash недоступне. Використовуйте вбудований diff для цього вибору.
commands-there-is-no-favorite-repository = Немає улюбленого сховища { $number }.
commands-editor-ide = Редактор { $group } ide
commands-open-repo-in = Відкрити сховище у { $name }
commands-local-branch = локальна гілка
commands-remote-branch = віддалена гілка
commands-tag = Тег
commands-current-choice = поточний
commands-workspace = Робочий простір

commands-workspace-repositories =
    { $count ->
        [one] { $count } сховище
        [few] { $count } сховища
        [many] { $count } сховищ
       *[other] { $count } сховищ
    }

commands-local = Локальні
commands-remote = Віддалені
commands-branches = Гілки
commands-tags = Теги
commands-files = Файли
commands-search-for-commands-and-actions-e = Пошук команд і дій (наприклад, Відкрити репозиторій)
commands-search-for-a-branch-to-checkout = Пошук гілки для переключення
commands-choose-the-source-branch = Виберіть гілку джерела
commands-choose-the-target-branch-or-tag = Вибрати цільову гілку або тег
commands-search-for-a-file-to-view = Пошук файлу для перегляду його історії / blame
commands-search-for-a-file-to-view-2 = Пошук файлу для перегляду, хто що зробив (тобто його blame)
commands-search-for-a-theme-to-switch = Пошук теми для перемикання
commands-search-for-a-profile-to-switch = Пошук профілю для перемикання
commands-search-for-a-workspace-to-open = Пошук робочого простору для відкриття
commands-loading-files = Завантаження файлів…
commands-no-matches = Не знайдено збігів
commands-filter-shortcuts-f = Скорочення фільтра ({ $menu } + F)
commands-preview-default-for = Типовий перегляд для { $command }
commands-reset = Скинути
commands-press-keys = Натисніть клавіші…
commands-click-then-press-the-new-keys = Клацніть, а потім натисніть нові клавіші (Esc скасує, Backspace вилучить)
commands-same-scope-conflict = Конфлікт того ж обсягу
commands-context-overlap = Перекриття контексту
commands-available-throughout-gitcraft-including-its-text = Доступний у GitCraft, включаючи текстові поля.
commands-available-throughout-gitcraft-when-a-text = Доступний у GitCraft, коли текстове поле не має фокусу.
commands-requires-an-open-repository-editor-shortcuts = Потрібно відкрите сховище. Скорочення редактора мають пріоритет, якщо їх панель обробляє цей ключ.
commands-controls-the-built-in-terminal-for = Керує вбудованим терміналом для активного сховища.

commands-also-assigned-to =
    { $scope }
    { $hint }

    Також призначено для
    { $others }

commands-no-shortcut = Без скорочення
commands-default = Типовий · { $shortcut }
commands-restore-default = Відновити типове
commands-cancel = Скасувати
commands-default-also-assigned-to = Типове також призначено для { $overlaps }
commands-built-in = Вбудований
commands-select-a-graph-row = Виберіть рядок графіка
commands-stage-or-unstage-the-file-in = Додати або видалити файл з індексу в різниці
commands-save-file-edits = Зберегти зміни до файла
commands-custom-shortcuts-need-ctrl-alt-or = Для використання нетипових скорочень потрібні клавіші Ctrl, Alt або модифікатор платформи (або клавіша F).
commands-arrow-keys-or-j-k = ↑ / ↓ або J / K
commands-home-end-keys = Home / End
commands-select-the-first-or-last-graph-row = Виберіть перший або останній завантажений рядок графіка
commands-clear-the-graph-selection-or-close = Спорожнити вибране графом або закрити активний перегляд
commands-commit-from-the-summary-or-description = Створити коміт із резюме або опису

commands-discard-review-details =
    { $prompt }

    { $items }

commands-discard-inverse-preview =
    Зміни, які буде застосовано до { $file } (+ відновлює рядок, - вилучає рядок)

    { $changes }

commands-discard-preview-limited = Попередній перегляд скорочений. Дія включає повний вибір.
commands-select-the-line-in-the-file-editor = Виберіть рядок у редакторі файлів, а потім наступний
commands-insert-a-line-below-or-above-in-the = Вставити рядок вище або нижче в редакторі файлів
commands-indent-or-outdent-lines-in-the-file = Відступ або відступ рядків у редакторі файлів
commands-expand-or-shrink-the-selection-in-the = Розширити або зменшити вибране у редакторі файлів

commands-discard-inverse-with-mode =
    Відкидання цих рядків у { $file } також повертає наступне змінення режиму файла.
    { $mode }

    Рядки, які слід відновити (+) або вилучити (-)
    { $changes }
