panels-ai-notes = Записки МП ({ $count })
panels-local-branches = Локальные ветки
panels-remotes = Удалённые репозитории
panels-worktrees = Рабочие деревья
panels-stashes = Отложенные изменения
panels-patches = Патчи
panels-pull-requests = Запросы на слияние
panels-issues = Задачи
panels-teams-and-conflict-prevention = Группы и предотвращение конфликтов
panels-tags = Теги
panels-submodules = Подмодули
panels-sidebar-sections = Разделы на боковой панели
panels-choose-which-sections-appear-and-set = Выберите, какие разделы будут отображаться, и установите их порядок. Активные предупреждения могут вернуть раздел.

panels-move-section =
    { $direction ->
        [up] Переместить { $section } вверх
       *[down] Сдвинуть { $section } вниз
    }

panels-reset-to-default = Сбросить на значения по умолчанию
panels-done = Сделано
panels-collapse-panel-ctrl-j = Свернуть панель (Ctrl+J)
panels-agents = Агенты
panels-list = Список
panels-loading = Загрузка…
panels-viewing = Просмотр
panels-customize-sidebar-sections = Настройка разделов боковой панели
panels-filter-ctrl-alt-f = Фильтр (Ctrl + Alt + f)
panels-clean-up-local-branches = Очистить локальные ветки
panels-local-heading = Локальные
panels-add-a-remote = Добавить удаленный
panels-remote-heading = Удалённые
panels-fetch = Загрузить { $remote }
panels-remote-details-for = Удаленные детали для { $remote }
panels-open-remote = Открыть удаленный репозиторий: { $remote }
panels-hide-all-remote-branches = Скрыть все { $remote } филиал
panels-show-all-remote-branches = Показать все { $remote } филиал
panels-remove = Исключить { $remote }
panels-add-a-new-worktree = Добавить новое рабочее дерево
panels-worktrees-heading = Рабочие деревья
panels-main-worktree = Рабочее дерево main
panels-open-worktree = Открыть рабочее дерево
panels-lock-worktree = Заблокировать рабочее дерево
panels-unlock-worktree = Разблокировать рабочее дерево
panels-remove-worktree = Удалить рабочее дерево
panels-remove-worktree-and-delete-branch = Удалить рабочее дерево и удалить ветку…
panels-gitflow-settings = Настройки Gitflow
panels-start-feature = Запустить фичу
panels-start-hotfix = Запустить хотфикс
panels-start-release = Начать выпуск

panels-right-click-to-finish-gitflow =
    { $kind ->
        [feature] Щелкните правой кнопкой мыши, чтобы завершить эту фичу
        [release] Щелкните правой кнопкой мыши, чтобы завершить этот релиз
       *[hotfix] Щелкните правой кнопкой мыши, чтобы завершить этот хотфикс
    }

