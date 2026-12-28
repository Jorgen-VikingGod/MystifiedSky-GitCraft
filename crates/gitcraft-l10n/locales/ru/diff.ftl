diff-unstaged = Вне индекса
diff-staged = В индексе
diff-working-folder = Рабочая папка
diff-copy-previous-path = Копировать предыдущий путь
diff-previous-path = Предыдущий путь
diff-copy-current-path = Копировать текущий путь
diff-current-path = Текущий путь
diff-size-gib = { $size } GiB
diff-size-mib = { $size } MiB
diff-size-kib = { $size } КиБ

diff-size-bytes =
    { $count ->
        [one] { $count } байт
        [few] { $count } байта
        [many] { $count } байт
       *[other] { $count } байт
    }

diff-cached-locally = Кэшировано локально
diff-download-required = Загрузить требуется
diff-git-lfs-status-unavailable = Статус Git LFS недоступен
diff-git-lfs-object = Объект Git LFS
diff-object = Объект { $oid }
diff-object-2 = Объект { $old } → { $oid }
diff-install-or-enable-git-lfs-to = Установить или включить Git LFS для восстановления хранимого объекта.
diff-the-working-file-contains-a-pointer = Рабочий файл содержит указатель. Загрузите объект перед тем, как восстановить его.
diff-gitcraft-could-not-verify-this-pointer = GitCraft не смог проверить этот указатель относительно проиндексированного и закоммиченного файла. Проверьте эти версии и любые расширения Git LFS.
diff-restore-the-working-file-to-replace = Восстановить рабочий файл, чтобы заменить его указатель на кэшируемое содержимое.
diff-download-this-revisions-object-to-the = Загрузить объект этой ревизии в локальный кэш.
diff-the-object-is-available-in-the = Объект доступен в кэше для этой ревизии.
diff-download-object = Загрузить объект
diff-restore-working-file = Восстановить рабочий файл
diff-reveal-working-file = Раскрыть рабочий файл
diff-file-exceeds-the-preview-limit = Файл превышает предел предварительного просмотра { $limit }
diff-binary-file = Двоичный файл
diff-after = После
diff-before = До
diff-load-preview-up-to-20-mib = Загрузить предварительный просмотр (до 20 Мб)
diff-the-file-no-longer-matches-the = Файл больше не соответствует предварительному просмотру кодировки. Перед сохранением снова проверьте формат.
diff-encoding = Кодирование
diff-keep-current-encoding = Сохранить текущее кодирование
diff-utf-8-with-bom = UTF-8 с БОМ
diff-line-endings = Конечные символы строк
diff-keep-normal-save-behavior = Сохранять обычное поведение сохранения
diff-convert-all-to-lf = Преобразовать все в LF
diff-convert-all-to-crlf = Преобразовать все в CRLF

diff-only-the-line-endings-changed =
    Изменились только окончания строк. Каждая строка отображается как неизмененная.
    { $old ->
        [crlf] CRLF
        [lf] LF
       *[mixed] Смешанные CRLF и LF
    } → { $new ->
        [crlf] CRLF
        [lf] LF
       *[mixed] Смешанные CRLF и LF
    }

diff-preview = Предварительный просмотр
diff-review-file-format = Формат файла обзора
diff-file-format-preview-unavailable = Предпросмотр формата файла недоступен

diff-file-format-summary =
    { $file }

    Декодер хранилища · { $decoder }
    Новые строки редактора · { $editor_endings }

    На диске
    { $original_encoding } · { $original_lines } · { $original_bytes ->
        [one] { $original_bytes } байт
        [few] { $original_bytes } байта
        [many] { $original_bytes } байт
       *[other] { $original_bytes } байт
    }

    После сохранения
    { $output_encoding } · { $output_lines } · { $output_bytes ->
        [one] { $output_bytes } байт
        [few] { $output_bytes } байта
        [many] { $output_bytes } байт
       *[other] { $output_bytes } байт
    }

