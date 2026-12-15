commands-select-a-commit-before-creating-a = Выберите коммит перед созданием тега.
commands-git-signs-all-tags = Git подписывает все метки
commands-git-signs-annotated-tags = Git подписывает аннотированные теги
commands-git-tag-signing-is-off = Подписание тегов Git отключено
commands-gits-default-key = Ключ Git по умолчанию

commands-commit-signing-on-open =
    Коммит { $sha }
    { $summary }

    Подписаться на открытое · { $signing }

commands-the-local-branch-is-no-longer = Местный филиал { $name } больше не доступен.
commands-has-no-upstream-branch-configured = { $name } не имеет настроенной upstream ветки.
commands-the-upstream-is-missing-locally-fetch = Upstream { $upstream } отсутствует локально. Загрузите из удаленного репозитория или обновите upstream ветки.
commands-unresolved-gitlink-conflict = Неразрешенный конфликт gitlink
commands-no-checkout = Отмена проверки
commands-checkout-has-local-changes = В рабочей копии есть локальные изменения
commands-checkout-is-clean = Проверка чиста
commands-checkout-status-unavailable = Статус проверки недоступен

commands-path-configured-url-recorded-in-parent =
    Путь { $file }
    Настроенный URL { $url }

    Записано в родительском HEAD { $recorded }
    В индексе родительской ветки { $staged }
    Выбрано { $checked_out }
    { $status }

commands-submodule-details = Подробности подмодуля
commands-leave-empty-to-inspect-only = Оставьте пустым только для проверки
commands-new-remote-url = Новый удаленный URL
commands-close = Закрыть
commands-review-url-change = Просмотр изменения URL
commands-git-will-also-synchronize-the-remote = Git также синхронизирует удаленный URL для этого зарегистрированного подмодуля.
commands-git-will-use-the-new-url = Git будет использовать новый URL при следующей инициализации этого подмодуля.

commands-gitmodules-submodule-url-current-new-the =
    { "." }gitmodules · submodule.{ $name }.url

    Текущая
    { $url }

    Новая
    { $new_url }

    { $sync }
    Записанная ревизия и рабочие файлы остаются без изменений.

commands-review-submodule-url-change = Изменение URL подмодуля для запроса на слияние
commands-update-url = Обновить URL
commands-copied-to-clipboard = Скопировано в буфер обмена

commands-name-already-exists =
    { $kind ->
        [branch] Ветка { $name } уже существует.
       *[tag] Тег { $name } уже существует.
    }

commands-create-branch-2 = Создать ветку
commands-create-branch-here = Создать ветку здесь
commands-branch-name = Имя ветки
commands-create-annotated-tag = Создать аннотированный тег
commands-create-tag-2 = Создать метку
commands-reading-the-target-commit-and-tag = Чтение параметров подписания целевых фиксаций и тегов…
commands-annotation-message = Сообщение аннотации
commands-annotation-message-optional = Сообщение с аннотацией (факультативно)
commands-tag-name = Имя тега
commands-enter-an-annotation-message = Введите сообщение аннотации.
commands-new-branch-name = Новое имя филиала
commands-rename = Переименование { $name }
commands-rename-2 = Переименовать
commands-create-branch-from-stash = Создать ветку из stash
commands-stash-changes-and-keep-staged = Отложить изменения, сохранив изменения в индексе
commands-stash-untracked-files-only-2 = Отложить только неотслеживаемые файлы
commands-stash-changes = Отложить изменения
commands-stash-title-optional = Заголовок stash (необязательно)
commands-set-an-upstream-branch-before-pulling = Установить ветку вверх по течению перед вытягиванием.
commands-choose-the-remote-branch-this-local = Выберите удаленную ветку, откуда локальная ветка должна получить изменения.
commands-choose-upstream = Выбрать upstream
commands-set-an-upstream-branch = Установить удаленную ветку?
commands-compare-with-upstream = Сравнить с upstream
commands-reading-the-local-and-upstream-branch = Чтение локальных и восходящих подсказок ответвления…
commands-fetch-a-remote-to-list-its = Загрузить удаленный репозиторий для просмотра веток
commands-stop-tracking = Прекратить отслеживание
commands-remote-branch-2 = Удаленный филиал
commands-choose-an-upstream-for = Выберите источник для { $branch }.
commands-authors = Авторы
commands-name-or-email-one-per-line = Имя или адрес электронной почты, по одному на строку
commands-committer-date-from-utc = Дата фиксации с (UTC)
commands-committer-date-through-utc = Дата коммита (UTC)
commands-file-or-folder-path = Путь к файлу или папке
commands-changes-containing = Изменения, содержащие
commands-added-or-removed-lines-matching-a = Добавлены или удалены строки, соответствующие регулярному выражению
commands-added-or-removed-text = Добавленный или удаленный текст
commands-content-search = Поиск по содержанию
commands-filter-commit-history = Фильтр истории фиксаций
commands-search-the-selected-branches-across-their = Поиск выбранных ответвлений по всей их истории. Введите одного автора в строке, чтобы найти соответствие любому из них.
commands-save-filter = Сохранить фильтр…
commands-enter-at-least-one-history-filter = Перед сохранением введите хотя бы один фильтр истории.
commands-saved-filters = Сохраненные фильтры…
commands-apply-filters = Применить фильтры
commands-filter-name = Имя фильтра
commands-save-and-apply = Сохранить и применить
commands-save-history-filter = Сохранить фильтр истории
commands-enter-a-filter-name-of-1 = Введите имя фильтра от 1 до 80 символов.
commands-that-name-already-exists-choose-another = Это имя уже существует. Выберите другое имя или удалите сохраненный фильтр.
commands-saved-filter = Сохранённый фильтр
commands-filters-are-saved-for-this-repository = Фильтры сохранены для этого репозитория.
commands-saved-history-filters = Сохраненные фильтры истории
commands-delete-saved-filter = Удалить сохраненный фильтр
commands-apply-filter = Применить фильтр
commands-remote-details = Удаленные детали · { $name }
commands-reading-remote-destinations = Чтение удаленных репозиториев…
commands-fetch = Загрузить
commands-tracking-branches = Отслеживание веток
commands-no-local-branches-track-this-remote = Никакие локальные филиалы не отслеживают это удаленное местоположение.
commands-current = Текущий
commands-tracks = треки
commands-missing-locally = Отсутствует локально
commands-edit-remote = Изменить удаленное
commands-fetch-url = URL загрузки
commands-name = Имя
commands-push-url = URL-адрес push
commands-use-gits-configured-default = Использовать настроенные по умолчанию параметры Git
commands-save = Сохранить
commands-enter-a-fetch-url = Введите URL загрузки
commands-remove = Удалить { $name }?
commands-remove-2 = Убрать
commands-the-remote-and-its-remote-tracking = Удаленная версия и её ответвления удаленного отслеживания удаляются из этого хранилища. На сервере ничего не меняется.
commands-create-a-new-branch-from = Создать новую ветку из { $start }
commands-create-this-as-a-new-branch = Создать это как новое ответвление из вынесенной фиксации
commands-folder-for-the-worktree = Папка для рабочего дерева
commands-branch = Ветка
commands-existing-branch-or-a-new-branch = существующее ответвление или новое имя ответвления
commands-a-worktree-is-a-second-working = Рабочее дерево — это вторая рабочая папка для того же репозитория с собственной извлеченной веткой.
commands-create-worktree = Создать рабочее дерево
commands-checking-the-folder-and-branch = Проверка папки и ответвления…
commands-worktree-already-exists = Рабочее дерево уже существует
commands-edit-details = Изменить детали
commands-open-worktree = Открыть рабочее дерево
commands-lock = Блокировка
commands-lock-worktree = Заблокировать рабочее дерево
commands-message-optional = Сообщение (необязательно):
commands-checking-the-folder-and-its-git = Проверка папки и ее состояния в Git…
commands-review-worktree-removal = Просмотреть удаление рабочего дерева
commands-could-not-check-worktree = Не удалось проверить рабочее дерево