panels-finish = Финиш { $branch }
panels-stop-tracking = Прекратить отслеживание { $pattern }
panels-another-user = Другой пользователь
panels-you = Ты
panels-locked-by = Заблокировано { $owner }
panels-unlock = Разблокировать { $file }
panels-force-unlock = Принудительно разблокировать
panels-force-unlock-2 = Принудительно разблокировать
panels-force-unlock-this-file = Принудительно разблокировать этот файл?
panels-remove-the-git-lfs-lock-on = Удалить блокировку Git LFS для { $file }?
panels-could-not-verify-git-lfs-locks = Не удалось проверить блокировки Git LFS.
panels-no-patterns-tracked-yet-right-click = Еще нет отслеживаемых шаблонов. Щелкните правой кнопкой мыши файл, чтобы отслеживать его тип с помощью LFS.
panels-stashes-heading = Отложенные изменения
panels-patches-heading = ПАТЧИ
panels-save-uncommitted-changes-as-a-patch = Сохранение нефиксированных изменений в виде заплатки…
panels-apply-a-patch-file = Применение файла патча…
panels-share-a-private-patch = Совместное использование частного патча…
panels-teams-heading = КОМАНДЫ
panels-checking-for-conflicts = Проверка конфликтов…
panels-conflict-prevention-is-off-for-this = Предотвращение конфликтов для этого хранилища отключено.
panels-merge-target = Слияние в цель { $target }
panels-last-checked = Последняя проверка { $time }
panels-no-conflicts-in-the-committed-changes = Отсутствие конфликтов в фиксированных изменениях.
panels-potential-conflicts-in-committed-changes-pick = Потенциальные конфликты в фиксированных изменениях. Выберите файл для сравнения обоих подсказок.
panels-compare = Сравнить
panels-compare-with = Сравнить { $file } с { $target }
panels-compare-2 = Сравнить { $file }
panels-tags-heading = Теги
panels-add-submodule = Добавить подмодул
panels-submodules-heading = Подмодули
panels-this-submodule-is-in-sync-with = Этот подмодуль синхронизирован с вашим репозиторием.
panels-this-submodule-is-out-of-sync = Этот подмодуль не синхронизирован с вашим репозиторием.
panels-your-submodule-directory-has-not-been = Ваш каталог подмодулей не инициализован.
panels-this-submodule-has-a-conflict = Этот подмодул имеет конфликт.
panels-inspect-submodule = Просмотреть подмодуль
panels-open-submodule = Открыть подмодул: { $path }
panels-initialize = Инициализировать { $path }
panels-update = Обновление { $path }
panels-delete-this-submodule = Удалить этот подмодуль
panels-remove-2 = Убрать
panels-remove-local-changes-must-be-committed = Удалить { $path }? Локальные изменения должны быть закоммичены, отложены или сохранены в резервную копию.
panels-remove-this-submodule = Удалить этот подмодул?
panels-upstream-gone = Upstream отсутствует
panels-hide-in-the-graph = Скрыть в графике
panels-show-in-the-graph = Показать в графике
panels-the-upstream-branch-no-longer-exists = Удаленная ветка { $upstream } больше не существует локально. Загрузите с обрезкой или установите новую upstream.
panels-checked-out = Выбрано
panels-double-click-to-open-its-worktree = Дважды щелкните, чтобы открыть его рабочее дерево
panels-double-click-to-check-out-and = Двойной щелчок для извлечения и быстрого продвижения вперед локального ответвления, если оно отстает
panels-double-click-to-checkout = Дважды щёлкните для переключения

panels-hide-all =
    { $what ->
        [local] Скрыть все локальные ответвления
        [remote] Скрыть все удаленные устройства
       *[tag] Скрыть все теги
    }

panels-show-all =
    { $what ->
        [local] Показать все локальные ветки
        [remote] Показать все удаленные репозитории
       *[tag] Показать все теги
    }

panels-local = Локальные
panels-remote = Удалённые
panels-pull-requests-2 = Запросы на слияние
panels-teams = Команды
panels-expand-panel-ctrl-j = Развернуть панель (Ctrl+J)
panels-focus-section = Фокус { $section } раздел
panels-restore-sidebar-sections = Восстановление разделов боковой панели
panels-no-matching-files = Нет соответствующих файлов.
panels-this-folder-is-empty = Эта папка пуста.
panels-loading-files = Загрузка файлов…
panels-all-changes = Все изменения
panels-tracked-changes-only = Только отслеживаемые изменения
panels-keep-staged-changes = Сохранить изменения в индексе
panels-untracked-files-only = Только неотслеживаемые файлы
panels-include-staged-unstaged-and-untracked-files = Включить файлы в индексе, файлы вне индекса и неотслеживаемые файлы.
panels-new-untracked-files-stay-in-the = Новые неотслеживаемые файлы остаются в рабочей папке.
panels-stash-changes-and-new-files-while = Отложить изменения и новые файлы, оставляя изменения в индексе на месте.
panels-leave-tracked-edits-and-the-index = Оставить отслеживаемые изменения и индекс на месте.

panels-a-file-with-staged-and-unstaged =
    { "" }
    Файл с изменениями в индексе и вне индекса отображается в обоих подсчетах.

