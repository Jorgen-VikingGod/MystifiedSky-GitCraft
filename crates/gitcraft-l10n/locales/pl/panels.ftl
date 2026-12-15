panels-ai-notes = Notatki AI ({ $count })
panels-local-branches = Gałęzie lokalne
panels-remotes = Zdalne repozytoria
panels-worktrees = Drzewa robocze
panels-stashes = Schowki
panels-patches = Łatki
panels-pull-requests = Prośby o scalenie
panels-issues = Zgłoszenia
panels-teams-and-conflict-prevention = Zespoły i zapobieganie konfliktom
panels-tags = Tagi
panels-submodules = Podmoduły
panels-sidebar-sections = Sekcje paska bocznego
panels-choose-which-sections-appear-and-set = Wybierz, które sekcje mają się pojawiać i ustaw ich kolejność. Aktywne ostrzeżenia mogą przywrócić sekcję.

panels-move-section =
    { $direction ->
        [up] Przenieś { $section } w górę
       *[down] Przenieś { $section } w dół
    }

panels-reset-to-default = Reset do domyślnego ustawienia
panels-done = Gotowe
panels-collapse-panel-ctrl-j = Zwijanie panelu (Ctrl+J)
panels-agents = Agenci
panels-list = Lista
panels-loading = Ładowanie…
panels-viewing = Wyświetlanie
panels-customize-sidebar-sections = Dostosowywanie sekcji paska bocznego
panels-filter-ctrl-alt-f = Filtr (Ctrl + Alt + f)
panels-clean-up-local-branches = Oczyść lokalne oddziały
panels-local-heading = Lokalne
panels-add-a-remote = Dodaj repozytorium zdalne
panels-remote-heading = Zdalne
panels-fetch = Pobierz { $remote }
panels-remote-details-for = Szczegóły dotyczące zdalnego sterowania dla { $remote }
panels-open-remote = Otwórz zdalne: { $remote }
panels-hide-all-remote-branches = Ukryj wszystkie { $remote } oddziałów
panels-show-all-remote-branches = Pokaż wszystkie { $remote } oddziałów
panels-remove = Usuń { $remote }
panels-add-a-new-worktree = Dodaj nowe drzewo robocze
panels-worktrees-heading = Drzewa robocze
panels-main-worktree = główny drzewo robocze
panels-open-worktree = Otwórz drzewo robocze
panels-lock-worktree = Zablokuj drzewo robocze
panels-unlock-worktree = Odblokuj drzewo robocze
panels-remove-worktree = Usuń worktree
panels-remove-worktree-and-delete-branch = Usuń drzewo robocze i usuń gałąź…
panels-gitflow-settings = Ustawienia Gitflow
panels-start-feature = Rozpocznij Funkcję
panels-start-hotfix = Rozpocznij Hotfix
panels-start-release = Rozpocznij Release

panels-right-click-to-finish-gitflow =
    { $kind ->
        [feature] Kliknij prawym przyciskiem myszy, aby zakończyć tę funkcję
        [release] Kliknij prawym przyciskiem myszy, aby zakończyć tę wersję
       *[hotfix] Kliknij prawym przyciskiem myszy, aby zakończyć ten hotfix
    }

