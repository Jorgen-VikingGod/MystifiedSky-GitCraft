agents-choose-a-coding-agent-in-preferences = Виберіть агент кодування за допомогою пункту меню Параметри > Зовнішні інструменти.
agents-this-session-has-an-invalid-resume = Цей сеанс має некоректний ідентифікатор відновлення.
agents-choose-powershell-in-terminal-preferences-to = Виберіть пункт PowerShell у Параметри термінала, щоб використовувати цей шлях до файла програми.
agents-no-saved-sessions = Немає збережених сеансів
agents-recent-saved-activity = Нещодавно збережена діяльність
agents-saved-turn-completed = Збережений хід завершено
agents-older-saved-activity = Стара збережена активність
agents-agent = Агент
agents-new-branch-name = Нова назва гілки
agents-start = Початок
agents-start-an-agent-session-in-a = Запустити сесію агента в новому робочому дереві
agents-start-an-agent-session-for-this = Почати сеанс агента для цієї проблеми
agents-adding-worktree = Додавання робочого дерева…
agents-open-a-repository-to-see-its = Відкрити репозиторій, щоб побачити його робочі дерева та збережені сесії кодування.
agents-coding-agent = Кодинговий агент
agents-worktrees = Робочі дерева
agents-filter-worktrees-and-sessions = Фільтрувати робочі дерева та сесії
agents-sort-as-git-lists-them = Впорядкувати: як їх перелічує Git
agents-sort-by-branch-name = Сортувати: за назвою гілки
agents-sort-latest-agent-activity-first = Впорядкувати: остання активність агента спочатку
agents-choose-coding-agent = Виберіть агент кодування
agents-agent-preferences = Параметри агента
agents-start-in-this-repositorys-terminal = Запустити у терміналі цього сховища
agents-more-agent-options = Більше параметрів агента
agents-choose-a-coding-agent = Виберіть агент кодування
agents-start-session = Почати сеанс { $agent }
agents-start-in-a-new-worktree-now = Почати в новому робочому дереві зараз
agents-start-in-new-worktree = Почати в новому робочому дереві…
agents-finding-saved-sessions = Пошук збережених сеансів…
agents-could-not-read-saved-sessions = Не вдалося прочитати збережені сеанси.
agents-no-recent-hook-reports = Немає останніх звітів про прив' язку
agents-enable-the-hook-for-claude-code = Увімкнути хук для Claude Code або Codex CLI, а потім перезапустити агента в його робочому дереві.
agents-agent-preferences-2 = Параметри агента
agents-no-matching-worktrees-or-sessions = Немає відповідних робочих дерев або сесій.
agents-codex-cli-and-claude-code-session = Журнал сеансів Codex CLI і Claude Code
agents-runs-in-the-terminal = { " " }· { $agent } запусків у терміналі.
agents-open-worktree = Відкрити робоче дерево
agents-view-working-changes = Переглянути зміни, що виконуються
agents-worktree-actions = Дії робочого дерева
agents-start-here = Почати { $agent } тут
agents-show-agent-terminal = Показати термінал агента
agents-no-terminal-is-running-in-this = У цьому робочому дереві не запущено термінал.
agents-copy-worktree-path = Скопіювати шлях робочого дерева
agents-view-changes = Переглянути зміни
agents-locked = Заблоковано
agents-no-file-changes = Без змін файлів
agents-changes-unavailable = Зміни недоступні
agents-loading-changes = Завантаження змін…
agents-running = Виконання
agents-waiting-for-you = Чекаю на тебе.
agents-asking-permission = Запит на дозвіл
agents-done = Виконано
agents-hook-report = Звіт про прив’ язку · { $when }

agents-reported-worktree-working-folder =
    Повідомлено { $recorded }
    Робоче дерево· { $path }
    Робоча папка · { $cwd }

agents-wants-to-use = Хоче використовувати { $tool }
agents-allow = Дозволити
agents-deny = Відхилити

agents-sessions =
    { $count ->
        [one] { $count } сеанс
        [few] { $count } сеанси
        [many] { $count } сеансів
       *[other] { $count } сеансів
    }

agents-session-history-reflects-activity-saved-by = Журнал сеансів відображає діяльність, збережену агентом.
agents-resume = Продовжити
agents-copy-resume-command = Копіювати команду відновлення
agents-copy-session-id = Скопіювати ідентифікатор сеансу
agents-resume-session = Продовжити сеанс

agents-browse-all-sessions =
    { $count ->
        [one] Навігація { $count } сеансом
        [few] Переглянути всі { $count } сеанси
        [many] Переглянути всі { $count } сеансів
       *[other] Переглянути всі { $count } сеансів
    }

agents-show-recent-sessions = Показати останні сеанси
agents-terminal = Термінал { $number }
agents-new-terminal = Новий термінал
agents-kill-this-terminal-session = Вбити цей сеанс термінала
agents-minimize-the-terminal = Мінімізувати термінал
agents-restore-the-terminal = Відновити термінал
agents-find-in-terminal-ctrl-shift-f = Знайти в терміналі (Ctrl+Shift+F)
agents-hide-the-terminal-ctrl = Сховати термінал (Ctrl+`)
agents-the-terminal-could-not-start = Не вдалося запустити термінал: { $error }
agents-the-shell-has-exited-open-a = Оболонка завершила роботу. Відкрийте новий термінал за допомогою +.
agents-input-not-sent = Вхід не надіслано: { $error }
agents-copy = Копіювати
agents-paste = Вставити
agents-clear = Очистити
agents-find-in-terminal = Знайти в терміналі
agents-no-match = Не знайдено відповідника
agents-previous-match-shift-enter = Попередній збіг (Shift+Enter)
agents-next-match-enter = Наступний збіг (Enter)
agents-close-terminal-search-esc = Закрити пошук у терміналі (Esc)