diff-preview-file-format = Формат файла предварительного просмотра
diff-save-reviewed-format = Сохранить формат просмотра
diff-the-editor-changed-review-the-file = Редактор изменился. Пересмотрите формат файла снова.
diff-saved = Сохраненный { $name }
diff-save-this-file-as-utf-8 = Сохранить этот файл в UTF-8?
diff-the-current-encoding-cannot-represent-every = Текущая кодировка не может отобразить все символы. Оригинальный файл не изменен. Преобразовать этот файл в UTF-8 с маркером порядка байтов для сохранения текста?
diff-save-as-utf-8 = Сохранить как UTF-8
diff-some-bytes-could-not-be-decoded = Некоторые байт не удалось декодировать. Перед редактированием выберите правильную кодировку хранилища.
diff-back-to-commit-details-esc = Вернуться к деталям коммита (Esc)
diff-back-to-comparison-esc = Назад к сравнению (Esc)
diff-back-to-working-changes-esc = Вернуться к рабочим изменениям (Esc)
diff-unstage-file = Убрать файл из индекса
diff-stage-file = Добавить файл в индекс
diff-binary = Двоичный
diff-previous-change = Предыдущее изменение
diff-next-change = Следующее изменение
diff-previous-change-shortcut = Предыдущее изменение ({ $shortcut })
diff-next-change-shortcut = Следующее изменение ({ $shortcut })
diff-diff-view = Просмотр различий
diff-file-view = Просмотр файлов
diff-hunk-view = Просмотр фрагментов
diff-inline-view = Инлайн-просмотр
diff-split-view = Разделённый вид
diff-diff-display-settings = Настройки отображения различий
diff-display = Дисплей
diff-word-wrap = Перенос строки
diff-moved-to-line = Перенесено на строку { $line }
diff-moved-from-line = Перенесено из строки { $line }
diff-collapse-unchanged-lines = Свернуть неизмененные строки

diff-show-hidden-unchanged-lines =
    { $count ->
        [one] Показать { $count } неизменённую строку
        [few] Показать { $count } неизмененные строки
        [many] Показать { $count } неизмененных строк
       *[other] Показать { $count } неизмененных строк
    }

diff-diff-options = Опции различий
diff-whitespace = Пробелы
diff-show-all-whitespace-changes = Показать все изменения пробелов
diff-ignore-whitespace-at-line-ends = Игнорировать пробелы в конце строки
diff-ignore-changes-in-indentation-and-spacing = Игнорировать изменения в отступах и пробелах
diff-ignore-all-whitespace = Игнорировать все пробелы
diff-line-matching = Соответствие строк
diff-algorithm-git-default = По умолчанию Git
diff-algorithm-myers = Майерс
diff-algorithm-minimal = Минимальный
diff-algorithm-patience = Терпение
diff-algorithm-histogram = Гистограмма
diff-context-lines = Строки контекста
diff-reset-diff-options = Опции сброса различий
diff-preview-the-markdown = Предварительный просмотр Markdown
diff-show-the-markdown-code = Показать код Markdown
diff-find-in-file = Найти в файле
diff-lfs-locked-by-you = LFS заблокирована вами
diff-another-user = другой пользователь
diff-lfs-locked-by = LFS заблокирован { $owner }
diff-could-not-verify-lfs-lock = Не удалось проверить блокировку LFS
diff-checking-lfs-lock = Проверка блокировки LFS…
diff-lfs-read-only = LFS только для чтения
diff-lock-file = Заблокировать файл
diff-edit-in-working-directory = Изменить в рабочей папке
diff-edit-this-file = Изменить этот файл
diff-edit-the-working-folder-copy-of = Изменить копию этого файла в рабочей папке
diff-save-changes = Сохранить изменения
diff-save-ctrl-s = Сохранить (Ctrl+S)
diff-cancel = Отмена
diff-review-format = Формат обзора…
diff-blame = Blame
diff-history = История
diff-open-the-current-file-in-your = Открыть текущий файл в настроенном редакторе
diff-open-working-copy = Открыть рабочую копию
diff-this-file-does-not-exist-in = Этот файл не существует в рабочем каталоге.
diff-loading = Загрузка…
diff-this-diff-exceeded-the-hunk-limit = Это сравнение превысило предельный размер. Показано полное сравнение с действиями на уровне файла.
diff-find-in-modified = Найти в изменённом
diff-find-in-original = Найти в оригинале
diff-comparing = Сравнение…
diff-loading-diff = Загрузка diff…
diff-no-text-changes-to-show = Нет изменений текста для показа.

diff-show-unchanged-lines-above =
    { $count ->
        [one] Показать еще { $count } неизменную строку выше
        [few] Показать еще { $count } неизмененные строки выше
        [many] Показать еще { $count } неизмененных строк выше
       *[other] Показать еще { $count } неизмененных строк выше
    }

diff-show-unchanged-lines-below =
    { $count ->
        [one] Показать еще { $count } неизменную строку
        [few] Показать еще { $count } неизмененные строки
        [many] Показать еще { $count } неизмененных строк
       *[other] Показать еще { $count } неизмененных строк
    }

