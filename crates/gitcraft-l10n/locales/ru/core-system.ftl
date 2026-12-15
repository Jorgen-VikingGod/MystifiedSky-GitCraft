core-system-could-not-identify-the-discarded-changes = Не удалось определить отброшенные изменения.
core-system-choose-a-gitcraft-discard-backup = Выберите резервную копию GitCraft discard.
core-system-this-discard-backup-is-no-longer = Эта резервная копия discard больше недоступна.
core-system-could-not-read-the-files-in = Не удалось прочитать файлы в этой резервной копии восстановления.
core-system-there-are-no-files-in-this = В этой резервной копии нет файлов.
core-system-the-files-have-changed-since-the = Файлы изменились после восстановления. Сохраните эти изменения перед восстановлением этой резервной копии.
core-system-an-untracked-file-would-be-overwritten = Неотслеживаемый файл будет перезаписан. Переместите его перед восстановлением этого резервной копии.

core-system-could-not-reset-the-working-files =
    { $message }
    Не удалось сбросить рабочие файлы после неудачного восстановления: { $detail }
    Резервная копия все еще доступна.

core-system-could-not-start = Не удалось запустить { $program }: { $error }
core-system-choose-an-editor-executable = Выберите исполняемый файл редактора.
core-system-the-executable-was-not-found-browse = Исполняемый файл не найден. Найдите его полный путь или используйте команду на PATH.
core-system-this-editor-has-no-launcher-on = У этого редактора нет лаунчера на этой платформе.
core-system-via-launch-services-use-open-sample = { $app } через службы запуска. Используйте Открыть образец для проверки.
core-system-the-launcher-was-not-found-on = Запусковой файл { $cmd } не найден в PATH. Выберите пользовательский исполняемый файл, если редактор установлен.
core-system-could-not-create-a-temporary-folder = Не удалось создать временную папку: { $error }
core-system-could-not-write-the-sample-file = Не удалось записать файл образца: { $error }
core-system-the-temporary-folder-path-is-not = Путь к временной папке не является действительным в UTF-8.
core-system-choose-the-editor-executable-in-preferences = Выберите исполняемый файл редактора в Настройки > Внешние инструменты.
core-system-choose-a-supported-editor-in-preferences = Выберите поддерживаемый редактор в Настройки > Внешние инструменты.
core-system-editor-launcher-wasnt-found = Редактор { $cmd } не найден.
core-system-editor-launcher-wasnt-found-choose-its = Запуск редактора { $cmd } не найден. Выберите его исполняемый файл в Настройки > Внешние инструменты.
core-system-could-not-open = Не удалось открыть { $app }: { $stderr }
core-system-choose-the-terminal-executable-in-preferences = Выберите исполняемый файл терминала в Настройки > Внешние инструменты.
core-system-choose-a-supported-terminal-in-preferences = Выберите поддерживаемый терминал в Настройки > Внешние инструменты.
core-system-no-terminal-launcher-found-choose-one = Не найдено запускающего терминала. Выберите один из них в Настройки > Внешние инструменты.
core-system-git-bash-wasnt-found-next-to = Git Bash не был найден рядом с настроенным исполняемым файлом Git.
core-system-custom-flags-contain-an-unclosed-quote = Пользовательские флаги содержат незакрытую кавычку.
core-system-this-file-has-no-changes-to = В этом файле нет изменений для экспорта.
core-system-there-are-no-uncommitted-changes-to = Нет незафиксированных изменений для создания патча (сначала необходимо добавить новые файлы в индекс).
core-system-merge-commits-cannot-be-exported-as = Слияния фиксаций не могут быть экспортированы как заплатки почтовых ящиков. Вместо этого выберите отдельные фиксации.
core-system-the-patch-series-exceeds-the-64 = Серия патчей превышает лимит экспорта в 64 МБ. Выберите меньше коммитов.
core-system-the-patch-contains-a-path-that = В исправлении содержится путь, который не является действительным в UTF-8.
core-system-git-could-not-list-all-paths = Git не смог перечислить все пути в патче.
core-system-git-could-not-identify-both-paths = Git не смог определить оба пути в переименованном файле.
core-system-no-paths-found-in-the-patch = В патче не найдено путей.
core-system-could-not-open-the-git-commit = Не удалось открыть шаблон фиксации Git: { $error }
core-system-git-commit-templates-must-be-text = Шаблоны коммитов Git должны быть текстом размером менее 64 КБ.
core-system-the-git-commit-template-is-not = Шаблон фиксации Git не является UTF-8.
core-system-select-a-regular-file = Выберите обычный файл
core-system-could-not-read-the-patch-for = Не удалось прочитать патч для проверки: { $error }
core-system-the-temporary-patch-path-contains-unsupported = Путь к временному исправлению содержит неподдерживаемые символы.
core-system-could-not-read-the-patch-preview = Не удалось прочитать предварительный просмотр патча: { $error }
core-system-the-file-summary-is-unavailable-for = Сводка файла недоступна для этого почтового ящика. Git декодирует сообщения при импорте.
core-system-the-patch-file-changed-after-you = Файл патча изменился после его проверки. Снова откройте предпросмотр перед применением.
core-system-could-not-read-the-patch-file = Не удалось прочитать файл патча: { $error }
core-system-the-patch-filename-contains-unsupported-characte = Имя файла исправления содержит неподдерживаемые символы.
core-system-finish-or-abort-the-current-git = Завершить или прервать текущую операцию Git перед импортом патча для папки.
core-system-the-saved-path-is-a-file = Сохраненный путь - это файл. Выберите папку хранилища.
core-system-the-repository-folder-could-not-be = Папка репозитория не найдена.
core-system-could-not-open-the-repository-folder = Не удалось открыть папку хранилища. { $error }
core-system-enter-each-range-as-base-tip = Введите каждый диапазон как base..tip, используя два идентификатора фиксации, ответвления или метки.
core-system-git-could-not-resolve-to-a = Git не смог разрешить фиксацию { $reference }.
core-system-conflict-prevention-is-off-while-is = Предотвращение конфликтов отключено, пока { $head } выключен.
core-system-no-branch-matches-this-repositorys-base = Ни одно ответвление не соответствует базовым ответвлениям этого хранилища.
core-system-no-target-branch-to-compare-with = Нет целевой ветки для сравнения.
core-system-git-could-not-resolve-both-commits = Git не смог разрешить обе фиксации для предварительного просмотра.
core-system-git-reported-a-merge-conflict-without = Git сообщил о конфликте слияния без названия файла.
core-system-the-displayed-diff-has-changed-refresh = Отображаемое различие изменилось. Обновить его и снова выбрать изменение.
core-system-partial-staging-requires-utf-8-text = Частичное добавление в индекс требует текста в кодировке UTF-8. Добавьте весь файл, чтобы сохранить его исходную кодировку.
core-system-that-change-is-no-longer-there = Это изменение больше не существует. Файл изменился; попробуйте еще раз.
core-system-invalid-hunk-header = Неверный заголовок
core-system-invalid-old-hunk-range = Неверный старый диапазон
core-system-invalid-new-hunk-range = Недопустимый новый диапазон кусков
core-system-hunk-at-line-did-not-apply = hunk в строке { $start } не применяется
core-system-hunk-range-overflow = Переполнение диапазона ханка
core-system-the-temporary-index-path-is-not = Путь к временному индексу не является действительным в UTF-8.
core-system-the-original-path-already-exists-move = Исходный путь уже существует. Переместите его перед откладыванием переименования.
core-system-could-not-open-a-temporary-rename = Не удалось открыть временную заплатку для переименования.
core-system-there-are-no-unstaged-changes-to = Нет незафиксированных изменений для отбрасывания.
core-system-the-rename-or-its-working-file = Переименование или его рабочий файл изменились. Обновите и попробуйте еще раз.
core-system-git-kept-the-snapshot-in-stashes = Git сохранил снимок в Stashes до того, как очистка не удалась. { $message }
core-system-there-are-no-untracked-files-to = Нет неотслеживаемых файлов для откладывания.
core-system-could-not-read-all-untracked-paths = Не удалось безопасно прочитать все неотслеживаемые пути.
core-system-an-untracked-file-overlaps-a-staged = Неотслеживаемый файл пересекается с добавленным удалением. Сначала зафиксируйте или удалите это удаление из индекса.
core-system-the-displayed-diff-changed-refresh-it = Отображаемое различие изменилось. Обновить его и снова выбрать изменение.
core-system-the-selected-hunk-is-unavailable = Выбранный хук недоступен.
core-system-the-selected-change-overlaps-staged-changes = Выбранное изменение пересекается с добавленными изменениями. Сначала отложите файл или удалите пересекающиеся изменения из индекса.
core-system-no-changed-lines-were-selected = Не выбрано измененных строк.
core-system-the-selection-was-saved-to-the = Выбор сохранен в отложенном. Git не смог удалить его из рабочей папки.: { $error }
core-system-the-file-is-too-large-for = Файл слишком большой для предварительного просмотра формата.
core-system-utf-8-with-bom = UTF-8 с БОМ
core-system-no-line-endings = Без окончаний строк
core-system-git-could-not-verify-the-file = Git не смог проверить атрибут working-tree-encoding файла.
core-system-git-specifies-a-working-tree-encoding = Git указывает кодировку рабочего дерева для этого файла. Перед преобразованием .gitattributes в UTF-8 проверьте его.
core-system-the-file-changed-outside-this-editor = Файл изменился вне этого редактора. Ваш черновик был сохранен; переоткройте файл и сравните его с оригиналом перед сохранением.
core-system-file-has-no-parent-directory = У файла нет родительской директории.
core-system-file-has-no-name = Файл не имеет имени
core-system-the-file-resolves-outside-this-repository = Файл разрешается вне этого хранилища и не может быть сохранен здесь.
core-system-the-file-resolves-into-the-repositorys = Файл разрешается в метаданных Git хранилища и не может быть сохранен здесь.
core-system-the-resolved-path-is-not-valid = Разрешенный путь не является действительным в UTF-8, и его атрибуты не могут быть проверены.
core-system-could-not-verify-the-git-lfs = Не удалось проверить блокировку Git LFS для { $file }: { $error }
core-system-lock-with-git-lfs-before-editing = Заблокируйте { $file } с Git LFS перед редактированием.
core-system-the-output-format-or-destination-changed = Формат вывода или назначение изменилось после предварительного просмотра. Проверьте формат файла еще раз перед сохранением.
core-system-existing-bytes-cannot-be-decoded = Существующие байт не могут быть декодированы с этой кодировкой. Выберите правильную кодировку хранилища или явно преобразуйте просмотренный текст в UTF-8; оригинальный файл был сохранен.
core-system-reload-the-file-history-to-continue = Перезагрузите историю файлов, чтобы продолжить.
core-system-this-history-position-is-invalid = Эта позиция истории недействительна.
core-system-choose-a-commit-to-blame = Выберите коммит для blame.
core-system-could-not-read-this-file-for = Не удалось прочитать этот файл для blame.
core-system-this-file-exceeds-the-2-mb = Этот файл превышает лимит blame в 2 МБ. Откройте его во внешнем редакторе.
core-system-this-file-exceeds-the-100-000 = Этот файл превышает лимит blame в 100000 строк.
core-system-is-not-a-file-in-this = "{ $file }" не является файлом в этом хранилище
core-system-could-not-read-this-file-it = Не удалось прочитать этот файл. Возможно, он был перемещен или удален.
core-system-this-file-is-too-large-to = Этот файл слишком большой для копирования.
core-system-this-is-a-binary-file-so = Это двоичный файл, поэтому его нельзя копировать в текстовом формате.
core-system-git-version-check-timed-out = Проверка версии Git прервалась.
core-system-git-could-not-start-requirement = GitCraft требует Git 2.38 или новее. Git не смог запуститься. Проверьте Настройки > Экспериментальные > Исполняемый файл Git.
core-system-git-is-too-old = GitCraft требует Git 2.38 или более позднего. Настроенный исполняемый файл сообщает Git { $version }.
core-system-git-reported-no-version = GitCraft требует Git 2.38 или более позднего. Настроенный исполняемый файл не сообщил версию Git.
core-system-history-filters-must-be-at-most = Фильтры истории не более 4096 байт и не могут содержать NUL-символы.
core-system-enter-dates-in-yyyy-mm-dd = Вводите даты в формате YYYY-MM-DD.
core-system-the-end-date-must-be-on = Конечная дата должна быть на или после начальной даты.
core-system-choose-a-supported-content-search-mode = Выберите поддерживаемый режим поиска содержимого.
core-system-enter-a-repository-relative-path-using = Введите относительный путь к хранилищу, используя прямые косые черты.
core-system-a-git-read-stopped-unexpectedly = чтение Git неожиданно остановлено
core-system-git-status-read-stopped-unexpectedly = Чтение состояния Git неожиданно остановлено
core-system-file-mode-changed = Режим файла изменен с { $old } на { $new }
core-system-partial-changes-and-text-patch-export = Частичные изменения и экспорт текстового патча требуют содержимого патча в UTF-8. Добавьте весь файл в индекс, чтобы сохранить его исходные байты, или сначала явно преобразуйте его в UTF-8.
core-system-large-diff-use-the-virtualized-comparison = Большой diff: используйте виртуализированное сравнение или действия для всего файла.
core-system-binary-file = Двоичный файл
core-system-history-changed-reload-the-repository-to = История изменилась; перезагрузите хранилище, чтобы продолжить.
core-system-could-not-create-a-cancellable-git = Не удалось создать отменяемый Git-задание.: { $error }
core-system-could-not-start-git = Не удалось запустить git: { $error }
core-system-could-not-read-the-selected-git = Не удалось прочитать выбранный указатель Git LFS. Обновите файл и попробуйте еще раз.
core-system-the-lfs-pointer-changed-refresh-the = Указатель LFS изменился. Обновить файл и проверить новый идентификатор объекта.
core-system-git-lfs-kept-the-pointer-because = Git LFS сохранил указатель, потому что не смог кэшировать объект. Проверьте параметры конечных точек LFS и загрузки.
core-system-the-working-copy-no-longer-has = Рабочая копия больше не имеет этого указателя. Существующее содержимое файла было сохранено.
core-system-this-pointer-uses-a-git-lfs = Эта указатель использует расширение Git LFS. Восстановите его с помощью конфигурации Git LFS хранилища.
core-system-the-pointer-differs-from-the-current = Указатель отличается от текущего коммита или проиндексированной версии. Проверьте файл перед восстановлением.
core-system-the-working-pointer-is-unavailable = Рабочий указатель недоступен.
core-system-the-working-pointer-changed-review-the = Изменился рабочий указатель. Перед восстановлением файла проверьте его.
core-system-git-lfs-did-not-report-a = Git LFS не сообщает о локальном кэше.
core-system-download-the-git-lfs-object-before = Загрузите объект Git LFS перед заменой его указателя рабочей копии.
core-system-the-cached-lfs-object-is-larger = Кэшированный объект LFS больше, чем размер, который был просмотрен.
core-system-the-cached-lfs-object-failed-verification = Кэшированный объект LFS не прошел проверку. Рабочий указатель был сохранен.
core-system-the-working-pointer-changed-while-reading = Рабочий указатель изменился во время чтения кэшируемого объекта.
core-system-repository-scan-canceled = Сканирование хранилища отменено.
core-system-could-not-scan-this-folder = Не удалось сканировать эту папку: { $error }
core-system-branch-is-required = { $branch } филиал требуется

