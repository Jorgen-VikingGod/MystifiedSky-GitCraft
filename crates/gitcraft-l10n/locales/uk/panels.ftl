panels-ai-notes = AI нотатки ({ $count })
panels-local-branches = Локальні гілки
panels-remotes = Віддалені репозиторії
panels-worktrees = Робочі дерева
panels-stashes = Відкладені зміни
panels-patches = Патчі
panels-pull-requests = Запити на злиття
panels-issues = Завдання
panels-teams-and-conflict-prevention = Команди і запобігання конфліктам
panels-tags = Теги
panels-submodules = Підмодулі
panels-sidebar-sections = Розділи бічної панелі
panels-choose-which-sections-appear-and-set = Виберіть, які розділи буде показано, і встановіть їх порядок. Активні попередження можуть повернути розділ.

panels-move-section =
    { $direction ->
        [up] Пересунути { $section } вгору
       *[down] Пересунути { $section } вниз
    }

panels-reset-to-default = Скинути до типового
panels-done = Виконано
panels-collapse-panel-ctrl-j = Згорнути панель (Ctrl+J)
panels-agents = Агент
panels-list = Список
panels-loading = Завантаження…
panels-viewing = Перегляд
panels-customize-sidebar-sections = Налаштування розділів бічної панелі
panels-filter-ctrl-alt-f = Фільтр (Ctrl + Alt + f)
panels-clean-up-local-branches = Очистити локальні гілки
panels-local-heading = Локальні
panels-add-a-remote = Додати віддалене
panels-remote-heading = Віддалені
panels-fetch = Завантажити { $remote }
panels-remote-details-for = Віддалені подробиці для { $remote }
panels-open-remote = Відкрити віддалений: { $remote }
panels-hide-all-remote-branches = Приховати всі гілки { $remote }
panels-show-all-remote-branches = Показати всі гілки { $remote }
panels-remove = Вилучити { $remote }
panels-add-a-new-worktree = Додати нове робоче дерево
panels-worktrees-heading = Робочі дерева
panels-main-worktree = робоче дерево main
panels-open-worktree = Відкрити робоче дерево
panels-lock-worktree = Блокувати робоче дерево
panels-unlock-worktree = Розблокувати робоче дерево
panels-remove-worktree = Видалити робоче дерево
panels-remove-worktree-and-delete-branch = Видалити робоче дерево та видалити гілку…
panels-gitflow-settings = Параметри Gitflow
panels-start-feature = Почати функцію
panels-start-hotfix = Почати Hotfix
panels-start-release = Почати випуск

panels-right-click-to-finish-gitflow =
    { $kind ->
        [feature] Клацніть правою кнопкою миші, щоб завершити цю функцію
        [release] Клацніть правою кнопкою миші, щоб завершити цей реліз
       *[hotfix] Клацніть правою кнопкою миші, щоб завершити цей хотфікс
    }