diff-stage-hunk = Индексировать фрагмент

diff-stage-lines =
    { $count ->
        [one] Индексировать { $count } строку
        [few] Индексировать { $count } строки
        [many] Индексировать { $count } строк
       *[other] Индексировать { $count } строк
    }

diff-discard-hunk = Отбросить фрагмент

diff-discard-lines =
    { $count ->
        [one] Отбросить { $count } строку
        [few] Отбросить { $count } строки
        [many] Отбросить { $count } строк
       *[other] Отбросить { $count } строк
    }

diff-stash-hunk = Отложить фрагмент
diff-stash-selected-lines = Отложить выбранные строки
diff-unstage-hunk = Отменить индексацию фрагмента

diff-unstage-lines =
    { $count ->
        [one] Отменить индексацию { $count } строки
        [few] Отменить индексацию { $count } строк
        [many] Отменить индексацию { $count } строк
       *[other] Отменить индексацию { $count } строк
    }

diff-stash-lines =
    { $count ->
        [one] Отложить { $count } строка
        [few] Отложить { $count } строки
        [many] Отложить { $count } строк
       *[other] Отложить { $count } строк
    }

diff-select-all-changes-in-hunk = Выбрать все изменения в "Ханке"
diff-clear-line-selection = Очистить выделение строки

diff-copy-lines =
    { $count ->
        [one] Копировать { $count } строку
        [few] Копировать { $count } строки
        [many] Копировать { $count } строк
       *[other] Копировать { $count } строк
    }

diff-copy-hunk = Скопировать фрагмент
diff-revert-hunk-in-working-tree = Отменить фрагмент в рабочем дереве

diff-revert-lines-in-working-tree =
    { $count ->
        [one] Вернуть { $count } строку в рабочем дереве
        [few] Вернуть { $count } строки в рабочем дереве
        [many] Возврат { $count } строк в рабочем дереве
       *[other] Возврат { $count } строк в рабочем дереве
    }

diff-apply-the-inverse-of-this-hunk = Применить обратное к этому хунку к вашей рабочей директории

diff-discard-lines-confirm =
    { $count ->
        [one] Отбросить { $count } строку?
        [few] Отбросить { $count } строки?
        [many] Отбросить { $count } строк?
       *[other] Отбросить { $count } строк?
    }

diff-discard-this-hunk = Отбросить этот фрагмент?
diff-discard = Отбросить
diff-these-changes-are-removed-from-the = Эти изменения удаляются из рабочей папки. Вы можете вернуть их с помощью Отменить.

diff-fold-line =
    { $action ->
        [unfold] Развернуть строку { $line }
       *[fold] Свернуть линию { $line }
    }

diff-go-to-sticky-line = Перейти к строке { $line }
diff-fold-all = Свернуть все
diff-unfold-all = Развернуть все
diff-side-by-side = Рядом
# Сравнение картинок, при котором новое изображение сдвигается поверх прежнего за разделитель.
diff-swipe = Свайп
# Сравнение картинок, при котором новое изображение плавно проступает поверх прежнего.
diff-onion-skin = Калька
# Сравнение картинок, которое выделяет пиксели, в которых две версии различаются.
diff-difference = Разница
# Панель «Изображение» для изменения картинки, рядом с панелями файла и различий.
diff-image-view = Изображение
# Как средство чтения с экрана называет разделитель свайпа и как его передвигать и перемещать изображение.
diff-swipe-position = Положение свайпа
diff-swipe-how-to = Перетащите, чтобы переместить разделитель, удерживайте Shift и перетащите, чтобы перемещать изображение, либо перейдите к нему и используйте клавиши со стрелками.
# Почему режимы «Свайп», «Калька» и «Разница» отключены, когда одной из версий картинки нет.
diff-needs-both-versions = Требуются обе версии
diff-fit = По размеру
diff-actual-size = Фактический размер
diff-show-one-image-pixel-per-screen = Показать один пиксель изображения на пиксель экрана
diff-linked-zoom = Связанное масштабирование
diff-after-opacity = После непрозрачности
diff-drag-to-pan-both-images = Перетащите, чтобы показать оба изображения
diff-drag-to-pan = Перетащите, чтобы перемещать
# Насколько большая разница по цветовому каналу ещё считается неизменной в режиме «Разница».
diff-image-sensitivity = Чувствительность
diff-image-sensitivity-tip = Насколько должен отличаться пиксель, чтобы считаться изменённым. Чем ниже, тем строже.
# Показывается, пока две версии картинки сравниваются вне потока интерфейса.
diff-comparing-images = Сравнение изображений…