panels-finish = Zakończ { $branch }
panels-stop-tracking = Zatrzymaj śledzenie { $pattern }
panels-another-user = Inny użytkownik
panels-you = Ty
panels-locked-by = Zablokowane przez { $owner }
panels-unlock = Odblokuj { $file }
panels-force-unlock = Siłowe odblokowanie
panels-force-unlock-2 = Siłowe odblokowanie
panels-force-unlock-this-file = Wymusić odblokowanie tego pliku?
panels-remove-the-git-lfs-lock-on = Czy usunąć blokadę Git LFS na { $file }?
panels-could-not-verify-git-lfs-locks = Nie można zweryfikować blokad Git LFS.
panels-no-patterns-tracked-yet-right-click = Jeszcze nie śledzone wzorce. Kliknij prawym przyciskiem myszy na plik, aby śledzić jego typ z LFS.
panels-stashes-heading = Schowki
panels-patches-heading = ŁATKI
panels-save-uncommitted-changes-as-a-patch = Zapisz niezatwierdzone zmiany jako łatkę…
panels-apply-a-patch-file = Zastosuj plik poprawki…
panels-share-a-private-patch = Udostępnianie prywatnej łatki…
panels-teams-heading = Drużyny
panels-checking-for-conflicts = Sprawdzanie konfliktów…
panels-conflict-prevention-is-off-for-this = Zapobieganie konfliktom jest wyłączone dla tego repozytorium.
panels-merge-target = Merge target { $target }
panels-last-checked = Ostatnio sprawdzone  { $time }
panels-no-conflicts-in-the-committed-changes = Brak konfliktów w zatwierdzonych zmianach.
panels-potential-conflicts-in-committed-changes-pick = Potencjalne konflikty w zatwierdzonych zmianach. Wybierz plik, aby porównać oba podpowiedzi.
panels-compare = Porównaj
panels-compare-with = Porównaj { $file } z { $target }
panels-compare-2 = Porównaj { $file }
panels-tags-heading = Tagi
panels-add-submodule = Dodaj podmoduł
panels-submodules-heading = Podmoduły
panels-this-submodule-is-in-sync-with = Ten podmoduł jest zsynchronizowany z repozytorium.
panels-this-submodule-is-out-of-sync = Ten podmoduł jest niesynchronizowany z twoim repozytorium.
panels-your-submodule-directory-has-not-been = Twój katalog podmodułów nie został zainicjowany.
panels-this-submodule-has-a-conflict = Ten podmoduł ma konflikt.
panels-inspect-submodule = Inspekcja podmodułu
panels-open-submodule = Otwórz podmoduł: { $path }
panels-initialize = Zainicjuj { $path }
panels-update = Aktualizacja { $path }
panels-delete-this-submodule = Usuń ten podmoduł
panels-remove-2 = Usuń
panels-remove-local-changes-must-be-committed = Usunąć { $path }? Zmiany lokalne muszą być najpierw zatwierdzone, odłożone lub zrobione kopia zapasowych.
panels-remove-this-submodule = Usuń ten podmoduł?
panels-upstream-gone = Upstream zniknął
panels-hide-in-the-graph = Ukryj na grafie
panels-show-in-the-graph = Pokaż na grafie
panels-the-upstream-branch-no-longer-exists = Gałąź upstream { $upstream } nie istnieje lokalnie. Pobierz z czyszczeniem lub ustaw nowy upstream.
panels-checked-out = Aktualnie wybrana gałąź
panels-double-click-to-open-its-worktree = Kliknij dwukrotnie, aby otworzyć jego drzewo robocze
panels-double-click-to-check-out-and = Kliknij dwukrotnie, aby wyewidencjonować i szybko przenieść lokalną gałąź, jeśli jest w tyle
panels-double-click-to-checkout = Kliknij dwukrotnie, aby przełączyć

panels-hide-all =
    { $what ->
        [local] Ukryj wszystkie lokalne oddziały
        [remote] Ukryj wszystkie piloty
       *[tag] Ukryj wszystkie tagi
    }

panels-show-all =
    { $what ->
        [local] Pokaż wszystkie lokalne gałęzie
        [remote] Pokaż wszystkie repozytoria zdalne
       *[tag] Pokaż wszystkie tagi
    }

panels-local = Lokalne
panels-remote = Zdalne
panels-pull-requests-2 = Prośby o scalenie
panels-teams = Drużyny
panels-expand-panel-ctrl-j = Rozwiń panel (Ctrl+J)
panels-focus-section = Focus { $section } sekcja
panels-restore-sidebar-sections = Przywracanie sekcji paska bocznego
panels-no-matching-files = Brak pasujących plików.
panels-this-folder-is-empty = Ten folder jest pusty.
panels-loading-files = Ładowanie plików…
panels-all-changes = Wszystkie zmiany
panels-tracked-changes-only = Tylko śledzone zmiany
panels-keep-staged-changes = Zachowaj zmiany w indeksie
panels-untracked-files-only = Tylko nieśledzone pliki
panels-include-staged-unstaged-and-untracked-files = Obejmij pliki w indeksie, pliki poza indeksem i pliki nieśledzone.
panels-new-untracked-files-stay-in-the = Nowe nieśledzone pliki pozostają w folderze roboczym.
panels-stash-changes-and-new-files-while = Odłóż zmiany i nowe pliki, zachowując zmiany w indeksie.
panels-leave-tracked-edits-and-the-index = Zostaw śledzone zmiany i indeks na swoim miejscu.