panels-finish = Завершити { $branch }
panels-stop-tracking = Припинити стеження { $pattern }
panels-another-user = Інший користувач
panels-you = Ти
panels-locked-by = Заблоковано { $owner }
panels-unlock = Розблокувати { $file }
panels-force-unlock = Примусово розблокувати
panels-force-unlock-2 = Примусово розблокувати
panels-force-unlock-this-file = Примусово розблокувати цей файл?
panels-remove-the-git-lfs-lock-on = Видалити блокування Git LFS для { $file }?
panels-could-not-verify-git-lfs-locks = Не вдалося перевірити блокування Git LFS.
panels-no-patterns-tracked-yet-right-click = Ще не було відстежено шаблонів. Клацніть правою кнопкою миші на файлі, щоб відстежити його тип за допомогою LFS.
panels-stashes-heading = Відкладені зміни
panels-patches-heading = ПАТЧІ
panels-save-uncommitted-changes-as-a-patch = Зберегти незбережені зміни як латку…
panels-apply-a-patch-file = Застосувати файл латки…
panels-share-a-private-patch = Спільне використання приватного латку…
panels-teams-heading = КОМАНДИ
panels-checking-for-conflicts = Перевірка на конфлікти…
panels-conflict-prevention-is-off-for-this = Для цього сховища вимкнено запобігання конфліктам.
panels-merge-target = Об' єднати ціль { $target }
panels-last-checked = Остання перевірка { $time }
panels-no-conflicts-in-the-committed-changes = Не було конфліктів у перенесених змінах.
panels-potential-conflicts-in-committed-changes-pick = Потенційні конфлікти у змінах, які було передано. Виберіть файл, щоб порівняти обидві підказки.
panels-compare = Порівняти
panels-compare-with = Порівняти { $file } з { $target }
panels-compare-2 = Порівняти { $file }
panels-tags-heading = Теги
panels-add-submodule = Додати підмодул
panels-submodules-heading = Підмодулі
panels-this-submodule-is-in-sync-with = Цей підмодул синхронізовано з вашим сховищем.
panels-this-submodule-is-out-of-sync = Цей підмодуль не синхронізований з вашим репозиторієм.
panels-your-submodule-directory-has-not-been = Ваш каталог підмодулів не було ініціалізовано.
panels-this-submodule-has-a-conflict = У цього підмодуля є конфлікт.
panels-inspect-submodule = Переглянути підмодуль
panels-open-submodule = Відкрити підмодул: { $path }
panels-initialize = Ініціалізувати { $path }
panels-update = Оновити { $path }
panels-delete-this-submodule = Вилучити цей підмодул
panels-remove-2 = Прибрати
panels-remove-local-changes-must-be-committed = Видалити { $path }? Локальні зміни повинні бути зафіксовані, відкладені або збережені в резерв.
panels-remove-this-submodule = Вилучити цей підмодул?
panels-upstream-gone = Upstream відсутній
panels-hide-in-the-graph = Приховати у графіку
panels-show-in-the-graph = Показати на графіку
panels-the-upstream-branch-no-longer-exists = Віддалена гілка { $upstream } більше не існує локально. Завантажте з обрізанням або встановіть нову upstream.
panels-checked-out = Переключено
panels-double-click-to-open-its-worktree = Двічі клацніть, щоб відкрити його робоче дерево
panels-double-click-to-check-out-and = Двічі клацніть, щоб переключитися та зробити fast-forward локальну гілку, якщо вона відстає
panels-double-click-to-checkout = Двічі клацніть, щоб переключитися

panels-hide-all =
    { $what ->
        [local] Приховати всі локальні гілки
        [remote] Приховати всі віддалені
       *[tag] Приховати всі теги
    }

panels-show-all =
    { $what ->
        [local] Показати всі локальні гілки
        [remote] Показати всі віддалені
       *[tag] Показати всі теги
    }

panels-local = Локальні
panels-remote = Віддалені
panels-pull-requests-2 = Запити на злиття
panels-teams = Команди
panels-expand-panel-ctrl-j = Розгорнути панель (Ctrl+J)
panels-focus-section = Сектор фокусу { $section }
panels-restore-sidebar-sections = Відновити розділи бічної панелі
panels-no-matching-files = Не знайдено відповідних файлів.
panels-this-folder-is-empty = Ця тека порожня.
panels-loading-files = Завантаження файлів…
panels-all-changes = Всі зміни
panels-tracked-changes-only = Тільки зміни, що стежили
panels-keep-staged-changes = Зберегти зміни в індексі
panels-untracked-files-only = Лише невідстежувані файли
panels-include-staged-unstaged-and-untracked-files = Включити файли в індексі, файли поза індексом та невідстежені файли.
panels-new-untracked-files-stay-in-the = Нові невідстежені файли залишаються у робочій папці.
panels-stash-changes-and-new-files-while = Зберегти зміни й нові файли в stash, залишивши підготовлені зміни на місці.
panels-leave-tracked-edits-and-the-index = Залишити відстежені зміни і індекс на місці.