commands-this-worktree-is-locked-unlock-it =
    Это рабочее дерево заблокировано. Разблокируйте его из меню Рабочие деревья перед удалением.

    { $path }

commands-worktree-is-locked = Рабочее дерево заблокировано

commands-the-worktree-folder-is-missing-only =
    Отсутствует папка worktree. Будет удалена только её устаревшая регистрация.

    { $path }

commands-the-git-link-is-missing-the =
    Отсутствует Git-ссылка. Папка и ее файлы будут сохранены.

    { $path }

commands-unresolved-conflicts = { " " }· Неразрешенные конфликты

commands-staged-unstaged-untracked-deleting-these-changes =
    В индексе { $staged } · Вне индекса { $unstaged } · Неотслеживаемые { $untracked }{ $conflicts }

    Удаление этих изменений требует отдельного подтверждения Force Remove.

commands-no-staged-unstaged-or-untracked-changes = Нет изменений в индексе, вне индекса или не отслеживаемые изменения. Папка и её файлы, включая игнорируемые файлы, будут удалены.
commands-remove-registration = Удалить регистрацию
commands-remove-worktree = Удалить рабочее дерево
commands-remove-worktree-2 = Удалить рабочее дерево?

commands-the-branch-will-be-kept =
    { $intro }

    Ветка будет сохранена

commands-also-delete-the-branch = Также удалить ветку { $branch }
commands-also-delete-from-the-remote = Также исключить { $upstream } из удаленного
commands-save-or-discard-open-editor-changes = Сохраните или отбросьте изменения в открытом редакторе в worktree перед его удалением.

commands-local-branch-will-also-be-deleted =
    { "" }

    Местный филиал { $branch } также будет исключен.

commands-remote-branch-will-also-be-deleted = { " " }Удалён также удалённый удалённый бранч { $remote_branch }.

commands-this-worktree-has-local-changes-force =
    В этом worktree есть локальные изменения. Принудительное удаление навсегда удалит папку и все файлы по пути:

    { $path }

    Потеряны изменения в индексе, изменения вне индекса, не отслеживаемые файлы и игнорируемые файлы в этой папке. Зафиксируйте или сделайте резервную копию всего, что хотите сохранить, прежде чем продолжить.{ $branches }

commands-force-remove = Принудительное удаление
commands-force-remove-worktree = Принудительно удалить рабочее дерево?
commands-path = Путь
commands-remote-url = Удаленный URL
commands-reading-revisions-and-working-tree = Чтение ревизий и рабочее дерево…
commands-initialize-gitflow = Инициализировать Gitflow
commands-update-gitflow-config = Обновить конфигурацию Gitflow
commands-main-master = Main/Master
commands-develop = Разработка
commands-feature-prefix = Префикс функции
commands-release-prefix = Префикс выпуска
commands-hotfix-prefix = Префикс hotfix
commands-version-tag-prefix = Префикс тегов версии
commands-changing-these-prefixes-will-cause-any = Изменение этих префиксов приведет к тому, что Gitflow будет игнорировать любые существующие ответвления с другими префиксами.