panels-discard-summary =
    { $count ->
        [one] Затронулся { $count } файл
        [few] Затронулись { $count } файла
        [many] Затронулись { $count } файлов
       *[other] Затронулись { $count } файлов
    }

    В индексе  { $staged }
    Вне индекса  { $unstaged }
    Неотслеживаемые  { $untracked }{ $overlap }

    Используйте Undo или отмену резервной копии в Действиях для восстановления файлов.

panels-resolve-the-files-to-keep-the = Разрешите файлы, чтобы сохранить примененные изменения.
panels-stash-pop-stopped-on-conflicts = Отложить прервано из-за конфликтов
panels-stash-apply-stopped-on-conflicts = Применить отложенные изменения прервано из-за конфликтов
panels-resolve-the-files-on-the-new = Разрешите файлы в новом ответвлении.
panels-stash-branch-stopped-on-conflicts = Ветка отложенных изменений прервана из-за конфликтов
panels-pull-completed-with-autostash-conflicts = Получено с автоотложенными конфликтами
panels-the-upstream-changes-are-on-the = Измененные веткой upstream. Разрешите локальные изменения, примененные Git.
panels-other-conflicts-remain = Другие конфликты сохраняются
panels-stash-conflicts-resolved = Конфликты в отложенных изменениях решены

panels-recovery-summary =
    { $scope ->
        [stash] Пути отложенных изменений · { $unresolved } неразрешенные · { $staged } в индексе · { $unstaged } вне индекса
       *[conflict] Пути конфликтов · { $unresolved } неразрешенные · { $staged } в индексе · { $unstaged } вне индекса
    }

panels-retained-stash = Сохраненный отложенный коммит · { $sha }· { $message }
panels-check-stashes-for-the-copy-git = Проверьте Отложенные изменения на наличие копии Git, сохраненной после конфликта.
panels-the-original-stash-is-absent-from = Оригинальный отложенный коммит отсутствует в текущем списке отложенных изменений.

panels-review-resolved-stash-paths =
    { $count ->
        [one] Просмотрите { $count } разрешенный путь и любые другие примененные изменения перед коммитом или удалением stash.
        [few] Просмотрите { $count } разрешенных пути и любые другие примененные изменения перед коммитом или удалением stash.
        [many] Просмотрите { $count } разрешенных путей и любые другие примененные изменения перед коммитом или удалением stash.
       *[other] Просмотрите { $count } разрешенных путей и любые другие примененные изменения перед коммитом или удалением stash.
    }

panels-review-stash = Просмотреть отложенные изменения
panels-dismiss = Закрыть
panels-partially-staged = Частично в индексе
panels-partially-staged-2 = { $path } (Частично в индексе)

panels-partially-staged-this-file-has-staged =
    { "" }
    Частично в индексе · Этот файл имеет изменения в индексе и вне индекса.

panels-collapse-all = Сжать все
panels-expand-all = Развернуть все

panels-file-changes-in-working-directory =
    { $count ->
        [one] { $count } изменение файла в рабочей директории
        [few] { $count } изменения файлов в рабочем каталоге
        [many] { $count } изменений файлов в рабочем каталоге
       *[other] { $count } изменений файлов в рабочей директории
    }

panels-view-changes = Просмотр изменений
panels-back-to-history = Назад к истории
panels-move-to-bottom = Переместить вниз
panels-move-to-right = Перейти вправо
panels-recompose-with-ai = Рекомпоновать с помощью ИИ
panels-sorted-by-path-click-to-sort = Сортировка по пути (щёлкните, чтобы отсортировать по состоянию)
panels-sorted-by-status-click-to-sort = Сортировка по состоянию (щелкните, чтобы отсортировать по пути)
panels-path = Путь
panels-tree = Дерево
panels-resolve-the-conflicts-or-abort-the = Разрешите конфликты или прервите операцию, прежде чем отбрасывать изменения.
panels-checking-discard = Проверка изменений для отбрасывания…
panels-review-discard = Отклонить обзор
panels-discard-all = Отбросить все
panels-discard-all-changes = Отбросить все изменения?
panels-cannot-preview-discard = Не удается просмотреть отбрасывание
panels-check-again = Проверить снова
panels-close = Закрыть
panels-pulled-branch = Полученная ветка
panels-stashed-local-changes = Локальные изменения отложены
panels-current-changes = Текущие изменения
panels-stashed-changes = Отложенные изменения
panels-discard-all-changes-2 = Отбросить все изменения