core-system-gitflow-name-is-required =
    { $kind ->
        [feature] Имя компонента обязательно
        [release] Имя выпуска является обязательным
       *[hotfix] Имя обновления является обязательным
    }

core-system-unknown-gitflow-branch-type = неизвестный тип ветки Gitflow

core-system-gitflow-branch-required-to-start =
    { $kind ->
        [feature] Требуется ветка { $branch } для начала фичи.
        [release] Требуется ветка { $branch } для начала релиза.
       *[hotfix] Требуется ветка { $branch } для начала хотфикса.
    }

core-system-unknown-gitflow-branch-type-2 = Неизвестный тип ветки Gitflow.
core-system-the-tag-is-invalid = Тег { $tag } неверный.
core-system-tag-exists-and-does-not-point = Тег { $tag } существует и не указывает на фиксацию.

core-system-gitflow-branch-required-to-finish-this =
    { $kind ->
        [feature] Для завершения этой функции требуется ветка { $branch }.
        [release] Для завершения этого релиза требуется ветка { $branch }.
       *[hotfix] Для завершения этого хотфикса требуется ветка { $branch }.
    }

core-system-the-target-branch-is-checked-out = Целевая ветка { $branch } вычитается в { $path }.
core-system-tag-already-exists-and-does-not = Тег { $tag } уже существует и не соответствует этой незавершенной операции.