panels-a-file-with-staged-and-unstaged =
    { "" }
    Plik z zmianami w indeksie i poza indeksem pojawia się w obu licznikach.

panels-discard-summary =
    { $count ->
        [one] Wpływ na { $count } plik
        [few] Wpływ na { $count } pliki
        [many] Wpływ na { $count } plików
       *[other] Wpływ na { $count } plików
    }

    W indeksie  { $staged }
    Poza indeksem  { $unstaged }
    Nieśledzone  { $untracked }{ $overlap }

    Użyj Undo lub kopii zapasowej do odrzucenia w Akcjach, aby przywrócić pliki.

panels-resolve-the-files-to-keep-the = Rozwiąż pliki, aby zachować ponownie zastosowane zmiany.
panels-stash-pop-stopped-on-conflicts = Stash pop zatrzymał się na konfliktach
panels-stash-apply-stopped-on-conflicts = Odłóż zastosowanie staszu na konfliktach
panels-resolve-the-files-on-the-new = Rozwiąż pliki na nowej gałęzi.
panels-stash-branch-stopped-on-conflicts = Stash branch zatrzymał się na konfliktach
panels-pull-completed-with-autostash-conflicts = Pociągnięcie zakończone konfliktami autostash
panels-the-upstream-changes-are-on-the = Zmiany w gałęzi pochodzą od autora. Rozwiąż lokalne zmiany, które Git ponownie zastosował.
panels-other-conflicts-remain = Pozostają inne konflikty
panels-stash-conflicts-resolved = Rozwiązano konflikty w Stash

panels-recovery-summary =
    { $scope ->
        [stash] Ścieżki staszu · { $unresolved } nierozwiązane · { $staged } w indeksie · { $unstaged } poza indeksem
       *[conflict] Ścieżki konfliktu · { $unresolved } nierozwiązane · { $staged } w indeksie · { $unstaged } poza indeksem
    }

panels-retained-stash = Zachowany stash · { $sha }· { $message }
panels-check-stashes-for-the-copy-git = Sprawdź Stashes dla kopii Git zapisanej po konflikcie.
panels-the-original-stash-is-absent-from = Oryginalny stash jest nieobecny na bieżącej liście stash.

panels-review-resolved-stash-paths =
    { $count ->
        [one] Przejrzyj { $count } rozwiązany plik i wszelkie inne zastosowane zmiany przed commitowaniem lub usuwaniem staszu.
        [few] Przejrzyj { $count } rozwiązane pliki i wszelkie inne zastosowane zmiany przed commitowaniem lub usuwaniem staszu.
        [many] Przejrzyj { $count } rozwiązanych plików i wszelkie inne zastosowane zmiany przed commitowaniem lub usuwaniem staszu.
       *[other] Przejrzyj { $count } rozwiązanych plików i wszelkie inne zastosowane zmiany przed commitowaniem lub usuwaniem staszu.
    }

panels-review-stash = Recenzja gry Stash
panels-dismiss = Odrzuć
panels-partially-staged = Częściowo w indeksie
panels-partially-staged-2 = { $path } (Częściowo w indeksie)

panels-partially-staged-this-file-has-staged =
    { "" }
    Częściowo w indeksie · Ten plik ma zmiany w indeksie i poza indeksem.

panels-collapse-all = Zwiń wszystko
panels-expand-all = Rozwiń wszystko

panels-file-changes-in-working-directory =
    { $count ->
        [one] { $count } zmiana pliku w katalogu roboczym
        [few] { $count } zmiany plików w katalogu roboczym
        [many] { $count } zmian plików w katalogu roboczym
       *[other] { $count } zmian plików w katalogu roboczym
    }