panels-file-changes-on-branch =
    { $count ->
        [one] { $count } изменение файла на
        [few] { $count } изменения файла на
        [many] { $count } изменений файлов
       *[other] { $count } изменений файлов
    }

panels-compose-commits-with-ai = Создавать коммиты с помощью ИИ
panels-conflicts-in-progress = Конфликты в процессе

panels-file-conflicts-were-found =
    { $count ->
        [one] Обнаружен { $count } файл с конфликтами
        [few] { $count } конфликта файлов обнаружены
        [many] { $count } конфликтов файлов обнаружено
       *[other] { $count } конфликтов файлов обнаружено
    }

panels-conflicted-files = Конфликтные файлы ({ $count })
panels-mark-all-resolved = Отметить все как разрешенные
panels-current = Текущий
panels-incoming = Входящие
panels-take-current = Принять текущую версию ({ $branch })
panels-take-incoming = Принять входящую версию ({ $branch })
panels-open-in-the-merge-tool = Открыть в инструменте слияния
panels-mark-resolved = Отметить как решенное
panels-filter-changed-files = Фильтр измененных файлов
panels-clear = Очистить
panels-files-shown-of-total = { $label } ({ $shown } из { $total })
panels-unstaged-files = Файлы вне индекса
panels-stage-all-including-hidden = Добавить все изменения, включая файлы, скрытые фильтром
panels-stage-all = Добавить всё в индекс
panels-stage-all-changes = Добавить всё в индекс
panels-no-unstaged-changes = Нет изменений вне индекса
panels-no-unstaged-files-match-the-filter = Нет файлов вне индекса, соответствующих фильтру
panels-working-directory-clean = Рабочий каталог чистый
panels-stage-file = Добавить файл в индекс
panels-staged-files = Файлы в индексе
panels-unstage-all-including-hidden = Отменить индексацию всех изменений, включая файлы, скрытые фильтром
panels-unstage-all = Убрать всё из индекса
panels-unstage-all-changes = Убрать всё из индекса
panels-unstage-file = Убрать файл из индекса
panels-no-staged-files-match-the-filter = Нет файлов в индексе, соответствующих фильтру
panels-commit = Коммит
panels-patch = Патч
panels-stash = Отложить
panels-amend-previous-commit-option = Изменить предыдущую фиксацию
panels-generate-a-commit-message-with-ai = Создание сообщения фиксации с помощью AI
panels-review-ai-context = Обзор контекста ИИ…
panels-could-not-generate-a-commit-message = Не удалось сгенерировать сообщение коммита. { $error }
panels-copy-error = Ошибка копирования
panels-ai-settings = Настройки AI
panels-share-your-uncommitted-changes-as-a = Поделитесь своими незафиксированными изменениями в виде файла .patch, без отправки ветки. Неотслеживаемые файлы должны быть сначала проиндексированы. Любой может применить их с помощью GitCraft или git apply.
panels-stash-title = Название отложенных изменений
panels-name-the-stash-with-ai = Назвать отложенные изменения с помощью ИИ
panels-commit-options = Опции коммита
panels-compose-with-ai = Компоновать с помощью ИИ
panels-split-your-changes-into-focused-commits = Разделите свои изменения на целенаправленные фиксации с помощью искусственного интеллекта
panels-explain-the-working-changes-with-ai = Объясните изменения в работе с ИИ
panels-unavailable = Недоступно
panels-git-default-key = Ключ по умолчанию Git
panels-off = Выкл
panels-author = Автор · { $author }
panels-this-amend-keeps-as-the-author = Этот amend сохраняет { $author } в качестве автора.
panels-signing = Подпись · { $signing }