panels-a-file-with-staged-and-unstaged =
    { "" }
    Файл з зафіксованими та поза індексовими змінами відображається в обох підрахунках.

panels-discard-summary =
    { $count ->
        [one] Впливає { $count } файл
        [few] Впливає { $count } файли
        [many] Впливає { $count } файлів
       *[other] Впливає { $count } файлів
    }

    В індексі  { $staged }
    Поза індексом  { $unstaged }
    Невідстежувані  { $untracked }{ $overlap }

    Щоб відновити файли, скористайтеся командою «{ app-undo }» або резервною копією відкинутих змін у розділі «Дії».

panels-resolve-the-files-to-keep-the = Розв’ язати файли, щоб зберегти повторно застосовані зміни.
panels-stash-pop-stopped-on-conflicts = Поп сташа зупинено на конфліктах
panels-stash-apply-stopped-on-conflicts = Застосування сташа зупинено на конфліктах
panels-resolve-the-files-on-the-new = Розв’ язати файли на новій гілці.
panels-stash-branch-stopped-on-conflicts = Гілка сташа зупинена на конфліктах
panels-pull-completed-with-autostash-conflicts = Отримати завершено з авто-stash конфліктами
panels-the-upstream-changes-are-on-the = Зміни, внесені початковим розробником, знаходяться у гілці. Розв’ язати локальні зміни, які було повторно застосовано Git.
panels-other-conflicts-remain = Інші конфлікти залишаються
panels-stash-conflicts-resolved = Конфлікти сташа вирішено

panels-recovery-summary =
    { $scope ->
        [stash] Шляхи stash · { $unresolved } нерозв'язані · { $staged } в індексі · { $unstaged } поза індексом
       *[conflict] Шляхи конфлікту · { $unresolved } нерозв'язані · { $staged } в індексі · { $unstaged } поза індексом
    }

panels-retained-stash = Збережений сташ · { $sha }· { $message }
panels-check-stashes-for-the-copy-git = Перевірте Stashes на наявність копії Git після конфлікту.
panels-the-original-stash-is-absent-from = Оригінальний stash відсутній у поточному списку stash.

panels-review-resolved-stash-paths =
    { $count ->
        [one] Перегляньте { $count } розв'язаний шлях та будь-які інші застосовані зміни перед комітом або видаленням stash.
        [few] Перегляньте { $count } розв'язані шляхи та будь-які інші застосовані зміни перед комітом або видаленням stash.
        [many] Перегляньте { $count } розв'язаних шляхів та будь-які інші застосовані зміни перед комітом або видаленням stash.
       *[other] Перегляньте { $count } розв'язаних шляхів та будь-які інші застосовані зміни перед комітом або видаленням stash.
    }

panels-review-stash = Перегляд сташа
panels-dismiss = Відкинути
panels-partially-staged = Частково в індексі
panels-partially-staged-2 = { $path } (Частково в індексі)

panels-partially-staged-this-file-has-staged =
    { "" }
    Частково в індексі · Цей файл має зміни в індексі та поза індексом.

panels-collapse-all = Згорнути всі
panels-expand-all = Розгорнути всі

panels-file-changes-in-working-directory =
    { $count ->
        [one] { $count } зміна файла у робочому каталозі
        [few] { $count } зміни файлів у робочому каталозі
        [many] { $count } змін файлів у робочому каталозі
       *[other] { $count } змін файлів у робочому каталозі
    }