panels-view-changes = Wyświetl zmiany
panels-back-to-history = Powrót do historii
panels-move-to-bottom = Przesuń na dół
panels-move-to-right = Przenieś do prawej
panels-recompose-with-ai = Rekomponuj z AI
panels-sorted-by-path-click-to-sort = Posortowane według ścieżki (kliknij, aby posortować według statusu)
panels-sorted-by-status-click-to-sort = Posortowane według statusu (kliknij, aby posortować według ścieżki)
panels-path = Ścieżka
panels-tree = Drzewo
panels-resolve-the-conflicts-or-abort-the = Rozwiąż konflikty lub przerwij operację przed odrzuceniem zmian.
panels-checking-discard = Sprawdzanie zmian do odrzucenia…
panels-review-discard = Przeglądaj odrzucenie
panels-discard-all = Odrzuć wszystko
panels-discard-all-changes = Odrzucić wszystkie zmiany?
panels-cannot-preview-discard = Nie można wyświetlić odrzucenia
panels-check-again = Sprawdź ponownie
panels-close = Zamknij
panels-pulled-branch = Gałąź wyciągnięta
panels-stashed-local-changes = Lokalnie odłożone zmiany
panels-current-changes = Aktualne zmiany
panels-stashed-changes = Odłożone zmiany
panels-discard-all-changes-2 = Odrzuć wszystkie zmiany

panels-file-changes-on-branch =
    { $count ->
        [one] { $count } zmiana pliku na
        [few] { $count } zmiany plików na
        [many] { $count } zmian plików na
       *[other] { $count } zmian plików na
    }

panels-compose-commits-with-ai = Komponuj commity z AI
panels-conflicts-in-progress = Konflikty w toku

panels-file-conflicts-were-found =
    { $count ->
        [one] Wykryto konflikt plików
        [few] Znaleziono { $count } konflikty plików
        [many] Znaleziono { $count } konfliktów plików
       *[other] Znaleziono { $count } konfliktów plików
    }

panels-conflicted-files = Konfliktujące się pliki ({ $count })
panels-mark-all-resolved = Oznacz wszystko jako rozwiązane
panels-current = Aktualny
panels-incoming = Przychodzący
panels-take-current = Użyj bieżącej wersji ({ $branch })
panels-take-incoming = Użyj nadchodzącej wersji ({ $branch })
panels-open-in-the-merge-tool = Otwórz w narzędziu scalania
panels-mark-resolved = Oznacz jako rozwiązane
panels-filter-changed-files = Filtrowanie zmienionych plików
panels-clear = Wyczyść
panels-files-shown-of-total = { $label } ({ $shown } z { $total })
panels-unstaged-files = Pliki poza indeksem
panels-stage-all-including-hidden = Dodaj wszystkie zmiany, w tym pliki ukryte przez filtr
panels-stage-all = Dodaj wszystko do indeksu
panels-stage-all-changes = Dodaj wszystko do indeksu
panels-no-unstaged-changes = Brak zmian poza indeksem
panels-no-unstaged-files-match-the-filter = Brak plików poza indeksem pasujących do filtra
panels-working-directory-clean = Katalog roboczy czysty
panels-stage-file = Dodaj plik do indeksu
panels-staged-files = Pliki w indeksie
panels-unstage-all-including-hidden = Usuń z indeksu wszystkie zmiany, w tym pliki ukryte przez filtr
panels-unstage-all = Wycofaj wszystko z indeksu
panels-unstage-all-changes = Wycofaj wszystko z indeksu
panels-unstage-file = Wycofaj plik z indeksu
panels-no-staged-files-match-the-filter = Brak plików w indeksie pasujących do filtra
panels-commit = Commit
panels-patch = Patch
panels-stash = Odłóż
panels-amend-previous-commit-option = Zmienia poprzedni commit
panels-generate-a-commit-message-with-ai = Generowanie wiadomości commit z AI
panels-review-ai-context = Przegląd AI Context…
panels-could-not-generate-a-commit-message = Nie można wygenerować wiadomości commitu. { $error }
panels-copy-error = Błąd kopiowania
panels-ai-settings = Ustawienia AI
panels-share-your-uncommitted-changes-as-a = Udostępnij swoje niezapisane zmiany jako plik .patch, bez wysyłania gałęzi. Pliki nieśledzone muszą być najpierw dodane do indeksu. Każdy może je zastosować za pomocą GitCraft lub git apply.
panels-stash-title = Tytuł dla staszu
panels-name-the-stash-with-ai = Nazwij stasz z AI
panels-commit-options = Opcje commitu
panels-compose-with-ai = Komponuj z AI
panels-split-your-changes-into-focused-commits = Podziel swoje zmiany na skoncentrowane commity z AI
panels-explain-the-working-changes-with-ai = Wyjaśnij zmiany w pracy ze sztuczną inteligencją
panels-unavailable = Niedostępny
panels-git-default-key = Klucz domyślny Git
panels-off = Wyłączony
panels-author = Autor · { $author }
panels-this-amend-keeps-as-the-author = Ta zmiana zachowuje { $author } jako autora.
panels-signing = Podpisywanie · { $signing }