panels-effective-git-signing-configuration-for-this =
    Конфигурация подписи Git для этого рабочего дерева
    { $signing }

panels-reading-git-identity = Просмотр Git-идентификатора…
panels-push-after-committing = Отправить после коммита
panels-co-authors = Соавторы:
panels-adds-a-co-authored-by-line = Добавляет строку Co-authored-by для каждого соавтора (разделяйте имена запятыми)
panels-name-email = Имя <email>, …
panels-skip-git-hooks = Пропустить Git-чхук
panels-add-a-signed-off-by-trailer = Добавить трейлер Signed-off-by с использованием вашего удостоверения Git
panels-sign-off-dco = Добавить подтверждение происхождения (DCO, Signed-off-by)
panels-amend-message-only = Только сообщение изменения
panels-staged-unstaged-stay = { $staged } в индексе · { $unstaged } вне индекса остаются
panels-commit-includes-the-staged-changes-unstaged = Коммит включает измененные файлы в индексе. Изменения вне индекса и неотслеживаемые файлы остаются в рабочей папке.
panels-scope = Сфера охвата
panels-waiting-for-git = Ожидание Git
panels-no-tracked-changes-for-a-patch = Отсутствие отслеживаемых изменений для заплатки
panels-save-patch = Сохранить патч
panels-no-changes-in-this-scope = Без изменений в этой области

panels-stash-changes-to-files =
    { $count ->
        [one] Отложить изменения в { $count } файл
        [few] Отложить изменения в { $count } файла
        [many] Отложить изменения в { $count } файлов
       *[other] Отложить изменения в { $count } файлов
    }

panels-resolve-conflicts-to-commit =
    { $count ->
        [one] Разрешить { $count } конфликт для коммита
        [few] Разрешить { $count } конфликта для коммита
        [many] Разрешить { $count } конфликтов для коммита
       *[other] Разрешить { $count } конфликтов для коммита
    }

panels-commit-and-merge = Коммит и Слияние
panels-no-changes-to-commit = Нет изменений для фиксации
panels-stage-files-to-commit = Добавить файлы в индекс для коммита
panels-type-a-message-to-commit = Введите сообщение для фиксации
panels-amend-previous-commit = Изменить предыдущую фиксацию
panels-amend-previous-commit-and-push = Изменить предыдущий коммит и Отправить

panels-commit-changes-to-files =
    { $count ->
        [one] Зафиксировать изменения в { $count } файле
        [few] Зафиксировать изменения в { $count } файлах
        [many] Зафиксировать изменения в { $count } файлах
       *[other] Зафиксировать изменения в { $count } файлах
    }

panels-commit-changes-to-files-and-push =
    { $count ->
        [one] Коммит изменений в { $count } файл и Отправить
        [few] Коммит изменений в { $count } файлах и Отправить
        [many] Коммит изменений в { $count } файлах и Отправить
       *[other] Коммит изменений в { $count } файлах и Отправить
    }