panels-view-changes = Переглянути зміни
panels-back-to-history = Назад до історії
panels-move-to-bottom = Перемістити внизу
panels-move-to-right = Пересунути праворуч
panels-recompose-with-ai = Перекомпонувати з використанням ШІ
panels-sorted-by-path-click-to-sort = Впорядковано за шляхом (клацніть, щоб впорядкувати за станом)
panels-sorted-by-status-click-to-sort = Впорядковано за станом (клацніть, щоб впорядкувати за шляхом)
panels-path = Шлях
panels-tree = Дерево
panels-resolve-the-conflicts-or-abort-the = Вирішіть конфлікти або скасуйте операцію, перш ніж відкидати зміни.
panels-checking-discard = Перевірка змін, які слід відкинути…
panels-review-discard = Переглянути відкидання
panels-discard-all = Відкинути всі
panels-discard-all-changes = Відкинути всі зміни?
panels-cannot-preview-discard = Неможливо переглянути відкидання
panels-check-again = Перевірити ще раз
panels-close = Закрити
panels-pulled-branch = Отримана гілка
panels-stashed-local-changes = Локальні зміни відкладені
panels-current-changes = Поточні зміни
panels-stashed-changes = Відкладені зміни
panels-discard-all-changes-2 = Відкинути всі зміни

panels-file-changes-on-branch =
    { $count ->
        [one] { $count } зміна файла за
        [few] { $count } зміни файлів за
        [many] { $count } змін файлів за
       *[other] { $count } змін файлів за
    }

panels-compose-commits-with-ai = Створення комітів з AI
panels-conflicts-in-progress = Конфлікти в процесі

panels-file-conflicts-were-found =
    { $count ->
        [one] Виявлено { $count } файл із конфліктами
        [few] Знайдено { $count } конфлікти файлів
        [many] Знайдено { $count } конфліктів файлів
       *[other] Знайдено { $count } конфліктів файлів
    }

panels-conflicted-files = Конфліктні файли ({ $count })
panels-mark-all-resolved = Позначити всі як розв’ язані
panels-current = Поточний
panels-incoming = Вхідні
panels-take-current = Прийняти поточну версію ({ $branch })
panels-take-incoming = Прийняти вхідну версію ({ $branch })
panels-open-in-the-merge-tool = Відкрити в інструменті об' єднання
panels-mark-resolved = Позначити як вирішено
panels-filter-changed-files = Фільтрувати змінені файли
panels-clear = Очистити
panels-files-shown-of-total = { $label } ({ $shown } з { $total })
panels-unstaged-files = Файли поза індексом
panels-stage-all-including-hidden = Додайте всі зміни, включаючи файли, приховані фільтром
panels-stage-all = Додати все до індексу
panels-stage-all-changes = Додати все до індексу
panels-no-unstaged-changes = Немає файлів поза індексом
panels-no-unstaged-files-match-the-filter = Немає файлів поза індексом, що відповідають фільтру
panels-working-directory-clean = Робочий каталог очищено
panels-stage-file = Додати файл до індексу
panels-staged-files = Файли в індексі
panels-unstage-all-including-hidden = Видаліть зі індексу всі зміни, включаючи файли, приховані фільтром
panels-unstage-all = Прибрати все з індексу
panels-unstage-all-changes = Прибрати все з індексу
panels-unstage-file = Прибрати файл з індексу
panels-no-staged-files-match-the-filter = Немає файлів в індексі, що відповідають фільтру
panels-commit = Коміт
panels-patch = Патч
panels-stash = Відкласти
panels-amend-previous-commit-option = Змінити попередній коміт
panels-generate-a-commit-message-with-ai = Створити повідомлення про коміт з AI
panels-review-ai-context = Перегляд контексту AI…
panels-could-not-generate-a-commit-message = Не вдалося згенерувати повідомлення про коміт. { $error }
panels-copy-error = Помилка копіювання
panels-ai-settings = Параметри AI
panels-share-your-uncommitted-changes-as-a = Поділіться своїми незафіксованими змінами як файлом .patch, без пушу гілки. Невідстежені файли спочатку потрібно додати в індекс. Будь-хто може застосувати його за допомогою GitCraft або git apply.
panels-stash-title = Назва сташа
panels-name-the-stash-with-ai = Назвати stash з AI
panels-commit-options = Опції коміту
panels-compose-with-ai = Створити з AI
panels-split-your-changes-into-focused-commits = Розділіть свої зміни на сфокусовані коміти за допомогою ШІ
panels-explain-the-working-changes-with-ai = Пояснити зміни, що відбуваються з ШІ
panels-unavailable = Недоступно
panels-git-default-key = Типовий ключ Git
panels-off = Вимкнено
panels-author = Автор · { $author }
panels-this-amend-keeps-as-the-author = Цей amend зберігає { $author } як автора.
panels-signing = Підписано · { $signing }