# Насколько изменилась картинка: $count пикселей, $percent процентов.
diff-image-pixels-changed =
    { $count ->
        [one] Изменился { $count } пиксель ({ $percent } %)
        [few] Изменилось { $count } пикселя ({ $percent } %)
        [many] Изменилось { $count } пикселей ({ $percent } %)
       *[other] Изменилось { $count } пикселей ({ $percent } %)
    }

diff-images-identical = Изображения идентичны.
diff-image-different-sizes = У изображений разные размеры; области за пределами совпадающей части считаются изменёнными.
diff-image-compared-reduced = Сравнение выполнено в уменьшенном размере.
diff-could-not-compare-images = Не удалось сравнить эти изображения: { $error }
# Показывается, когда пикселей в картинке слишком много, чтобы сравнивать их по отдельности.
diff-image-too-large = Изображение размером { $width } × { $height } пикселей слишком велико для отображения
diff-no-image = Нет изображения
diff-loading-image = Загрузка изображения…
diff-could-not-preview-this-image = Не удалось просмотреть это изображение
diff-json-syntax-error = Ошибка синтаксиса JSON. { $error }
diff-synchronize-scrolling = Синхронизация прокрутки
diff-resize-comparison-panes = Изменение размера панелей сравнения
diff-original = Оригинал
diff-modified = Изменено
diff-cursor-undo = Отмена курсора
diff-cursor-redo = Повтор курсора
diff-copy-with-syntax-highlighting = Копировать с подсветкой синтаксиса
diff-previous = Предыдущий
diff-previous-match-shift-enter = Предыдущий матч (Shift+Enter)
diff-next = Следующий
diff-next-match-enter = Следующий матч (Enter)
diff-match-case = Совпадение регистра
diff-word = Слово
diff-match-whole-word = Соответствие целого слова
diff-use-regular-expression = Использовать регулярное выражение
diff-invalid-regular-expression = Неверное регулярное выражение
diff-no-matches = Нет соответствий
diff-close-find = Закрыть поиск
diff-go-to-line-hint = Строка (1–{ $lines }) или строка:столбец
diff-enter-a-line-from-1-to = Введите строку от 1 до { $lines }
diff-close-go-to-line = Закрыть Перейти к строке
diff-open-a-text-file-to-go-to = Открыть текстовый файл для перехода к строке
diff-replace = Заменить
diff-show-replacement-controls = Показать элементы управления заменой
diff-replace-with = Заменить следующим текстом:
diff-replace-match = Заменить соответствие
diff-replace-all = Заменить все
diff-the-result-would-be-larger-than = Результат будет больше 8 МБ, поэтому ничего не было заменено.
diff-copy = Копировать
diff-select-all = Выбрать все
diff-diff-overview = Обзор diff
diff-minimap = Миникарта
diff-minimap-status = Слева зеленые метки — добавления, синие метки — изменения, красные метки — удаления. Две полосы справа показывают сначала проиндексированные изменения, затем незаиндексированные изменения.
diff-gutter-staged = Проиндексированное изменение. Щелкните правой кнопкой мыши, чтобы отложить его кусок.
diff-gutter-unstaged = Незаиндексированное изменение. Щелкните правой кнопкой мыши для действий с куском.
diff-gutter-hunk = Фрагмент { $number }
diff-more-unicode-characters-in-this-file = Больше Unicode-символов в этом файле. Показываем первые 1000 совпадений.
diff-invisible-unicode-character-u = Невидимый символ Юникод U+{ $code }
diff-unicode-character-u-resembles = Юникод U+{ $code } похож на { $other }
diff-unicode-character-u-resembles-u = Символ Unicode U+{ $code } похож на U+{ $other }
diff-outline = Обзор
diff-filter-symbols = Декларации и заголовки фильтров
diff-outline-empty = Нет соответствующих заявлений или заголовков.
diff-outline-limit = Показаны результаты с первых { $count } записей.
diff-outline-entry = { $line }  { $label }
diff-search-every-line = Все линии
diff-search-deletions = Удаленные строки
diff-search-additions = Добавленные строки
diff-search-context = Неизмененные строки
diff-inline-blame = Инлайн Blame
diff-inline-blame-paused = Инлайн blame приостановлен, пока в этом файле есть несохраненные изменения.
diff-inline-blame-stale = Blame больше не соответствует этому файлу. Обновите diff, чтобы повторить попытку.
diff-json-compare = Сравнение значений JSON
diff-json-invalid = Обе версии должны содержать действительные JSON. Используйте текстовое diff для просмотра этих изменений.
diff-json-same = Проанализированные значения JSON совпадают. Проверьте текстовое отличие на наличие дубликатов ключей и различий в точности числа.
diff-json-shortened = ... Открыть текстовый диф для просмотра оставшихся изменений.