core-system-gitflow-nothing-to-finish =
    { $kind ->
        [feature] Нет фичи для завершения
        [release] Нет релиза для завершения
       *[hotfix] Нет хотфикса для завершения
    }

core-system-branch-is-required-to-finish-feature = { $branch } ветка необходима для завершения функции

core-system-gitflow-branch-required-to-finish =
    { $kind ->
        [feature] Для завершения функции требуется ветка { $branch }.
        [release] Для завершения релиза требуется ветка { $branch }.
       *[hotfix] Для завершения хотфикса требуется ветка { $branch }.
    }

core-system-a-default-branch-could-not-be = Не удалось определить основную ветку. Для сравнения требуется основная ветка.
core-system-git-returned-an-incomplete-branch-record = Git возвратил неполную запись ответвления.
core-system-could-not-inspect-gitmodules = Не удалось проверить .gitmodules: { $error }
core-system-gitmodules-must-be-a-regular-file = .gitmodules должен быть обычным файлом.
core-system-could-not-read-gitmodules = Не удалось прочитать .gitmodules: { $error }
core-system-gitmodules-exceeds-the-1-mib-review = .gitmodules превышает лимит проверки 1 MiB.
core-system-the-path-is-no-longer-listed = Путь больше не перечислен в .gitmodules.
core-system-more-than-one-submodule-uses-this = Этот путь используется более чем одним подмодулем в .gitmodules.
core-system-enter-a-remote-url-or-path = Введите удаленный URL-адрес или путь без управляющих символов.
core-system-could-not-resolve-repository-folder = Не удалось разрешить папку хранилища: { $error }
core-system-resolve-the-linked-submodule-folder-before = Разрешите папку связанного подмодуля перед обновлением ее URL.
core-system-gitmodules-changed-since-this-review-open = .gitmodules изменился с момента этой проверки. Откройте детали подмодуля снова.
core-system-this-revision-uses-git-lfs = Эта ревизия использует Git LFS. Установите Git LFS, выполните git lfs install, затем повторите checkout.
core-system-git-lfs-version-check-timed-out = Проверка версии Git LFS прервана.
core-system-could-not-check-the-target-tree = Не удалось проверить дерево назначения на наличие атрибутов Git LFS.
core-system-could-not-read-the-target-trees = Не удалось прочитать атрибуты Git LFS целевого дерева.
core-system-git-lfs-configuration-check-timed-out = Тайм-аут проверки конфигурации Git LFS.
core-system-git-lfs-did-not-report-its = Git LFS не сообщает о своем расположении кэша.
core-system-cache-cleanup-is-unavailable-for-a = Очистка кэша недоступна для пользовательского или общего каталога хранения Git LFS.
core-system-git-lfs-returned-an-unrecognized-cache = Git LFS возвратила нераспознанный кандидат кэширования. Обновите Git LFS и попробуйте снова.
core-system-a-git-lfs-cache-object-points = Объект кэша Git LFS указывает за пределы своего ожидаемого местоположения.
core-system-git-lfs-returned-incomplete-cache-details = Git LFS возвратила неполные данные кэша. Обновите Git LFS и попробуйте снова.
core-system-git-returned-incomplete-lockable-attributes = Git возвращает неполные блокируемые атрибуты.
core-system-the-git-lfs-lock-server-did = Сервер блокировки Git LFS не отвечает.
core-system-the-git-lfs-server-did-not = Сервер Git LFS не возвращает проверенного владельца блокировки.
core-system-missing-git-lfs-lock-id = Отсутствует идентификатор блокировки Git LFS.
core-system-missing-git-lfs-lock-path = Отсутствует путь блокировки Git LFS.
core-system-an-ignore-rule-must-be-a = Правило игнорирования должно состоять из одной строки текста.
core-system-could-not-read-gitignore-its-contents = Не удалось прочитать .gitignore; его содержимое было сохранено: { $error }
core-system-this-gitignore-contains-binary-or-unsupported = Этот .gitignore содержит двоичные или неподдерживаемые кодированные данные. Его содержимое было сохранено.
core-system-choose-an-empty-folder-for-a = Выберите пустую папку для нового хранилища. Существующие файлы не были изменены.
core-system-repository-created-but-git-lfs-setup = Создан репозиторий, но настройка Git LFS не завершилась: { $message }. Проверьте установку Git LFS и существующий хук pre-push, затем повторите инициализацию LFS в настройках репозитория.
core-system-text-cannot-be-saved-as = Этот текст не может быть сохранен как { $encoding }. Сохранить как UTF-8, чтобы сохранить все символы.
core-system-set-your-name-and-email-profiles = Сначала установите свое имя и адрес электронной почты (Профиль или Учетные записи).
core-system-a-gpg-passphrase-cannot-contain-line = Пароль GPG не может содержать перерывов строк.
core-system-the-key-was-created-but-could = Ключ был создан, но не удалось найти его позже.
core-system-no-public-key-found-for = Не найдено публичного ключа для { $key }
core-system-the-backup-files-or-git-operation = Изменились файлы резервной копии или операция Git. Перед удалением кандидатов снова их просмотрите.
core-system-gitcraft-is-closing = GitCraft закрывается.
core-system-request-cancelled = Запрос отменён
core-system-the-request-timed-out = Запрос истек по времени.
core-system-read-cancelled-or-timed-out = Чтение отменено или истекло время
core-system-git-command-timed-out-review-the = Git команда превысила таймаут. Проверьте состояние репозитория перед повторной попыткой.
core-system-git-read-cancelled-or-timed-out = Чтение Git отменено или превысило таймаут
core-system-git-output-exceeded-the-read-budget = Выход Git превысил бюджет чтения
core-system-these-commits-include-a-merge-interactive = Эти коммиты включают слияние. Интерактивный ребейз над коммитами слияния не поддерживается.
core-system-could-not-locate-the-repositorys-git = Не удалось найти каталог Git хранилища.
core-system-finish-or-abort-the-current-replay = Завершите или отмените текущий воспроизвод (replay) перед началом нового плана.
core-system-each-replay-step-must-identify-a = Каждый шаг повторения должен идентифицировать фиксацию по ее полному хэшу.
core-system-a-replay-command-must-be-one = Команда воспроизведения должна быть одной непустой строкой размером не более 8192 байт.
core-system-the-replay-plan-contains-a-merge = План воспроизведения содержит коммит слияния. Выберите родителя, выполнив cherry-pick по отдельности.
core-system-could-not-prepare-a-merge-conflict = Не удалось подготовить конфликт слияния. { $error }
core-system-the-folder-doesnt-exist = Папка { $path } не существует
core-system-is-not-a-git-repository = { $path } не является хранилищем Git
core-system-the-selected-commit-is-no-longer = Выбранный коммит больше недоступен.
core-system-the-selected-commit-is-invalid = Выбранный коммит недействителен.
core-system-this-repositorys-remote-isnt-on-a = Удаленный репозиторий этого репозитория не подключен к сервису ({ core-hosting-settings }).
core-system-enter-a-folder-name-without-parent = Введите имя папки без родительских каталогов.
core-system-no-available-clone-folder-name-was = Не найдена доступная папка для клонирования. Выберите другое имя или родительскую папку.
core-system-enter-a-repository-url-or-path = Введите URL или путь хранилища без параметров команды.
core-system-use-a-single-valid-folder-name = Использовать одно допустимое имя папки в выбранной родительской папке.
core-system-folder-already-exists-try = Папка { $name } уже существует. Попробуйте { $available }.
core-system-lfs-required-history-downloaded = { core-system-this-revision-uses-git-lfs } История Git загружена в { $folder }.
core-system-the-repository-was-cloned-but-its = Хранилище было клонировано, но его подмодули не могли быть инициализованы: { $message }
core-system-the-repository-was-cloned-but-the = Репозиторий был клонирован, но настройка разреженного checkout не удалась.: { $message }
core-system-settings-path-has-no-parent = Путь к параметрам не имеет родительского элемента
core-system-invalid-preferences-were-preserved-in = Недействительные предпочтения были сохранены в { $saved } году.
core-system-could-not-read-the-existing-preferences = Нельзя было прочитать { $path }: { $error }. Существующие предпочтения были сохранены.
core-system-restored-preferences-from-the-last-readable = Восстановление настроек из последней доступной для чтения резервной копии.
core-system-no-readable-backup-was-available = { $warning } Нет доступной для чтения резервной копии.
core-system-preferences-must-be-a-json-object = Настройки должны быть JSON-объектом.
core-system-preferences-on-disk-are-invalid-restart = Настройки на диске недействительны. Перед сохранением перезапустите приложение, чтобы восстановить их.
core-system-could-not-lock-the-preferences = Не удалось заблокировать настройки: { $error }
core-system-failed-to-open-path = Не удалось открыть путь
core-system-failed-to-open = Не удалось открыть: { $error }
core-system-the-stash-message-contains-an-invalid = Сообщение stash содержит недопустимый символ.
core-system-git-could-not-resolve-the-stash = Git не смог разрешить путь к stash.
core-system-this-repository-does-not-have-a = В этом репозитории нет журнала stash на основе файлов, который GitCraft можно безопасно редактировать.
core-system-could-not-lock-the-stash-list = Не удалось заблокировать список stash.: { $error }
core-system-that-stash-no-longer-exists = Этот stash больше не существует.
core-system-the-selected-stash-moved-refresh-and = Выбранный stash перемещен. Обновите и повторите попытку.
core-system-the-stash-log-is-incomplete = Журнал stash неполный.
core-system-the-stash-log-entry-has-no = Запись в журнале stash не имеет поля сообщения.
core-system-the-stash-order-changed-refresh-and = Изменился порядок stash. Обновите и повторите попытку.
core-system-the-repository-window-has-closed = Окно хранилища закрыто.
core-system-paste-at-most-256-kb-at = Вставляйте не более 256 КБ за раз в терминал.
core-system-that-terminal-has-closed = Этот терминал закрыт.
core-system-terminal-input-is-busy-or-closed = Вход на терминал занят или закрыт. Подождите, прежде чем отправлять дальнейшие данные.
core-system-the-update-feed-names-an-invalid = В канале обновления указано неверное имя версии.
core-system-the-newest-release-has-no-update = В последнем выпуске нет обновления для этой платформы.
core-system-the-update-feed-has-an-invalid = В канале обновления неверный адрес загрузки.
core-system-the-update-feed-has-an-insecure = Канал обновления имеет небезопасный адрес загрузки.
core-system-the-update-signature-is-malformed = Сигнатура обновления неправильно сформирована.
core-system-the-update-public-key-is-invalid = Открытый ключ обновления неверен.
core-system-the-updates-signature-doesnt-match-it = Сигнатура обновления не совпадает. Оно не было установлено.
core-system-the-update-is-signed-for-version = Обновление подписано для версии { $signed }, а не { $version }.
core-system-this-copy-was-installed-from-a = Эта копия была установлена из пакета. Установите более новый пакет DEB или RPM из GitHub Releases.
core-system-updates-arent-available-on-this-platform = Обновления не доступны на этой платформе.
core-system-the-update-feed-answered = Обновляющая лента ответила { $status }.
core-system-the-update-feed-is-too-large = Слишком большой объем канала обновлений.
core-system-the-update-feed-is-not-valid = Обновляющая лента недействительна.
core-system-could-not-save-the-update = Не удалось сохранить обновление: { $error }
core-system-the-download-answered = Загрузка ответила { $status }.
core-system-the-update-is-too-large = Обновление слишком большое.
core-system-could-not-find-gitcraft = Не удалось найти GitCraft: { $error }
core-system-could-not-identify-this-gitcraft-process = Не удалось идентифицировать этот процесс GitCraft: { $error }
core-system-could-not-schedule-the-installer = Не удалось запланировать установку: { $error }
core-system-this-copy-is-not-an-appimage = Эта копия не является AppImage.
core-system-could-not-find-gitcrafts-application-bundle = Не удалось найти пакет приложения GitCraft.
core-system-could-not-locate-windows-powershell = Не удалось найти Windows PowerShell.
core-system-could-not-find-the-installed-gitcraft = Не удалось найти установленный GitCraft.
core-system-could-not-start-gitcraft-again = Не удалось снова запустить GitCraft: { $error }
core-system-the-update-is-not-an-appimage = Обновление не является образом AppImage.
core-system-the-appimage-has-no-folder = У AppImage нет папки.
core-system-could-not-write-the-update-next = Не удалось записать обновление рядом с AppImage: { $error }
core-system-could-not-replace-the-appimage = Не удалось заменить AppImage: { $error }
core-system-could-not-find-a-package-manager = Не удалось найти менеджер пакетов для установки обновления.
core-system-could-not-find-pkexec = Не удалось найти pkexec, который просит разрешения администратора. Установите обновление с помощью менеджера пакетов.
core-system-could-not-ask-for-administrator-permission = Не удалось запросить разрешение администратора: { $error }
core-system-the-package-installer-failed = Сбой установки пакета: { $error }
core-system-the-package-installer-exited-with = Установщик пакетов завершил работу с кодом { $code }.
core-system-the-application-has-no-folder = У приложения нет папки.
core-system-could-not-unpack-the-update-next = Не удалось распаковать обновление рядом с GitCraft: { $error }
core-system-could-not-unpack-the-update = Не удалось распаковать обновление: { $error }
core-system-the-update-holds-no-application = Обновление не содержит приложения.
core-system-could-not-move-the-current-gitcraft = Не удалось переместить текущий GitCraft в сторону: { $error }
core-system-could-not-install-the-update = Не удалось установить обновление: { $error }
core-system-cannot-watch = Нельзя смотреть { $directory }: { $error }
core-system-workspace = Рабочее пространство
core-system-could-not-write-the-workspace = Не удалось записать рабочую область: { $error }
core-system-the-workspace-file-is-larger-than = Файл рабочей области больше 1 МБ.
core-system-could-not-read-the-workspace = Не удалось прочитать рабочее пространство: { $error }
core-system-this-is-not-a-gitcraft-workspace = Это не файл рабочей области GitCraft.
core-system-imported-workspace = Импортированная рабочая область
core-system-the-workspace-file-is-larger-than-2 = Файл рабочей области больше 8 МБ.
core-system-could-not-read-the-workspace-folders = Не удалось прочитать папки рабочего пространства: { $error }
core-system-folder-path-is-missing = Путь к папке отсутствует
core-system-a-block-comment-in-the-workspace = Комментарий блока в рабочей области неполный.
core-system-this-linked-worktree-is-no-longer = Эта связанная рабочая ветка больше не зарегистрирована.
core-system-choose-a-worktree-folder-and-enter = Выберите папку рабочего дерева и введите допустимое имя ветки.
core-system-the-folder-already-has-a-worktree = В папке { $path } уже есть рабочее дерево.
core-system-is-already-checked-out-at = { $branch } уже выведен на { $path }.
core-system-the-folder-already-contains-files-choose = В папке { $path } уже содержатся файлы. Выберите пустую или новую папку.
core-system-could-not-use = Не смог использовать { $path }. { $error }
core-system-enter-a-valid-name-for-the = Введите допустимое имя для нового ответвления.
core-system-the-branch-already-exists-choose-the = Ветка { $branch } уже существует. Выберите существующую ветку или введите новое имя.
core-system-the-worktree-is-locked-disconnected-or = Рабочее дерево заблокировано, отключено или перемещено. Обновите и просмотрите его еще раз.
core-system-could-not-remove-the-stale-worktree = Не удалось удалить устаревшую регистрацию рабочего дерева. { $error }
core-system-the-worktree-registry-is-outside-the = Реестр рабочих деревьев находится вне репозитория.
core-system-the-worktree-is-locked-or-its = Рабочее дерево заблокировано или изменилась его ссылка Git.
core-system-the-worktree-registration-is-ambiguous-or = Регистрация рабочего дерева неоднозначна или перенаправлена.
core-system-gits-registration-for-this-folder-could = Регистрация Git для этой папки не найдена.
core-system-the-worktree-was-reconnected-or-locked = Рабочее дерево было переподключено или заблокировано. Обновите и повторите попытку.
core-system-runtime-directory-not-private = Справочник времени выполнения { $path } должен принадлежать текущему пользователю и иметь разрешения 0700.
core-system-storage-directory-changed = Изменился каталог хранилища { $path }. Перезапустите GitCraft перед сохранением в него.
core-system-storage-entry-not-file = Запись хранилища { $path } не является обычным файлом.
core-system-storage-entry-not-owned = Запись хранилища { $path } должна принадлежать текущему пользователю и не должна быть доступна для записи другим пользователям.
core-system-storage-record-invalid = Метаданные хранилища по { $path } недействительны или несовместимы. Восстановите их перед продолжением.
core-system-storage-lock-not-owned = Блокировка хранилища { $path } должна принадлежать текущему пользователю.
core-system-storage-directory-not-owned = Директория хранилища { $path } должна принадлежать текущему пользователю.
core-system-migration-conflict = Перенос, зарегистрированный на { $path }, конфликтует с этим профилем. Восстановите его первоначальные расположения или восстановите неполный профиль вручную.
core-system-migration-no-readable-preferences = Выбранный устаревший профиль не имеет читаемых настроек или резервной копии. Восстановите его настройки перед началом GitCraft.
core-system-sample-path-not-utf8 = В папке данных { $path } есть символы, которые GitCraft не может передать Git, поэтому образец проекта не может быть создан в этой папке.
core-system-formatter-executable = Выберите исполняемый форматер, используя его абсолютный путь.
core-system-formatter-input-limit = Внешний форматер принимает файлы до 1 МБ.
core-system-formatter-failed = Внешний форматер не удалось. { $error }
core-system-formatter-invalid = Форматировщик возвратил пустую или неверную UTF-8-текстовую запись.
core-system-formatter-output-limit = Форматировщик превысил предел выхода.
core-system-duplicate-job = Эта операция Git уже выполняется.
