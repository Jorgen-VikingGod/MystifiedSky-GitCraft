agents-choose-a-coding-agent-in-preferences = Выберите агент кодирования в Настройки > Внешние инструменты.
agents-this-session-has-an-invalid-resume = Этот сеанс имеет неверный id резюме.
agents-choose-powershell-in-terminal-preferences-to = Выберите PowerShell в настройках терминала, чтобы использовать этот путь к исполняемому файлу.
agents-no-saved-sessions = Нет сохраненных сеансов
agents-recent-saved-activity = Недавняя сохраненная активность
agents-saved-turn-completed = Сохраненный поворот завершен
agents-older-saved-activity = Более старая активность
agents-agent = Агент
agents-new-branch-name = Новое имя филиала
agents-start = Начало
agents-start-an-agent-session-in-a = Запустить сессию агента в новом рабочем дереве
agents-start-an-agent-session-for-this = Запустить сеанс агента для решения этой проблемы
agents-adding-worktree = Добавление рабочего дерева…
agents-open-a-repository-to-see-its = Откройте репозиторий, чтобы увидеть рабочие деревья и сохраненные сессии кодирования.
agents-coding-agent = Кодинговый агент
agents-worktrees = Рабочие деревья
agents-filter-worktrees-and-sessions = Фильтрация рабочих деревьев и сессий
agents-sort-as-git-lists-them = Сортировка: как их перечисляет Git
agents-sort-by-branch-name = Сортировка: по названию филиала
agents-sort-latest-agent-activity-first = Сортировка: активность агента по последнему времени
agents-choose-coding-agent = Выберите агент кодирования
agents-agent-preferences = Настройки агента
agents-start-in-this-repositorys-terminal = Запустить в терминале этого хранилища
agents-more-agent-options = Больше вариантов агентов
agents-choose-a-coding-agent = Выберите агента кодирования
agents-start-session = Начало { $agent } Сеанса
agents-start-in-a-new-worktree-now = Начать в новом рабочем дереве
agents-start-in-new-worktree = Начать в новом рабочем дереве…
agents-finding-saved-sessions = Поиск сохраненных сеансов…
agents-could-not-read-saved-sessions = Не удалось прочитать сохраненные сеансы.
agents-no-recent-hook-reports = Нет последних сообщений о ловушках
agents-enable-the-hook-for-claude-code = Включите хук для Claude Code или Codex CLI, затем перезапустите агента в его рабочем дереве.
agents-agent-preferences-2 = Настройки агента
agents-no-matching-worktrees-or-sessions = Соответствующие рабочие деревья или сессии не найдены.
agents-codex-cli-and-claude-code-session = История сеансов Codex CLI и Claude Code
agents-runs-in-the-terminal = { " " }· { $agent } работает в терминале.
agents-open-worktree = Открыть рабочее дерево
agents-view-working-changes = Показать рабочие изменения
agents-worktree-actions = Действия рабочего дерева
agents-start-here = Начать { $agent } здесь
agents-show-agent-terminal = Показать терминал агента
agents-no-terminal-is-running-in-this = В этом рабочем дереве не запущен терминал.
agents-copy-worktree-path = Копировать путь рабочего дерева
agents-view-changes = Просмотр изменений
agents-locked = Заблокировано
agents-no-file-changes = Нет изменений файлов
agents-changes-unavailable = Изменения недоступны
agents-loading-changes = Загрузка изменений…
agents-running = Работает
agents-waiting-for-you = Ожидание вас
agents-asking-permission = Запрос разрешения
agents-done = Сделано
agents-hook-report = Отчет о крючке · { $when }

agents-reported-worktree-working-folder =
    Сообщается { $recorded }
    Worktree· { $path }
    Рабочая папка · { $cwd }

agents-wants-to-use = Хочет использовать { $tool }
agents-allow = Разрешить
agents-deny = Отклонить

agents-sessions =
    { $count ->
        [one] { $count } сессия
        [few] { $count } сессии
        [many] { $count } сессий
       *[other] { $count } сессий
    }

agents-session-history-reflects-activity-saved-by = Журнал сеансов отражает деятельность, сохраненную агентом.
agents-resume = Возобновить
agents-copy-resume-command = Команда копирования возобновления
agents-copy-session-id = Копировать идентификатор сессии
agents-resume-session = Возобновить сессию

agents-browse-all-sessions =
    { $count ->
        [one] Просмотреть сеансы ({ $count })
        [few] Просмотреть все { $count } сессии
        [many] Просмотреть все { $count } сессий
       *[other] Просмотреть все { $count } сессий
    }

agents-show-recent-sessions = Показать последние сессии
agents-terminal = Терминал { $number }
agents-new-terminal = Новый терминал
agents-kill-this-terminal-session = Завершить сессию терминала
agents-minimize-the-terminal = Минимизация терминала
agents-restore-the-terminal = Восстановить терминал
agents-find-in-terminal-ctrl-shift-f = Найти в терминале (Ctrl+Shift+F)
agents-hide-the-terminal-ctrl = Скрыть терминал (Ctrl+`)
agents-the-terminal-could-not-start = Не удалось запустить терминал: { $error }
agents-the-shell-has-exited-open-a = Оболочка завершена. Откройте новый терминал с помощью +.
agents-input-not-sent = Ввод не отправлен: { $error }
agents-copy = Копировать
agents-paste = Вставить
agents-clear = Очистить
agents-find-in-terminal = Найти в терминале
agents-no-match = Не найдено совпадений
agents-previous-match-shift-enter = Предыдущий матч (Shift+Enter)
agents-next-match-enter = Следующий матч (Enter)
agents-close-terminal-search-esc = Закрыть поиск терминала (Esc)