commands-gitflow-name =
    { $kind ->
        [feature] Имя фичи
        [release] Версия релиза
       *[hotfix] Версия hotfix
    }

commands-gitflow-start =
    { $kind ->
        [feature] Запустить фичу
        [release] Начать релиз
       *[hotfix] Запустить хотфикс
    }

commands-gitflow-finish-named =
    { $kind ->
        [feature] Завершить фичу· { $name }
        [release] Завершить релиз· { $name }
       *[hotfix] Завершить hotfix· { $name }
    }

commands-delete-branch = Исключить ветвь
commands-tag-message = Тег сообщения
commands-tag-message-2 = Сообщение для тега
commands-review-finish = Проверить завершение
commands-gitflow-finish-unavailable = Gitflow finish недоступен
commands-review-gitflow-finish = Пересмотр Gitflow finish · { $name }

commands-source =
    Источник · { $branch }
    { $sha }

commands-previously-merged-into =
    { "" }

    Ранее слита в { $branch }

commands-merge-into =
    { "" }

    Объединить в { $branch }
    { $sha }

commands-gitflow-finish =
    { $kind ->
        [feature] Завершить фичу
        [release] Завершить релиз
       *[hotfix] Завершить hotfix
    }

commands-reuse-tag-at =
    { "" }
    Использовать тег { $tag } в { $existing }

commands-create-annotated-tag-on-the-merge =
    { "" }
    Создать аннотированный тег { $tag } в результате слияния.

commands-delete-the-source-branch-after-the =
    { "" }

    Удалите ответвление-источник после успешного слияния.

commands-keep-the-source-branch =
    { "" }

    Сохраните ответвление исходного текста.

