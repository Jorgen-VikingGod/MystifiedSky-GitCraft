ai-your-draft-changed-while-this-was =
    { "" }

    Ваш черновик изменился, пока он генерировался.

ai-generated-commit-message = Сгенерированное сообщение коммита
ai-use-generated-message = Использовать генерируемое сообщение
ai-the-ai-size-limit-was-reached = Был достигнут предельный размер AI. GitCraft подготовил резюме из измененных файлов.

ai-your-stash-title-changed-while-this =
    { $text }

    Заголовок вашего stash изменился во время его создания.

ai-generated-stash-title = Сгенерированный заголовок stash
ai-use-generated-title = Использовать генерируемое название

ai-generated-using-your-selected-ai-connection =
    { $text }

    Сгенерировано с помощью выбранного вами соединения AI. Просмотрите результат перед использованием.

ai-create-commits-button =
    { $count ->
        [one] Создать { $count } Коммит
        [few] Создать { $count } Коммита
        [many] Создать { $count } Коммитов
       *[other] Создать { $count } Коммитов
    }

ai-create-commits-list =
    { $list }

    Вы можете отменить это с помощью Отменить.

ai-create-commits-title =
    { $count ->
        [one] Создать { $count } коммит?
        [few] Создать { $count } коммита?
        [many] Создать { $count } коммитов?
       *[other] Создать { $count } коммитов?
    }

ai-the-request-returned-no-error-details = Запрос не возвратил никаких сведений об ошибке. Попробуйте еще раз или проверьте соединение в { core-ai-settings }.
ai-could-not-generate-a-commit-message = Не удалось сгенерировать сообщение коммита. { $error }
ai-checking-which-files-to-share = Проверка, какие файлы будут доступны…
ai-send-and-continue = Отправить и продолжить
ai-send-these-untracked-files-to-ai = Отправить эти неотслеживаемые файлы в AI?
ai-writing-a-commit-message = Написание сообщения коммита…
ai-naming-the-stash = Именование stash…
ai-grouping-your-changes-into-commits = Группировка изменений в коммиты…
ai-review-commit-ai-context = Просмотр контекста коммита с помощью ИИ
ai-close = Закрыть
ai-preset-name = Имя предварительной настройки
ai-instructions = Инструкции
ai-ai-instruction-preset = AI инструкция предварительно установленная
ai-save-preset = Сохранить пресет
ai-an-instruction-preset-already-has-that = У этого функционала уже существует пресет с таким именем.
ai-delete-preset = Удалить предварительное настройку
ai-explain-again = Объясните снова
ai-explain = Объяснить: { $summary }
ai-explaining-the-commit = Объяснение коммита…
ai-what-changes = Что изменилось с { $branch }
ai-explaining = Объясняя { $branch }…
ai-no-branch-to-compare-with = Ветка для сравнения не существует
ai-commit-or-stash-your-working-changes = Сначала закоммитьте или отложите ваши рабочие изменения, чтобы пересобрать только эти коммиты.

ai-recompose-commits-text =
    { $count ->
        [one] Будет отменён { $count } последний коммит текущей ветки. Изменения останутся в рабочей папке, и ИИ составит из них новые коммиты. Перед подтверждением можно проверить результат. Команда «{ app-undo }» восстановит исходную историю.
        [few] { $count } самых последних фиксации на этом ответвлении отменяются (их изменения остаются в рабочей папке) и снова компонируются в новые фиксации с помощью AI. Вы можете просмотреть результат до того, как он будет фиксирован, и { app-undo } возвращает изначальные фиксации.
        [many] { $count } самых последних фиксаций на этом ответвлении отменяются (их изменения остаются в рабочей папке) и снова компонируются в новые фиксации с помощью AI. Вы можете просмотреть результат до того, как он будет фиксирован, и { app-undo } возвращает изначальные фиксации.
       *[other] { $count } самых последних фиксаций на этом ответвлении отменяются (их изменения остаются в рабочей папке) и снова компонируются в новые фиксации с помощью AI. Вы можете просмотреть результат до того, как он будет фиксирован, и команда Отменить возвращает изначальные фиксации.
    }

ai-recompose = Рекомпоновать

ai-recompose-commits-title =
    { $count ->
        [one] Рекомпоновать { $count } коммит с помощью ИИ?
        [few] Рекомпоновать { $count } коммита с помощью ИИ?
        [many] Рекомпоновать { $count } коммитов с помощью ИИ?
       *[other] Рекомпоновать { $count } коммитов с помощью ИИ?
    }

ai-explain-working-changes = Объяснить рабочие изменения
ai-explaining-the-working-changes = Объяснение внесенных изменений…
ai-merging-both-sides = Слияние обеих сторон…
ai-writing-the-pull-request = Написание запроса на слияние…
