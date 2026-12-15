ai-your-draft-changed-while-this-was =
    { "" }

    Під час створення цього чернетки ваш чернетковий текст змінився.

ai-generated-commit-message = Сгенероване повідомлення про коміт
ai-use-generated-message = Використовувати сформовані повідомлення
ai-the-ai-size-limit-was-reached = Досягнуто обмеження розміру AI. GitCraft підготував резюме зі змінених файлів.

ai-your-stash-title-changed-while-this =
    { $text }

    Назва вашого stash змінилася під час його генерації.

ai-generated-stash-title = Сгенерований заголовок stash
ai-use-generated-title = Використовувати згенерований заголовок

ai-generated-using-your-selected-ai-connection =
    { $text }

    Створено за допомогою вашого вибраного з’ єднання з штучним інтелектом. Перегляньте результат перед використанням.

ai-create-commits-button =
    { $count ->
        [one] Створити { $count } Коміт
        [few] Створити { $count } Коміти
        [many] Створити { $count } Комітів
       *[other] Створити { $count } Комітів
    }

ai-create-commits-list =
    { $list }

    Цю дію можна скасувати командою «{ app-undo }».

ai-create-commits-title =
    { $count ->
        [one] Створити { $count } коміт?
        [few] Створити { $count } коміти?
        [many] Створити { $count } комітів?
       *[other] Створити { $count } комітів?
    }

ai-the-request-returned-no-error-details = Запит не повернув жодних відомостей про помилку. Спробуйте ще раз або перевірте з’ єднання у { core-ai-settings }.
ai-could-not-generate-a-commit-message = Не вдалося згенерувати повідомлення про коміт. { $error }
ai-checking-which-files-to-share = Перевірка, які файли слід поділити…
ai-send-and-continue = Надіслати і продовжити
ai-send-these-untracked-files-to-ai = Надіслати ці невідстежені файли до ШІ?
ai-writing-a-commit-message = Написання повідомлення про коміт…
ai-naming-the-stash = Назвати stash…
ai-grouping-your-changes-into-commits = Групування ваших змін у коміти…
ai-review-commit-ai-context = Перегляд контексту коміту AI
ai-close = Закрити
ai-preset-name = Ім'я пресету
ai-instructions = Інструкції
ai-ai-instruction-preset = Налаштування інструкції AI
ai-save-preset = Зберегти пресет
ai-an-instruction-preset-already-has-that = Звичайна інструкція вже має таку назву для цієї можливості.
ai-delete-preset = Видалити Налаштування
ai-explain-again = Пояснити ще раз
ai-explain = Пояснення: { $summary }
ai-explaining-the-commit = Пояснити коміт…
ai-what-changes = Що змінює { $branch }
ai-explaining = Пояснити { $branch }…
ai-no-branch-to-compare-with = Немає гілки для порівняння
ai-commit-or-stash-your-working-changes = Спочатку зафіксуйте або відкладіть свої робочі зміни, щоб лише ці коміти були рекомпоновані.

ai-recompose-commits-text =
    { $count ->
        [one] Буде скасовано { $count } останній коміт цієї гілки. Зміни залишаться в робочій теці, і ШІ перегрупує їх у нові коміти. Перед створенням комітів можна переглянути результат. Дія «{ app-undo }» відновить початкові коміти.
        [few] Будуть скасовані { $count } найновіші коміти цієї гілки. Зміни залишаться в робочій теці, а ШІ сформує з них нові коміти. Перед підтвердженням можна переглянути результат. Команда «{ app-undo }» відновить початкові коміти.
        [many] Буде скасовано { $count } найновіших комітів цієї гілки. Зміни залишаться в робочій теці, а ШІ сформує з них нові коміти. Перед підтвердженням можна переглянути результат. Команда «{ app-undo }» відновить початкові коміти.
       *[other] Кількість найновіших комітів цієї гілки для скасування: { $count }. Зміни залишаться в робочій теці, а ШІ сформує з них нові коміти. Перед підтвердженням можна переглянути результат. Команда «{ app-undo }» відновить початкові коміти.
    }

ai-recompose = Перекомпонувати

ai-recompose-commits-title =
    { $count ->
        [one] Рекомпонувати { $count } коміт з AI?
        [few] Рекомпонувати { $count } коміти з AI?
        [many] Рекомпонувати { $count } комітів з AI?
       *[other] Рекомпонувати { $count } комітів з AI?
    }

ai-explain-working-changes = Пояснити зміни, що виконуються
ai-explaining-the-working-changes = Пояснення робочих змін…
ai-merging-both-sides = Об' єднання з обох сторін…
ai-writing-the-pull-request = Створення запиту на злиття…