commands-optimize-local-git-data-rebuild-the = Оптимизируйте локальные данные Git, перестройте граф коммитов или очистите устаревшие удаленные ветки отслеживания.
commands-run-garbage-collection = Выполнение сбора мусора
commands-run-git-garbage-collection = Запустить сбор мусора Git?
commands-git-may-remove-unreachable-objects-according = Git может удалить недостижимые объекты в соответствии с настроенным сроком действия. Именованные бранчи, теги и записи stash остаются доступными.
commands-run-maintenance = Запустить обслуживание
commands-write-commit-graph = Создать граф коммитов
commands-fetch-and-prune-remotes = Загрузить и обрезать удаленные
commands-add-a-remote-before-fetching-history = Добавьте удаленный компьютер перед получением истории.
commands-fetch-500-more-commits = Загрузить еще 500 коммитов
commands-fetch-all-history = Загрузить всю историю
commands-download-filtered-objects = Загрузить отфильтрованные объекты
commands-this-repository-already-has-complete-history = Это хранилище уже имеет полную историю.
commands-choose-how-much-to-download-full = Выберите, сколько загрузить. Полная история или отфильтрованные объекты могут быть большими.
commands-no-discarded-changes-to-recover = Изменения не были отброшены для восстановления.
commands-backup = Резервное копирование
commands-recover-discarded-changes = Восстановление отброшенных изменений
commands-restores-the-files-and-staging-from = Восстанавливает файлы и индекс из этого резервной копии. Если ваши текущие изменения пересекаются, Git может отказаться восстанавливать или сообщить о конфликтах.
commands-restore = Восстановить
commands-after = После
commands-before = До
commands-compare = Сравнить
commands-compare-two-versions-of-a-series = Сравнивает две версии серии коммитов, например, до и после ребейза.
commands-no-commits-to-compare = Коммитов для сравнения нет.
commands-compare-commit-ranges-2 = Сравнить диапазоны коммитов: { $before } → { $after }
commands-search-the-last-200-entries = Поиск последних 200 записей
commands-pattern-for-example-psd-or-assets = Шаблон (например, *.psd или assets/**)
commands-track = Отслеживать
commands-track-with-git-lfs = Отслеживание с Git LFS
commands-checking-the-local-cache = Проверка локального кэша…
commands-git-lfs-cache = Кэш Git LFS
commands-git-lfs-found-no-cached-objects = Git LFS не нашел кэшированных объектов, подходящих для очистки.

commands-git-lfs-found-cached-totaling-older =
    { $path }

    { $count ->
        [one] Найден { $count } кэшированный объект Git LFS объемом { $size }.
        [few] Найден { $count } кэшированных объекта Git LFS объемом { $size }.
        [many] Найден { $count } кэшированных объектов Git LFS объемом { $size }.
       *[other] Найден { $count } кэшированных объектов Git LFS объемом { $size }.
    }
    Более старые ревизии могут потребовать повторной загрузки этих файлов.

commands-has-no-git-lfs-batch-endpoint =
    { $estimate }

    { $remote } не имеет конечной точки пакетного Git LFS для проверки этих резервных копий. Кэш можно просмотреть здесь.

commands-before-clearing-the-cache-git-lfs =
    { $estimate }

    Перед очисткой кэша Git LFS проверяет, что каждый кандидат сохранен на { $remote }. Если проверка не удалась, очистка прекращается.

commands-review-git-lfs-cache-cleanup-2 = Просмотр очистки кэша Git LFS
commands-verify-and-prune = Проверить и обрезать
commands-more-actions = Больше действий
commands-reset-to-this-commit = Сбросить { $branch } до этого коммита
commands-soft-keep-all-changes = Мягкий - сохранить все изменения
commands-mixed-keep-working-copy-but-reset = Смешанная - сохранить рабочую копию, но сбросить индекс
commands-hard-discard-all-changes = Трудно - отбросить все изменения
commands-reset-to-this-commit-2 = Сбросить { $branch } до этого коммита?
commands-hard-reset-throws-away-all-uncommitted = Жёсткий сброс отбрасывает все незакоммиченные изменения. Отмена может вернуть ветку на прежнее место, но не восстановит отброшенные изменения.
commands-reset-hard = Сброс жесткий
commands-fast-forward-to = Переход вперед на страницы { $branch } - { $to }
commands-merge-into-2 = Слить { $branch } в { $into }
commands-rebase-onto = Перебазировать { $branch } на { $onto }
commands-push-2 = Отправить { $branch }
commands-move-to-without-a-merge-commit = Переместить { $branch } в { $to } без коммита слияния.
commands-merge-into-git-fast-forwards-when = Слить { $branch } в { $into }. Git быстро продвигается вперед, когда это возможно.
commands-replay-s-commits-on-top-of = Воспроизвести коммиты { $branch } поверх { $onto }.
commands-send-to-its-configured-push-destination = Отправьте { $branch } в настроенное место отправки.
commands-runs-in = { " " }Запускается в { $worktree }.
commands-checks-out-in-this-worktree = { " " }Просмотреть { $branch } в этом рабочем дереве.
commands-updates-the-current-worktree = { " " }Обновить текущее рабочее дерево.
commands-one-of-the-selected-refs-is = Один из выбранных источников больше не доступен.
commands-one-of-the-selected-branches-changed = Одно из выбранных ответвлений изменилось. Просмотрите текущие ответвления и попробуйте снова.
commands-check-out-or-first-to-merge = Сначала переключитесь на { $target } или { $source }, чтобы слить или перебазировать их.
commands-start-a-pull-request-from-into = Запустить запрос на притягивание из { $source } в { $into }
commands-open-the-pull-request-form-with = Откройте форму запроса на слияние с выбранными ветками.
commands-branch-actions-2 = Действия филиала…
commands-checkout-2 = Переключиться на { $name }
commands-open-worktree-for = Открыть рабочее дерево для { $name }
commands-squash-merge-into = Скуош объединить { $branch } в { $into }
commands-interactive-rebase-onto = Интерактивный ребейз { $branch } на { $onto }
commands-push-3 = Отправить { $name }
commands-compare-with-upstream-2 = Сравнить с upstream · { $upstream }
commands-pull-fast-forward-only = Получить { $name } (только fast-forward)
commands-start-a-pull-request-from = Запустить запрос на притягивание из { $name }
commands-the-hosting-service = хостинг-сервис
commands-view-pull-request-on = Просмотреть запрос на слияние #{ $number } на { $host }
commands-copy-link-for-pull-request = Скопировать ссылку на запрос на слияние #{ $number }
commands-explain-branch-changes-preview = Объяснить изменения ветки с помощью ИИ (предпросмотр)
commands-set-upstream-now-deleted = Установить вверх по течению (теперь { $upstream }, исключено)
commands-set-upstream-now = Установить вверх по течению (теперь { $upstream })
commands-create-worktree-from = Создать рабочее дерево из { $name }
commands-rename-commit = Переименование фиксации
commands-create-tag-here = Создать тег здесь
commands-remove-worktree-and-delete = Удалить рабочее дерево и удалить { $name }…
commands-delete = Исключить { $name }.
commands-delete-2 = Исключить { $n }?
commands-delete-3 = Удалить
commands-the-branch-label-is-removed-you = Метка ветки удалена. Вы можете отменить это с помощью { app-undo }.
commands-delete-and = Исключить { $branch } и { $upstream }.…
commands-delete-and-2 = Исключить { $branch } и { $upstream }?
commands-the-local-branch-is-removed-undo = Локальная ветка удаляется (отмена восстанавливает её) и { $upstream } удаляется на удаленном сервере для всех.
commands-delete-both = Исключить оба
commands-delete-from-the-remote = Удалить { $branch } с пульта?
commands-this-removes-the-branch-on-the = Это удаляет ответвление на удаленном сервере для всех.
commands-hide-in-the-graph = Скрыть в графике
commands-show-in-the-graph = Показать в графике
commands-solo = Соло
commands-stop-soloing-this-branch = Остановить работу с этой веткой
commands-pin-to-left = Закрепить слева
commands-unpin-from-left = Открепить слева
commands-stop-soloing-all-branches = Остановить соло всех веток
commands-copy-branch-name = Копировать имя ветки
commands-copy-commit-sha = Копировать фиксацию sha
commands-copy-link-to-branch = Скопировать ссылку на ветку
commands-checkout-the-commit-at = Переключиться на коммит { $name }
commands-stop-solo = Стоп Соло
commands-show-annotation = Показать аннотацию
commands-this-tag-has-no-annotation = Этот тег не имеет аннотаций.
commands-push-to-remote = Отправить { $name } в удаленный репозиторий
commands-delete-from-remote = Удалить { $name } из удаленного репозитория
commands-delete-from = Исключить { $tag } из { $remote }?
commands-delete-remote-tag = Удалить удаленную метку
commands-this-deletes-the-tag-on-the = Это удаляет метку на удаленном устройстве для всех. Ваша локальная метка сохраняется.
commands-delete-locally = Исключить { $name } на местах
commands-copy-tag-name = Копировать имя метки
commands-copy-link-to-this-tag = Копировать ссылку на этот тег
commands-cherry-pick-commit = Применить выбранный коммит
commands-revert-commit = Отменить изменения коммита
commands-relative-to-parent = Относительно родителя { $number }: { $sha }{ $summary }
commands-relative-to-parent-2 = { $action } по отношению к родительскому { $number }?
commands-cherry-pick-merge-against-parent = Применить изменения слияния по сравнению с родительским { $number } ({ $parent }).
commands-revert-merge-against-parent = Отменить изменения слияния по сравнению с родителем { $number } ({ $parent }).
commands-cherry-pick = Выбрать коммит
commands-revert = Отменить
commands-bisect = Бисект
commands-mark-this-commit-good = Отметить этот коммит как хороший
commands-mark-this-commit-bad = Пометить эту фиксацию как неправильную
commands-skip-this-commit = Пропустить эту фиксацию
commands-start-bisect-here-bad = Начать бисект здесь (плохо)
commands-known-good-commit-branch-or-tag = Известный хороший коммит, ветка или метка
commands-start-bisect = Начать бисекцию

commands-squash-commits =
    { $count ->
        [one] Сжать { $count } коммит
        [few] Сжать { $count } коммита
        [many] Сжать { $count } коммитов
       *[other] Сжать { $count } коммитов
    }

commands-cherry-pick-commits =
    { $count ->
        [one] Выбрать { $count } коммит
        [few] Выбрать { $count } коммита
        [many] Выбрать { $count } коммитов
       *[other] Выбрать { $count } коммитов
    }

commands-checkout-branch = Переключиться на ветку
commands-checkout-this-commit-detached-head = Переключиться на этот коммит (отсоединенный HEAD)
commands-this-commit = этот коммит
commands-create-worktree-from-2 = Создать рабочее дерево из
commands-create-annotated-tag-here = Создать аннотированный тег здесь
commands-copy-commit-message = Копировать сообщение фиксации
commands-copy-link-to-this-commit = Скопировать ссылку на этот коммит
commands-create-fixup-commit-for-this-commit = Создать фиксацию fixup для этой фиксации
commands-commit-the-currently-staged-changes-as = Зафиксировать текущие файлы в индексе как исправление для “{ $summary }”?
commands-create-fixup = Создать Fixup
commands-create-fixup-commit = Создать коммит fixup
commands-rebase-onto-this-commit = Перебазировать { $branch } на этот коммит
commands-edit-commit-history = Изменение истории фиксаций
commands-create-patch-from-commit = Создание заплатки из фиксации
commands-share-a-private-patch = Совместное использование частного патча
commands-push-and-start-a-pull-request = Отправить { $branch } и начать запрос на слияние.
commands-compare-commit-against-working-directory = Сравнение фиксации с рабочим каталогом
commands-copy-branch-name-2 = Копировать имя ветки: { $name }
commands-pin-to-left-2 = Закрепить слева: { $name }
commands-unpin-from-left-2 = Развернуть { $name } слева
commands-solo-2 = Соло: { $name }
commands-select-a-commit-on-the-checked = Выберите фиксацию в извлеченном ответвлении

commands-interactive-rebase-children-of =
    { $count ->
        [one] Интерактивный перебазирование { $count } дочернего коммита { $sha }
        [few] Интерактивный ребейз { $count } дочерних коммитов { $sha }
        [many] Интерактивный ребейз { $count } дочерних коммитов { $sha }
       *[other] Интерактивный ребейз { $count } дочерних коммитов { $sha }
    }

commands-interactive-rebase-from-here = Интерактивное перебазирование { $branch } отсюда

commands-recompose-commits-with-ai =
    { $count ->
        [one] Рекомпоновать { $count } коммит отсюда с помощью ИИ
        [few] Рекомпоновать { $count } коммита отсюда с помощью ИИ
        [many] Пересобрать { $count } коммитов отсюда с помощью AI
       *[other] Пересобрать { $count } коммитов отсюда с помощью AI
    }

commands-squash-into-the-commit-below = Сжать в коммит ниже
commands-drop-commit = Отбросить фиксацию
commands-move-commit-up = Переместить коммит вверх
commands-move-commit-down = Переместить коммит вниз
commands-apply-stash = Применить Stash
commands-create-branch-from-stash-2 = Создать ветку из stash…
commands-edit-stash-message = Редактировать сообщение Stash
commands-stash-message = Сообщение Stash
commands-delete-stash = Удалить stash
commands-delete-this-stash = Удалить этот Stash?
commands-copy-stash-sha = Копировать stash sha
commands-apply-stashed-file = Применить отложенный файл
commands-restore-file-from-this-commit = Восстановить файл из этой фиксации
commands-replace-in-the-working-folder-with = Заменить { $file } в рабочей папке на его версию из { $sha }? Его текущие изменения сохраняются в качестве резервной копии, которую можно восстановить из Действия.
commands-restore-this-file = Восстановить этот файл?
commands-unstage = Убрать из индекса
commands-stage = Добавить в индекс
commands-stash-file = Отложить файл
commands-discard-changes = Отбросить изменения
commands-discard-unstaged-changes-to-the-rename = Отбросить незафиксированные изменения в { $file }? Переименование останется в индексе. Вы можете отменить это.
commands-discard-all-changes-to-you-can = Отбросить все изменения в { $file }? Вы можете отменить это.
commands-discard = Отбросить
commands-discard-changes-2 = Отбросить изменения?
commands-ignore-this-file = Игнорировать этот файл
commands-ignore-all-files-in = Игнорировать все файлы в "{ $folder }"
commands-ignore-all-files-with-extension = Игнорировать все файлы с расширением { $extension }
commands-ignore = Игнорировать
commands-ignore-and-stop-tracking = Игнорировать и остановить отслеживание
commands-track-files-with-git-lfs = Отслеживание { $extension } файла с Git LFS
commands-create-patch-from-file-changes = Создание патча из изменений файла
commands-delete-file = Удалить файл
commands-delete-file-2 = Удалить файл
commands-delete-this-file = Удалить этот файл?
commands-permanently-delete-from-the-working-directory = Безвозвратно удалить { $file } из рабочего каталога? Содержимое вне индекса и неотслеживаемые данные будут потеряны. Изменения в индексе сохранятся.
commands-lock-file = Заблокировать файл
commands-unlock-file = Разблокировать файл
commands-track-this-extension-and-require-a = Отслеживать этот расширение и требовать блокировку
commands-git-lfs = Git LFS
commands-open-in-external-diff-tool = Открыть во внешнем инструменте сравнения
commands-open-in-external-merge-tool = Открыть во внешнем инструменте слияния
commands-copy-file-path = Копировать путь к файлу

commands-stage-files =
    { $count ->
        [one] Добавить в индекс { $count } файл
        [few] Добавить в индекс { $count } файла
        [many] Добавить в индекс { $count } файлов
       *[other] Добавить в индекс { $count } файлов
    }

commands-unstage-files =
    { $count ->
        [one] Отложить из индекса { $count } файл
        [few] Отложить из индекса { $count } файла
        [many] Отложить из индекса { $count } файлов
       *[other] Отменить индексацию { $count } файлов
    }

commands-stash-files =
    { $count ->
        [one] Отложить { $count } файл
        [few] Отложить { $count } файла
        [many] Отложить { $count } файлов
       *[other] Отложить { $count } файлов
    }

commands-discard-changes-to-files =
    { $count ->
        [one] Отбросить изменения в { $count } файле
        [few] Отбросить изменения в { $count } файлах
        [many] Отбросить изменения в { $count } файлах
       *[other] Отбросить изменения в { $count } файлах
    }

commands-discard-all-changes-to-files =
    { $count ->
        [one] Отбросить все изменения в { $count } файле? Вы можете отменить это.
        [few] Отбросить все изменения в { $count } файлах? Вы можете отменить это.
        [many] Отбросить все изменения в { $count } файлах? Вы можете отменить это.
       *[other] Отбросить все изменения в { $count } файлах? Вы можете отменить это.
    }

commands-delete-files =
    { $count ->
        [one] Удалить { $count } файл
        [few] Удалить { $count } файла
        [many] Удалить { $count } файлов
       *[other] Удалить { $count } файлов
    }

commands-delete-these-files = Удалить эти файлы?

commands-permanently-delete-files =
    { $count ->
        [one] Постоянно удалить { $count } файл из рабочей директории?
        [few] Постоянно удалить { $count } файла из рабочей директории?
        [many] Постоянно удалить { $count } файлов из рабочей директории?
       *[other] Постоянно удалить { $count } файлов из рабочей директории?
    }

commands-delete-files-2 = Удалить файлы
commands-copy-file-paths = Копирование путей к файлам
commands-copy-file-contents-to-clipboard = Копировать содержимое файла в буфер обмена
commands-open-in = Открыть в { $editor }
commands-open-file-in-default-program = Открыть файл в программе по умолчанию
commands-file-history-2 = История файлов
commands-containing-folder-history = Содержащая историю папок
commands-repo-actions = Действия хранилища
commands-navigation = Навигация
commands-command-palette = Палитра команд
commands-ui = UI
commands-fetch-all = Загрузить всё
commands-pull = Получить
commands-push = Отправить
commands-create-branch = Создать ветку
commands-checkout = Переключиться
commands-switch-branch = переключатель ветка
commands-branch-actions = Действия филиала
commands-merge-rebase-fast-forward-compare-branches = Слияние rebase fast-forward сравнение веток перетаскивание
commands-create-tag = Создать метку
commands-stash = Отложить
commands-stash-and-keep-staged-changes = Отложить изменения, сохранив изменения в индексе
commands-stash-untracked-files-only = Отложить только неотслеживаемые файлы
commands-pop-stash = Stash pop
commands-stage-all-changes = Добавить всё в индекс
commands-unstage-all-changes = Убрать всё из индекса
commands-discard-all-changes = Отбросить все изменения
commands-reset-hard-all = сбросить все
commands-undo = Отменить
commands-redo = Повторить
commands-focus-commit-message = Фокус на сообщении коммита
commands-view-working-directory-changes-wip = просмотр изменений рабочего каталога wip
commands-search-commits = Поиск коммитов
commands-review-commit-ai-context = Контекст просмотра фиксации AI
commands-file-history = история файлов
commands-history = История
commands-blame = Blame
commands-open-repo-in-vs-code = Открыть хранилище в VS Code
commands-command-line-console = консоль командной строки
commands-open-external-terminal = Открыть внешний терминал
commands-folder-explorer-finder = папка просмотрщика finder
commands-open-in-file-manager = Открыть в файловом менеджере
commands-open-in-external-diff-merge-tool = Открыть во внешнем инструменте сравнения/слияния
commands-configure-gitflow = Настроить Gitflow
commands-configure-lfs = настроить lfs
commands-initialize-lfs-on-this-repo = Инициализация LFS в этом хранилище
commands-prune-lfs-storage = Сливы lfs хранения
commands-review-git-lfs-cache-cleanup = Обзор Git LFS Очистка кэша
commands-configure-commit-signing = Настройка подписания фиксации
commands-gpg-ssh-accounts-identity = gpg ssh учетные данные
commands-add-remote = Добавить удалённый репозиторий
commands-set-upstream = Установить вверх по течению
commands-add-a-new-worktree = Добавить новое рабочее дерево
commands-add-submodule = Добавить подмодул
commands-compare-commit-ranges = Сравнить диапазоны коммитов
commands-repository-maintenance = Обслуживание хранилища
commands-go-to-head = Перейти к HEAD
commands-go-to-line = Перейти к линии
commands-next-change = Следующее изменение
commands-previous-change = Предыдущее изменение
commands-fetch-more-repository-history = Загрузить историю репозитория
commands-recover-commits-from-reflog = Восстановить коммиты из reflog
commands-clean-up-local-branches = Очистить локальные ветки
commands-github-gitlab-bitbucket-azure-jira-trello = github gitlab bitbucket лазурь джира trello подключить
commands-integrations = Интеграции
commands-sparse-checkout = Разреженная проверка (Sparse Checkout)
commands-new-tab = Новая вкладка
commands-close-tab = Закрыть вкладку
commands-reopen-closed-tab = Переоткрыть закрытую вкладку
commands-open-tabs-list = Список открытых вкладок
commands-jump-to-the-next-open-tab = Перейти на следующую открытую вкладку
commands-jump-to-the-previous-open-tab = Перейти на предыдущую открытую вкладку
commands-move-tab-left = Переместить вкладку влево
commands-reorder-rearrange = Переупорядочить
commands-move-tab-right = Переместить вкладку вправо
commands-select-tab-1 = Выберите вкладку 1
commands-select-tab-2 = Выберите вкладку 2
commands-select-tab-3 = Выберите вкладку 3
commands-select-tab-4 = Выберите вкладку 4
commands-select-tab-5 = Выберите вкладку 5
commands-select-tab-6 = Выберите вкладку 6
commands-select-tab-7 = Выберите вкладку 7
commands-select-tab-8 = Выберите вкладку 8
commands-select-tab-9 = Выберите вкладку 9
commands-open-repo = Открыть репозиторий
commands-search-for-a-repository-to-open = Поиск хранилища для открытия
commands-clone-repo = Клонировать репозиторий
commands-init-repo = Создать репозиторий
commands-initialize-create = Инициализировать создать
commands-open-workspaces = Открытые рабочие пространства
commands-manage-workspaces = Управление рабочими пространствами
commands-workspace-group-repositories-create-delete-expor = Группы рабочих деревьев репозиториев создать удалить экспортировать
commands-open-repo-management = Управление открытым хранилищем
commands-repositories-favorites-recent-fetch-all-pull = Репозитории избранное последние загрузить все получить все
commands-open-favorite-repo-1 = Открыть излюбленное хранилище 1
commands-open-favorite-repo-2 = Открыть излюбленное хранилище 2
commands-open-favorite-repo-3 = Открыть любимое хранилище 3
commands-open-favorite-repo-4 = Открыть Избранное Хранилище 4
commands-open-favorite-repo-5 = Открыть любимое хранилище 5
commands-open-favorite-repo-6 = Открыть Избранное Хранилище 6
commands-open-favorite-repo-7 = Открыть Избранное Хранилище 7
commands-open-favorite-repo-8 = Открыть любимое хранилище 8
commands-open-favorite-repo-9 = Открыть любимое хранилище 9
commands-toggle-command-palette = Переключить палитру команд
commands-toggle-left-panel = Переключить левую панель
commands-toggle-commit-details-panel = Переключить панель сведений о фиксации
commands-in-app-terminal-command-line-console = консоль командной строки терминала в приложении
commands-toggle-terminal-panel = Переключить панель терминала
commands-new-terminal-tab = Новая вкладка «Терминал»
commands-close-terminal-tab = Закрыть вкладку «Терминал»
commands-next-terminal-tab = Следующая вкладка терминала
commands-previous-terminal-tab = Предыдущая вкладка терминала
commands-select-terminal-tab-1 = Выберите вкладку 1 терминала
commands-select-terminal-tab-2 = Выберите вкладку Терминал 2
commands-select-terminal-tab-3 = Выберите вкладку Терминал 3
commands-select-terminal-tab-4 = Выберите вкладку «Терминал» 4
commands-select-terminal-tab-5 = Выберите вкладку «Терминал» 5
commands-select-terminal-tab-6 = Выберите вкладку «Терминал» 6
commands-select-terminal-tab-7 = Выберите вкладку «Терминал» 7
commands-select-terminal-tab-8 = Выберите вкладку «Терминал» 8
commands-select-terminal-tab-9 = Выберите вкладку Терминал 9
commands-increase-zoom = Увеличить Zoom
commands-decrease-zoom = Уменьшить Zoom
commands-reset-zoom = Сбросить масштаб
commands-toggle-toolbar-labels = Переключить метки панели инструментов
commands-toggle-menus-in-title-bar = Переключить меню в заголовке
commands-switch-theme = Переключить тему
commands-switch-to-profile = Переключиться на Профиль
commands-keyboard-shortcuts = Сочетания клавиш
commands-preferences-options = параметры предпочтений
commands-settings = Настройки
commands-activity-log = Журнал деятельности
commands-logs = Журнал
commands-filter-the-left-panel = Фильтр левой панели
commands-toggle-full-screen = Переключить на полный экран
commands-global = Глобальный
commands-repository = Репозиторий
commands-terminal = Терминал
commands-open-a-repository-first = Открыть хранилище
commands-open-a-files-changes-first = Открыть изменения файла сначала
commands-external-comparison-of-saved-commits-ranges = Внешнее сравнение сохраненных коммитов, диапазонов и stash недоступно. Используйте встроенный diff для этого выбора.
commands-there-is-no-favorite-repository = Нет любимого хранилища { $number }.
commands-editor-ide = { $group } редактор иде
commands-open-repo-in = Открыть хранилище в { $name }
commands-local-branch = Локальная ветка
commands-remote-branch = удаленный филиал
commands-tag = Тег
commands-current-choice = текущий
commands-workspace = Рабочее пространство

commands-workspace-repositories =
    { $count ->
        [one] { $count } хранилище
        [few] { $count } хранилища
        [many] { $count } хранилищ
       *[other] { $count } хранилищ
    }

commands-local = Локальные
commands-remote = Удалённые
commands-branches = Ветки
commands-tags = Теги
commands-files = Файлы
commands-search-for-commands-and-actions-e = Поиск команд и действий (например, Открыть репозиторий)
commands-search-for-a-branch-to-checkout = Поиск ветки для проверки
commands-choose-the-source-branch = Выберите ветку исходного кода
commands-choose-the-target-branch-or-tag = Выберите целевую ветку или метку
commands-search-for-a-file-to-view = Поиск файла для просмотра его истории / blame
commands-search-for-a-file-to-view-2 = Поиск файла для просмотра того, кто что сделал (т.е. его blame)
commands-search-for-a-theme-to-switch = Поиск темы для переключения
commands-search-for-a-profile-to-switch = Поиск профиля для переключения
commands-search-for-a-workspace-to-open = Поиск рабочего пространства для открытия
commands-loading-files = Загрузка файлов…
commands-no-matches = Нет соответствий
commands-filter-shortcuts-f = Фильтры быстрого доступа ({ $menu } + F)
commands-preview-default-for = Предварительный просмотр по умолчанию для { $command }
commands-reset = Сброс
commands-press-keys = Нажать клавиши…
commands-click-then-press-the-new-keys = Нажмите, затем новые клавиши (Esc отменяет, Backspace удаляет)
commands-same-scope-conflict = Конфликт одной сферы охвата
commands-context-overlap = Перекрытие контекста
commands-available-throughout-gitcraft-including-its-text = Доступно во всем GitCraft, включая его текстовые поля.
commands-available-throughout-gitcraft-when-a-text = Доступно в GitCraft, когда текстовое поле не имеет фокуса.
commands-requires-an-open-repository-editor-shortcuts = Требуется открытое хранилище. Горячие клавиши редактора имеют приоритет, когда их панель обрабатывает ключ.
commands-controls-the-built-in-terminal-for = Управляет встроенным терминалом для активного хранилища.

commands-also-assigned-to =
    { $scope }
    { $hint }

    Также назначено
    { $others }

commands-no-shortcut = Нет короткого пути
commands-default = По умолчанию · { $shortcut }
commands-restore-default = Восстановить по умолчанию
commands-cancel = Отмена
commands-default-also-assigned-to = По умолчанию также назначено { $overlaps }
commands-built-in = Встроенный
commands-select-a-graph-row = Выбрать строку графика
commands-stage-or-unstage-the-file-in = Индексировать или отменить индексацию файла в diff
commands-save-file-edits = Сохранить изменения файла
commands-custom-shortcuts-need-ctrl-alt-or = Для использования пользовательских ярлыков требуется нажатие клавиши Ctrl, Alt или модификатора платформы (или клавиши F).
commands-arrow-keys-or-j-k = ↑/↓ или J/K
commands-home-end-keys = Home / End
commands-select-the-first-or-last-graph-row = Выбрать первую или последнюю загружённую строку графика
commands-clear-the-graph-selection-or-close = Очистить выбор графа или закрыть активный вид
commands-commit-from-the-summary-or-description = Коммит из сводки или описания

commands-discard-review-details =
    { $prompt }

    { $items }

commands-discard-inverse-preview =
    Изменения, которые будут применены к { $file } (+ восстанавливает строку, - удаляет строку)

    { $changes }

commands-discard-preview-limited = Предварительный просмотр сокращен. Действие включает в себя полное выделение.
commands-select-the-line-in-the-file-editor = Выберите строку в редакторе файлов, затем следующую
commands-insert-a-line-below-or-above-in-the = Вставить строку выше или ниже в редакторе файлов
commands-indent-or-outdent-lines-in-the-file = Отступ или отступ строк в редакторе файлов
commands-expand-or-shrink-the-selection-in-the = Расширение или сокращение выбора в редакторе файлов

commands-discard-inverse-with-mode =
    Отбрасывание этих строк в { $file } также отменяет следующее изменение режима файла.
    { $mode }

    Строки для восстановления (+) или удаления (-)
    { $changes }