panels-wait-for-the-running-commit-to = Дождитесь завершения выполняемой фиксации, прежде чем снова фиксировать.
panels-resolve-and-stage-every-conflicted-file = Разрешите и добавьте в индекс все конфликтующие файлы перед коммитом.
panels-amend-a-published-commit = Изменить опубликованную фиксацию?
panels-this-commit-is-already-on-its = Этот коммит уже находится на своей удаленной ветке. Изменение его может изменить его ID и потребовать принудительного пуша.
panels-amend-commit = Исправить коммит
panels-filter-visible-files = Фильтр видимых файлов
panels-retry-folder-load = Повторить загрузку папки
panels-submodule-at = Подмодулем на { $commit }
panels-this-path-contains-bytes-outside-utf = Этот путь содержит байт, не соответствующий UTF-8, и его нельзя открыть.
panels-loading-commit = Загрузка коммита…
panels-commit-label = Коммит:
panels-copy-commit-sha = Копировать фиксацию sha
panels-close-esc = Закрыть (Esc)
panels-explain-this-commit-with-ai = Объяснить этот коммит с помощью AI
panels-verified-signature = Проверенная подпись
panels-bad-signature = Неверная подпись
panels-valid-signature-unknown-trust = Действительная подпись, неизвестное доверие
panels-expired-signature = Срок действия подписи истек
panels-signature-key-expired = Срок действия ключа подписи истек
panels-signature-key-revoked = Ключ подписи аннулирован
panels-signature-could-not-be-checked = Подпись не может быть проверена
panels-authored-date = автор { $date }
panels-based-on = На основе
panels-parent = Родители
panels-more-parents = +{ $count } больше
panels-compare-with-2 = Сравнить с
panels-parent-2 = Родитель { $number } · { $sha }
panels-delete-reviewed-stash = Удалить просмотренный stash
panels-delete-the-saved-copy-after-reviewing = Удаление сохраненной копии после просмотра ее файлов
panels-resolve-the-conflicts-first = Сначала разрешите конфликты
panels-modified-count = { $count } измененных
panels-added-count = + { $count } добавлено
panels-deleted-count = − { $count } удалено
panels-files = Файлы
panels-include-unchanged-files = Включить неизмененные файлы
panels-browse-every-file-in-this-commit = Просмотреть каждый файл в этом коммите, включая файлы, которые он не изменял
panels-loading-files-2 = Загрузка файлов…
panels-no-file-changes-to-show = Нет изменений в файлах для показа.
panels-the-stash-or-conflict-state-changed = Изменилось состояние отложенных изменений (stash) или конфликт. Проверьте еще раз перед удалением.
panels-delete-the-saved-stash-after-reviewing = Удалить сохраненный stash { $sha } ({ $message }) после просмотра повторно примененных файлов?
panels-delete-reviewed-stash-2 = Удалить просмотренный stash?
panels-delete-stash = Удалить stash
panels-resolve-the-current-conflicts-before-deleting = Разрешите текущие конфликты перед удалением сохраненного stash.
panels-compare-with-upstream = Сравнить с upstream
panels-viewing-diff-between-a-commit-and = Просмотр различий между фиксацией и WIP
panels-combined-changes = Объединенные изменения
panels-viewing-diff-between-2-commits = Просмотр diff между 2 коммитами
panels-close-comparison-esc = Точное сравнение (Esc)
panels-from = От
panels-to = До
panels-working-directory = Рабочий каталог
panels-copy = Копия { $sha }
panels-the-upstream-is-a-local-branch = Вверх по течению является местным филиалом.
panels-comparison-uses-a-snapshot-of-fetch = Сравнение использует снимок { $remote }. Статус загрузки при запросе: { $status }
panels-swap-endpoints = Переключить конечные точки

panels-files-changed =
    { $count ->
        [one] { $count } файл изменен
        [few] { $count } файла изменены
        [many] { $count } файлов изменено
       *[other] { $count } файлов изменено
    }

panels-clear-selection-esc = Очистить выделение (Esc)
panels-selected-commit-actions = Выбранные действия фиксации
panels-interactive-rebase = Интерактивный Rebase

panels-drop-commits =
    { $count ->
        [one] Удалить { $count } коммит
        [few] Удалить { $count } коммита
        [many] Удалить { $count } коммитов
       *[other] Удалить { $count } коммитов
    }

panels-commits-selected =
    { $count ->
        [one] Выбран { $count } коммит
        [few] Выбрано { $count } коммита
        [many] Выбрано { $count } коммитов
       *[other] Выбрано { $count } коммитов
    }

panels-select-consecutive-commits-to-see-their = Выберите последовательные фиксации, чтобы увидеть их совокупные изменения.
panels-commit-summary = Сводка коммитов
panels-description = Описание
panels-no-spelling-suggestions = Нет предложений по правописанию