panels-effective-git-signing-configuration-for-this =
    Konfiguracja podpisu Git dla tego drzewa roboczego
    { $signing }

panels-reading-git-identity = Odczytywanie tożsamości Git…
panels-push-after-committing = Push po zatwierdzeniu
panels-co-authors = Współautorzy:
panels-adds-a-co-authored-by-line = Dodaje wiersz Co-authored-by dla każdej osoby (oddziel osoby przecinkami)
panels-name-email = Nazwa <email>, …
panels-skip-git-hooks = Pomiń Git hooks
panels-add-a-signed-off-by-trailer = Dodaj trailer Signed-off-by używając swojej tożsamości Git
panels-sign-off-dco = Dodaj potwierdzenie pochodzenia (DCO, Signed-off-by)
panels-amend-message-only = Zmień tylko wiadomość
panels-staged-unstaged-stay = { $staged } w indeksie · { $unstaged } poza indeksem pozostają
panels-commit-includes-the-staged-changes-unstaged = Commit zawiera zmiany z indeksu. Edycje poza indeksem i pliki nieśledzone pozostają w folderze roboczym.
panels-scope = Zakres
panels-waiting-for-git = Czekanie na Git
panels-no-tracked-changes-for-a-patch = Brak śledzonych zmian dla łatki
panels-save-patch = Zapisz łatkę
panels-no-changes-in-this-scope = Brak zmian w tym zakresie

panels-stash-changes-to-files =
    { $count ->
        [one] Stasz zmiany w { $count } pliku
        [few] Stasz zmiany w { $count } plikach
        [many] Stasz zmiany w { $count } plikach
       *[other] Stasz zmiany w { $count } plikach
    }

panels-resolve-conflicts-to-commit =
    { $count ->
        [one] Rozwiąż { $count } konflikt do commitu
        [few] Rozwiąż { $count } konflikty do commitu
        [many] Rozwiąż { $count } konfliktów do commitu
       *[other] Rozwiąż { $count } konfliktów do commitu
    }

panels-commit-and-merge = Zatwierdzanie i scalanie
panels-no-changes-to-commit = Brak zmian do commitu
panels-stage-files-to-commit = Dodaj pliki w indeksie do commitu
panels-type-a-message-to-commit = Wpisz wiadomość do commitu
panels-amend-previous-commit = Zmodyfikuj poprzedni commit
panels-amend-previous-commit-and-push = Zmiana poprzedniego zatwierdzenia i wypchnięcia

panels-commit-changes-to-files =
    { $count ->
        [one] Commit zmiany w { $count } pliku
        [few] Commit zmiany w { $count } plikach
        [many] Commit zmiany w { $count } plikach
       *[other] Commit zmiany w { $count } plikach
    }

panels-commit-changes-to-files-and-push =
    { $count ->
        [one] Zatwierdzanie zmian w { $count } pliku i wypychanie
        [few] Zatwierdzanie zmian w { $count } plikach i wypychanie
        [many] Zatwierdzanie zmian w { $count } plikach i wypychanie
       *[other] Zatwierdzanie zmian w { $count } plikach i ich wypychanie
    }