panels-effective-git-signing-configuration-for-this =
    Конфігурація підпису Git для цього робочого дерева
    { $signing }

panels-reading-git-identity = Читання профіль Git…
panels-push-after-committing = Надіслати після коміту
panels-co-authors = Співавтори:
panels-adds-a-co-authored-by-line = Додає рядок Co-authored-by для кожного співавтора (розділяйте імена комами)
panels-name-email = Назва <email>, …
panels-skip-git-hooks = Пропустити гачки Git
panels-add-a-signed-off-by-trailer = Додати рядок Signed-off-by з вашими даними Git
panels-sign-off-dco = Додати підтвердження походження (DCO, Signed-off-by)
panels-amend-message-only = Тільки змінити повідомлення
panels-staged-unstaged-stay = { $staged } в індексі · { $unstaged } поза індексом залишається
panels-commit-includes-the-staged-changes-unstaged = Коміт включає файли в індексі. Зміни поза індексом та невідстежені файли залишаються у робочій папці.
panels-scope = Область
panels-waiting-for-git = Очікування на Git
panels-no-tracked-changes-for-a-patch = Не відстежувати зміни для патча
panels-save-patch = Зберегти латку
panels-no-changes-in-this-scope = Без змін у цьому обсязі

panels-stash-changes-to-files =
    { $count ->
        [one] Відкласти зміни до { $count } файлу
        [few] Відкласти зміни до { $count } файлів
        [many] Відкласти зміни до { $count } файлів
       *[other] Відкласти зміни до { $count } файлів
    }

panels-resolve-conflicts-to-commit =
    { $count ->
        [one] Розв'язати { $count } конфлікт для коміту
        [few] Розв'язати { $count } конфлікти для коміту
        [many] Розв'язати { $count } конфліктів для коміту
       *[other] Розв'язати { $count } конфліктів для коміту
    }

panels-commit-and-merge = Коміт і Злиття
panels-no-changes-to-commit = Немає змін для перенесення
panels-stage-files-to-commit = Додати файли в індекс для коміту
panels-type-a-message-to-commit = Ввести повідомлення для коміту
panels-amend-previous-commit = Змінити попередній коміт
panels-amend-previous-commit-and-push = Змінити попередній коміт і Надіслати

panels-commit-changes-to-files =
    { $count ->
        [one] Коміт змін для { $count } файлу
        [few] Коміт змін для { $count } файлів
        [many] Коміт змін для { $count } файлів
       *[other] Коміт змін для { $count } файлів
    }

panels-commit-changes-to-files-and-push =
    { $count ->
        [one] Коміт змін для { $count } файлу і Надіслати
        [few] Коміт змін для { $count } файлів і Надіслати
        [many] Коміт змін для { $count } файлів і Надіслати
       *[other] Коміт змін для { $count } файлів і Надіслати
    }