diff-json-result =
    Каждый путь показывает предыдущее значение (-) и новое значение (+). Массивы используют позицию. Дубликаты ключей используют последнее значение.

    { $changes }

diff-external-update = Файл изменен вне GitCraft или не может быть проверен. Проверьте версию на диске перед сохранением.
diff-copy-unsaved = Копировать несохраненный текст
diff-reload-working = Перезагрузить с диска
diff-format-buffer = Форматирование с помощью внешнего инструмента
diff-formatter-error = Форматирование не удалось
diff-formatter-unchanged = Форматировщик возвращает тот же текст.
diff-formatter-title = Предварительный просмотр форматированного текста
diff-formatter-review = Просмотрите форматированный текст. Применение его изменяет черновой текст. Сохраните отдельно для записи файла.
diff-formatter-apply = Применить к черновику
diff-formatter-final-newline = присутствует конечный символ новой строки
diff-formatter-no-final-newline = нет конечного символа новой строки
diff-formatter-endings = LF × { $lf }, CRLF × { $crlf }, { $final_break }
diff-formatter-endings-before = Текущие окончания строк: { $details }
diff-formatter-endings-after = Форматированные концовки строк: { $details }
diff-ignore-blank-lines = Игнорировать изменения в пустых строках
diff-character-marks = Выделение измененных символов в словах
diff-recovery-found = GitCraft обнаружил несохраненный черновой вариант этого файла. Восстановление его оставляет файл на диске без изменений.
diff-recovery-restore = Восстановить черновик
diff-recovery-remove = Удалить сохраненный черновик
diff-recovery-unavailable = Черновик резервной копии недоступен. Другое окно может редактировать этот файл, или резервная копия не была записана.
diff-recovery-conflict = Файл на диске изменился. Перед закрытием черновика скопируйте текст ниже. GitCraft сохранит версию на диске.
diff-recovery-loading = Проверка на наличие несохраненного чернового текста…
diff-recovery-cleanup = GitCraft не смог удалить резервную копию. Переоткройте файл, чтобы просмотреть сохраненный черновой вариант, или попробуйте удалить его снова.
diff-recovery-retry = Повторить резервное копирование черновика
diff-structure-title = Структурные изменения в { $file } году
diff-structure-limit = Сравнение файлов до 1 МБ на версию.
diff-compare-toml = Сравнение значений TOML
diff-compare-json-lines = Сравнить JSON строки
diff-compare-blocks = Сравнить декларации
diff-json-lines-invalid = Каждая строка в обоих файлах должна содержать одно значение JSON.

diff-json-lines-result =
    Первый номер пути - это индекс записи, начинающийся с нуля. Предыдущие значения используют -, а новые значения - +. Дубликаты ключей используют последнее значение.

    { $changes }

diff-toml-limit = Слишком много записей TOML или их пути слишком длинны. Используйте вместо этого текстовое diff.
diff-toml-invalid = Обе версии должны содержать действительные TOML.
diff-toml-same = Проанализированные TOML-значения совпадают. Комментарии и порядок ключей игнорируются.

diff-toml-result =
    Каждый путь показывает предыдущее значение (-) и новое значение (+). Индексы массива начинаются с нуля.

    { $changes }

diff-structure-source-limit = Сравнение до 20000 строк за версию с не более чем 2000 байт в строке.
diff-structure-no-blocks = Нет распознанных именованных блоков. Проверьте текстовое diff.
diff-structure-order = Порядок выступлений был изменен.
diff-structure-other = Текст или макет вне распознанных блоков изменились.
diff-structure-same-blocks = Распознанные декларации совпадают. Проверьте текст diff для подробностей.

diff-structure-blocks =
    Диапазоны предыдущих (-) и новых (+) строк для измененных деклараций. Это резюме распознает именованные блоки с открывающимися скобками в строке декларации. Сравнивает их текст, включая форматирование.

    { $changes }

diff-hunk-only-line-endings =
    Изменились только окончания строк.
    { $old ->
        [crlf] CRLF
        [lf] LF
       *[mixed] Смешанные CRLF и LF
    } → { $new ->
        [crlf] CRLF
        [lf] LF
       *[mixed] Смешанные CRLF и LF
    }