panels-wait-for-the-running-commit-to = Poczekaj na zakończenie bieżącego commita przed ponownym jego zatwierdzeniem.
panels-resolve-and-stage-every-conflicted-file = Rozwiąż i dodaj do indeksu każdy konfliktowy plik przed commitem.
panels-amend-a-published-commit = Zmienianie opublikowanego commita?
panels-this-commit-is-already-on-its = Ten commit znajduje się już na swojej gałęzi upstream. Zmiana go zmienia jego ID i może wymagać force push.
panels-amend-commit = Popraw commit
panels-filter-visible-files = Filtrowanie widocznych plików
panels-retry-folder-load = Spróbuj załadować folder
panels-submodule-at = Podmoduł na { $commit }
panels-this-path-contains-bytes-outside-utf = Ta ścieżka zawiera bajty spoza UTF-8 i nie może być otwarta.
panels-loading-commit = Ładowanie commit…
panels-commit-label = Commit:
panels-copy-commit-sha = Kopiuj commit sha
panels-close-esc = Zamknij (Esc)
panels-explain-this-commit-with-ai = Wyjaśnij ten commit z AI
panels-verified-signature = Zweryfikowany podpis
panels-bad-signature = Zły podpis
panels-valid-signature-unknown-trust = Prawidłowy podpis, nieznane zaufanie
panels-expired-signature = Wygasły podpis
panels-signature-key-expired = Klucz podpisu wygasł
panels-signature-key-revoked = Klucz podpisu odwołany
panels-signature-could-not-be-checked = Podpisu nie można było sprawdzić
panels-authored-date = Autor { $date }
panels-based-on = Oparty na
panels-parent = Rodzice
panels-more-parents = +{ $count } więcej
panels-compare-with-2 = Porównaj z innymi
panels-parent-2 = Rodzice { $number } · { $sha }
panels-delete-reviewed-stash = Usuń z recenzji Stash
panels-delete-the-saved-copy-after-reviewing = Usuń zapisaną kopię po przejrzeniu jej plików
panels-resolve-the-conflicts-first = Najpierw rozwiąż konflikty
panels-modified-count = { $count } zmodyfikowanych
panels-added-count = + { $count } dodanych
panels-deleted-count = − { $count } skreślono
panels-files = Pliki
panels-include-unchanged-files = Dołączaj niezmienione pliki
panels-browse-every-file-in-this-commit = Przeglądaj każdy plik w tym commitie, włączając pliki, które nie zostały zmienione
panels-loading-files-2 = Ładowanie plików…
panels-no-file-changes-to-show = Brak zmian plików do pokazania.
panels-the-stash-or-conflict-state-changed = Zmiana stanu odłożenia lub konfliktu. Przeanalizuj ponownie przed usunięciem.
panels-delete-the-saved-stash-after-reviewing = Usuń zapisany stash { $sha } ({ $message }) po przejrzeniu ponownie zastosowanych plików?
panels-delete-reviewed-stash-2 = Usuń przejrzany stash?
panels-delete-stash = Usuń Stash
panels-resolve-the-current-conflicts-before-deleting = Rozwiąż bieżące konflikty przed usunięciem zapisanego odłożenia.
panels-compare-with-upstream = Porównaj z upstream
panels-viewing-diff-between-a-commit-and = Przeglądanie różnic między commitem a WIP
panels-combined-changes = Połączone zmiany
panels-viewing-diff-between-2-commits = Przeglądanie różnic między 2 commitami
panels-close-comparison-esc = Zamknij porównanie (Esc)
panels-from = Z
panels-to = Do
panels-working-directory = Katalog roboczy
panels-copy = Skopiuj { $sha }
panels-the-upstream-is-a-local-branch = Upstream jest lokalnym oddziałem.
panels-comparison-uses-a-snapshot-of-fetch = Porównanie używa zrzutu { $remote }. Status pobierania, gdy został żądany: { $status }
panels-swap-endpoints = Zamień punkty końcowe

panels-files-changed =
    { $count ->
        [one] { $count } plik zmieniony
        [few] { $count } pliki zmienione
        [many] { $count } plików zmienionych
       *[other] { $count } plików zmienionych
    }

panels-clear-selection-esc = Wyczyść zaznaczenie (Esc)
panels-selected-commit-actions = Akcje dla wybranego commita
panels-interactive-rebase = Interaktywny Rebase

panels-drop-commits =
    { $count ->
        [one] Usuń { $count } commit
        [few] Usuń { $count } commity
        [many] Usuń { $count } commity
       *[other] Usuń { $count } commity
    }

panels-commits-selected =
    { $count ->
        [one] Wybrany { $count } commit
        [few] Wybranych { $count } commity
        [many] Wybranych { $count } commity
       *[other] Wybranych { $count } commity
    }

panels-select-consecutive-commits-to-see-their = Wybierz kolejne zatwierdzenia, aby zobaczyć ich połączone zmiany.
panels-commit-summary = Podsumowanie commita
panels-description = Opis
panels-no-spelling-suggestions = Brak sugestii pisowni