panels-wait-for-the-running-commit-to = Зачекайте, поки виконується коміт завершиться, перш ніж комітити знову.
panels-resolve-and-stage-every-conflicted-file = Вирішіть та додайте в індекс кожен конфліктний файл перед комітом.
panels-amend-a-published-commit = Відредагувати опублікований коміт?
panels-this-commit-is-already-on-its = Цей коміт вже знаходиться на його upstream гілці. Редагування змінює його ID і може вимагати force push.
panels-amend-commit = Виправити коміт
panels-filter-visible-files = Фільтрувати видимі файли
panels-retry-folder-load = Повторити спробу завантаження теки
panels-submodule-at = Підмодул на { $commit }
panels-this-path-contains-bytes-outside-utf = Цей шлях містить байти поза UTF-8 і не може бути відкритий.
panels-loading-commit = Завантаження коміту…
panels-commit-label = Коміт:
panels-copy-commit-sha = Копіювати sha коміту
panels-close-esc = Закрити (Esc)
panels-explain-this-commit-with-ai = Пояснити цей коміт за допомогою ШІ
panels-verified-signature = Перевірена підпис
panels-bad-signature = Неправильний підпис
panels-valid-signature-unknown-trust = Валідна підпис, невірена довіра
panels-expired-signature = Застарілий підпис
panels-signature-key-expired = Застарів ключ підпису
panels-signature-key-revoked = Ключ підпису відкликано
panels-signature-could-not-be-checked = Не вдалося перевірити підпис
panels-authored-date = Автор { $date }
panels-based-on = На основі
panels-parent = Батьківська
panels-more-parents = +{ $count } більше
panels-compare-with-2 = Порівняти з
panels-parent-2 = Батьківський { $number } · { $sha }
panels-delete-reviewed-stash = Видалити переглянутий stash
panels-delete-the-saved-copy-after-reviewing = Вилучати збережену копію після перегляду її файлів
panels-resolve-the-conflicts-first = Спочатку розв’ язати конфлікти
panels-modified-count = { $count } змінено
panels-added-count = + { $count } додано
panels-deleted-count = − { $count } видалено
panels-files = Файли
panels-include-unchanged-files = Включити незмінені файли
panels-browse-every-file-in-this-commit = Переглянути кожен файл у цьому коміті, включаючи файли, які він не змінював
panels-loading-files-2 = Завантаження файлів…
panels-no-file-changes-to-show = Немає змін у файлах для показу.
panels-the-stash-or-conflict-state-changed = Змінилися стан stash або конфлікту. Перегляньте їх ще раз перед видаленням.
panels-delete-the-saved-stash-after-reviewing = Видалити збережений stash { $sha } ({ $message }) після перегляду застосованих файлів?
panels-delete-reviewed-stash-2 = Видалити переглянутий stash?
panels-delete-stash = Видалити stash
panels-resolve-the-current-conflicts-before-deleting = Вирішити поточні конфлікти перед видаленням збереженого stash.
panels-compare-with-upstream = Порівняти з upstream
panels-viewing-diff-between-a-commit-and = Перегляд різниці між комітом та WIP
panels-combined-changes = Об'єднані зміни
panels-viewing-diff-between-2-commits = Перегляд diff між 2 комітами
panels-close-comparison-esc = Закрити порівняння (Esc)
panels-from = Від
panels-to = До
panels-working-directory = Робочий каталог
panels-copy = Копія { $sha }
panels-the-upstream-is-a-local-branch = Вихідна гілка є локальною.
panels-comparison-uses-a-snapshot-of-fetch = Порівняння використовує знімок { $remote }. Статус завантаження, коли було запрошено: { $status }
panels-swap-endpoints = Замінити кінцеві точки

panels-files-changed =
    { $count ->
        [one] { $count } файл змінено
        [few] { $count } файли змінено
        [many] { $count } файлів змінено
       *[other] { $count } файлів змінено
    }

panels-clear-selection-esc = Спорожнити вибране (Esc)
panels-selected-commit-actions = Дії обраного коміту
panels-interactive-rebase = Інтерактивний Rebase

panels-drop-commits =
    { $count ->
        [one] Видалити { $count } коміт
        [few] Видалити { $count } коміти
        [many] Видалити { $count } комітів
       *[other] Видалити { $count } комітів
    }

panels-commits-selected =
    { $count ->
        [one] Обрано { $count } коміт
        [few] Обрано { $count } коміти
        [many] Обрано { $count } комітів
       *[other] Обрано { $count } комітів
    }

panels-select-consecutive-commits-to-see-their = Виберіть послідовні коміти для перегляду їхніх спільних змін.
panels-commit-summary = Зведення коміту
panels-description = Опис
panels-no-spelling-suggestions = Без пропозицій щодо правопису
