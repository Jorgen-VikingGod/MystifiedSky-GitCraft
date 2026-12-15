commands-select-a-commit-before-creating-a = Wybierz commit przed utworzeniem tagu.
commands-git-signs-all-tags = Git podpisuje wszystkie tagi
commands-git-signs-annotated-tags = Git sygnalizuje adnotowane tagi
commands-git-tag-signing-is-off = Podpisywanie tagów Git jest wyłączone
commands-gits-default-key = Domyślny klucz Git

commands-commit-signing-on-open =
    Commit { $sha }
    { $summary }

    Podpis na otwartym · { $signing }

commands-the-local-branch-is-no-longer = Lokalny oddział { $name } nie jest już dostępny.
commands-has-no-upstream-branch-configured = { $name } nie ma skonfigurowanej gałęzi upstream.
commands-the-upstream-is-missing-locally-fetch = Upstream { $upstream } jest brakujący lokalnie. Pobierz jego repozytorium zdalne lub zaktualizuj upstream gałęzi.
commands-unresolved-gitlink-conflict = Nierozwiązany konflikt gitlink
commands-no-checkout = Brak checkoutu
commands-checkout-has-local-changes = Checkout zawiera lokalne zmiany
commands-checkout-is-clean = Checkout jest czysty
commands-checkout-status-unavailable = Status checkoutu niedostępny

commands-path-configured-url-recorded-in-parent =
    Ścieżka { $file }
    Konfigurowana URL { $url }

    Zarejestrowane w rodziczym HEAD { $recorded }
    Staged w rodziczym indeksie { $staged }
    Przełączono { $checked_out }
    { $status }

commands-submodule-details = Szczegóły podmodułu
commands-leave-empty-to-inspect-only = Pozostaw puste, aby sprawdzić tylko
commands-new-remote-url = Nowy zdalny adres URL
commands-close = Zamknij
commands-review-url-change = Przejrzyj URL Change
commands-git-will-also-synchronize-the-remote = Git zsynchronizuje również zdalny adres URL dla tego zarejestrowanego podmodułu.
commands-git-will-use-the-new-url = Git użyje nowego adresu URL przy następnym zainicjowaniu tego podmodułu.

commands-gitmodules-submodule-url-current-new-the =
    { "." }gitmodules · submodule.{ $name }.url

    Aktualny
    { $url }

    Nowy
    { $new_url }

    { $sync }
    Zarejestrowana wersja i pliki robocze pozostają bez zmian.

commands-review-submodule-url-change = Przejrzyj zmianę adresu URL podmodułu
commands-update-url = Aktualizacja adresu URL
commands-copied-to-clipboard = Skopiowano do schowka

commands-name-already-exists =
    { $kind ->
        [branch] Gałąź { $name } już istnieje.
       *[tag] Tag { $name } już istnieje.
    }

commands-create-branch-2 = Utwórz gałąź
commands-create-branch-here = Utwórz oddział tutaj
commands-branch-name = Nazwa gałęzi
commands-create-annotated-tag = Utwórz tag anotowany
commands-create-tag-2 = Utwórz tag
commands-reading-the-target-commit-and-tag = Odczytywanie docelowych ustawień commit i tag signing…
commands-annotation-message = Komunikat adnotacji
commands-annotation-message-optional = Wiadomość z adnotacją (opcjonalnie)
commands-tag-name = Nazwa tagu
commands-enter-an-annotation-message = Wprowadź wiadomość z adnotacją.
commands-new-branch-name = Nowa nazwa gałęzi
commands-rename = Zmień nazwę { $name }
commands-rename-2 = Zmień nazwę
commands-create-branch-from-stash = Tworzenie gałęzi ze stash
commands-stash-changes-and-keep-staged = Odłóż zmiany, zachowując zmiany w indeksie
commands-stash-untracked-files-only-2 = Odłóż tylko nieśledzone pliki
commands-stash-changes = Zmiany w Stash
commands-stash-title-optional = Tytuł staszu (opcjonalnie)
commands-set-an-upstream-branch-before-pulling = Ustaw gałąź upstream przed pociągnięciem.
commands-choose-the-remote-branch-this-local = Wybierz gałąź zdalną, z której ta gałąź lokalna ma pobrać.
commands-choose-upstream = Wybierz upstream
commands-set-an-upstream-branch = Ustaw gałąź upstream?
commands-compare-with-upstream = Porównaj z upstream
commands-reading-the-local-and-upstream-branch = Czytanie lokalnych i upstreamowych porad dotyczących gałęzi…
commands-fetch-a-remote-to-list-its = Pobierz odległość, aby wyświetlić gałęzie.
commands-stop-tracking = Zatrzymaj śledzenie
commands-remote-branch-2 = Odległa gałąź
commands-choose-an-upstream-for = Wybierz upstream dla { $branch }.
commands-authors = Autorzy
commands-name-or-email-one-per-line = Nazwa lub e-mail, po jednym na wiersz
commands-committer-date-from-utc = Data zatwierdzenia od (UTC)
commands-committer-date-through-utc = Data zatwierdzenia do (UTC)
commands-file-or-folder-path = Ścieżka pliku lub folderu
commands-changes-containing = Zmiany zawierające
commands-added-or-removed-lines-matching-a = Dodano lub usunięto linie pasujące do wyrażenia regularnego
commands-added-or-removed-text = Dodano lub usunięto tekst
commands-content-search = Wyszukiwanie treści
commands-filter-commit-history = Filtrowanie historii commitów
commands-search-the-selected-branches-across-their = Przeszukaj wybrane gałęzie w całej ich historii. Wprowadź jednego autora na linię, aby dopasować dowolny z nich.
commands-save-filter = Zapisz filtr…
commands-enter-at-least-one-history-filter = Przed zapisaniem wprowadź co najmniej jeden filtr historii.
commands-saved-filters = Zapisane filtry…
commands-apply-filters = Zastosuj filtry
commands-filter-name = Nazwa filtra
commands-save-and-apply = Zapisz i zastosuj
commands-save-history-filter = Zapisz historię filtru
commands-enter-a-filter-name-of-1 = Wprowadź nazwę filtra o długości od 1 do 80 znaków.
commands-that-name-already-exists-choose-another = Ta nazwa już istnieje. Wybierz inną nazwę lub usuń zapisany filtr.
commands-saved-filter = Zapisany filtr
commands-filters-are-saved-for-this-repository = Filtry są zapisywane dla tego repozytorium.
commands-saved-history-filters = Filtry zapisanej historii
commands-delete-saved-filter = Usuń zapisany filtr
commands-apply-filter = Zastosuj filtr
commands-remote-details = Remote details· { $name }
commands-reading-remote-destinations = Czytanie destynacji odległości…
commands-fetch = Pobierz
commands-tracking-branches = Śledzenie gałęzi
commands-no-local-branches-track-this-remote = Żadne lokalne gałęzie nie śledzą tego zdalnego.
commands-current = Aktualny
commands-tracks = śledzi
commands-missing-locally = Brakujące lokalnie
commands-edit-remote = Edytuj Odległość
commands-fetch-url = URL pobierania
commands-name = Nazwa
commands-push-url = URL wysyłania
commands-use-gits-configured-default = Użyj skonfigurowanego domyślnie Git'a
commands-save = Zapisz
commands-enter-a-fetch-url = Wprowadź URL pobierania.
commands-remove = Usuń { $name }?
commands-remove-2 = Usuń
commands-the-remote-and-its-remote-tracking = Zdalna gałąź i jej gałęzie śledzenia są usuwane z tego repozytorium. Nic na serwerze się nie zmienia.
commands-create-a-new-branch-from = Tworzenie nowej gałęzi z { $start }
commands-create-this-as-a-new-branch = Utwórz to jako nową gałąź z pobranego commita
commands-folder-for-the-worktree = Folder dla drzewa roboczego
commands-branch = Gałąź
commands-existing-branch-or-a-new-branch = Istniejąca gałąź lub nowa nazwa gałęzi
commands-a-worktree-is-a-second-working = Drzewo robocze to druga folder robocza dla tego samego repozytorium, z własną wybraną gałęzią.
commands-create-worktree = Utwórz drzewo robocze
commands-checking-the-folder-and-branch = Sprawdzanie folderu i gałęzi…
commands-worktree-already-exists = Worktree już istnieje
commands-edit-details = Edytuj szczegóły
commands-open-worktree = Otwórz drzewo robocze
commands-lock = Blokada
commands-lock-worktree = Zablokuj drzewo robocze
commands-message-optional = Wiadomość (nieobowiązkowe):
commands-checking-the-folder-and-its-git = Sprawdzanie folderu i jego statusu Git…
commands-review-worktree-removal = Przegląd usunięcia drzewa roboczego
commands-could-not-check-worktree = Nie można sprawdzić drzewa roboczego

commands-this-worktree-is-locked-unlock-it =
    To drzewo robocze jest zablokowane. Odblokuj je z menu Worktrees przed jego usunięciem.

    { $path }

commands-worktree-is-locked = Worktree jest zablokowany

commands-the-worktree-folder-is-missing-only =
    Folder drzewa roboczego jest brakujący. Usunięta zostanie tylko jego nieaktualna rejestracja.

    { $path }

commands-the-git-link-is-missing-the =
    Brakuje linku Git. Folder i jego pliki zostaną zachowane.

    { $path }

commands-unresolved-conflicts = { " " }· Nierozwiązane konflikty

commands-staged-unstaged-untracked-deleting-these-changes =
    W indeksie { $staged } · Poza indeksem { $unstaged } · Nieśledzone { $untracked }{ $conflicts }

    Usunięcie tych zmian wymaga osobnego potwierdzenia Force Remove.

commands-no-staged-unstaged-or-untracked-changes = Brak zmian w indeksie, poza indeksie lub nieśledzonych. Folder i jego pliki, w tym pliki ignorowane, zostaną usunięte.
commands-remove-registration = Usuń rejestrację
commands-remove-worktree = Usuń Worktree
commands-remove-worktree-2 = Usuń worktree?

commands-the-branch-will-be-kept =
    { $intro }

    Gałąź zostanie zachowana.

commands-also-delete-the-branch = Usuń również gałąź { $branch }
commands-also-delete-from-the-remote = Usuń również { $upstream } z pilota
commands-save-or-discard-open-editor-changes = Zapisz lub odrzuć zmiany w otwartym edytorze w drzewie roboczym przed jego usunięciem.

commands-local-branch-will-also-be-deleted =
    { "" }

    Lokalny oddział { $branch } również zostanie usunięty.

commands-remote-branch-will-also-be-deleted = { " " }Odległa gałąź { $remote_branch } również zostanie usunięta.

commands-this-worktree-has-local-changes-force =
    To drzewo robocze ma lokalne zmiany. Siłowe usunięcie trwale usuwa folder i wszystkie pliki w:

    { $path }

    Pliki w indeksie, pliki poza indeksem, pliki nieśledzone i ignorowane pliki w tym folderze zostaną utracone. Zcommituj lub zrób kopię zapasową wszystkiego, co chcesz zachować, przed kontynuowaniem.{ $branches }

commands-force-remove = Wymuśne usunięcie
commands-force-remove-worktree = Siłowe usunięcie drzewa roboczego?
commands-path = Ścieżka
commands-remote-url = Zdalny adres URL
commands-reading-revisions-and-working-tree = Odczytywanie wersji i drzewo robocze…
commands-initialize-gitflow = Zainicjuj Gitflow
commands-update-gitflow-config = Zaktualizuj Konfigurację Gitflow
commands-main-master = Main/Master
commands-develop = Develop
commands-feature-prefix = Prefiks funkcji
commands-release-prefix = Prefiks wydania
commands-hotfix-prefix = Prefiks hotfixa
commands-version-tag-prefix = Prefiks tagu wersji
commands-changing-these-prefixes-will-cause-any = Zmiana tych prefiksów spowoduje, że wszelkie istniejące gałęzie z innymi prefiksami będą ignorowane przez Gitflow.

commands-gitflow-name =
    { $kind ->
        [feature] Nazwa funkcji
        [release] Wersja wydania
       *[hotfix] Wersja hotfixa
    }

commands-gitflow-start =
    { $kind ->
        [feature] Rozpocznij Funkcję
        [release] Rozpocznij Release
       *[hotfix] Rozpocznij Hotfix
    }

commands-gitflow-finish-named =
    { $kind ->
        [feature] Finish Feature· { $name }
        [release] Finish Release· { $name }
       *[hotfix] Finish Hotfix· { $name }
    }

commands-delete-branch = Usuń gałąź
commands-tag-message = Komunikat etykiety
commands-tag-message-2 = Komunikat etykiety
commands-review-finish = Zakończ przegląd
commands-gitflow-finish-unavailable = Gitflow finish niedostępny
commands-review-gitflow-finish = Zakończ Gitflow· { $name }

commands-source =
    Źródło · { $branch }
    { $sha }

commands-previously-merged-into =
    { "" }

    Poprzednio połączone z { $branch }

commands-merge-into =
    { "" }

    Scal do { $branch }
    { $sha }

commands-gitflow-finish =
    { $kind ->
        [feature] Zakończ funkcję
        [release] Zakończ wydanie
       *[hotfix] Zakończ hotfix
    }

commands-reuse-tag-at =
    { "" }
    Ponowne użycie znacznika { $tag } na { $existing }

commands-create-annotated-tag-on-the-merge =
    { "" }
    Utwórz tag { $tag } z adnotacją w wyniku scalania.

commands-delete-the-source-branch-after-the =
    { "" }

    Usuń gałąź źródłową po pomyślnym scaleniu.

commands-keep-the-source-branch =
    { "" }

    Zachowaj gałąź źródłową.

commands-optimize-local-git-data-rebuild-the = Optymalizuj lokalne dane Git, odbuduj wykres zatwierdzeń lub posprzątaj przestarzałe gałęzie zdalnego śledzenia.
commands-run-garbage-collection = Uruchom zbieranie śmieci
commands-run-git-garbage-collection = Uruchomić Git garbage collection?
commands-git-may-remove-unreachable-objects-according = Git może usunąć niedostępne obiekty zgodnie z skonfigurowanym wygaszeniem. Nazwane gałęzie, tagi i wpisy stash pozostają dostępne.
commands-run-maintenance = Uruchom konserwację
commands-write-commit-graph = Zapisz graf commitów
commands-fetch-and-prune-remotes = Pobierz i przytnij odległości
commands-add-a-remote-before-fetching-history = Dodaj zdalne przed pobraniem historii.
commands-fetch-500-more-commits = Pobierz kolejne 500 commitów
commands-fetch-all-history = Pobierz całą historię
commands-download-filtered-objects = Pobierz filtrowane obiekty
commands-this-repository-already-has-complete-history = To repozytorium ma już pełną historię.
commands-choose-how-much-to-download-full = Wybierz ilość do pobrania. Pełna historia lub filtrowane obiekty mogą być duże.
commands-no-discarded-changes-to-recover = Brak odrzuconych zmian do odzyskania.
commands-backup = Kopia zapasowa
commands-recover-discarded-changes = Odzyskiwanie odrzuconych zmian
commands-restores-the-files-and-staging-from = Przywraca pliki i stan indeksu z tego backupu. Jeśli Twoje bieżące zmiany się pokrywają, Git może odmówić przywrócenia lub zgłosić konflikty.
commands-restore = Przywróć
commands-after = Po
commands-before = Przed
commands-compare = Porównaj
commands-compare-two-versions-of-a-series = Porównuje dwie wersje serii commitów, np. przed i po rebase.
commands-no-commits-to-compare = Brak commitów do porównania.
commands-compare-commit-ranges-2 = Porównaj zakresy zatwierdzeń: { $before } → { $after }
commands-search-the-last-200-entries = Szukaj w ostatnich 200 wpisach
commands-pattern-for-example-psd-or-assets = Wzór (na przykład *.psd lub assets/**)
commands-track = Śledź
commands-track-with-git-lfs = Śledzenie z Git LFS
commands-checking-the-local-cache = Sprawdzanie lokalnej pamięci podręcznej…
commands-git-lfs-cache = Pamięć podręczna Git LFS
commands-git-lfs-found-no-cached-objects = Git LFS nie znalazł żadnych obiektów do czyszczenia kwalifikujących się do usunięcia.

commands-git-lfs-found-cached-totaling-older =
    { $path }

    { $count ->
        [one] Git LFS znalazł { $count } zapisany obiekt o łącznej wielkości { $size }.
        [few] Git LFS znalazł { $count } zapisane obiekty o łącznej wielkości { $size }.
        [many] Git LFS znalazł { $count } zapisanych obiektów o łącznej wielkości { $size }.
       *[other] Git LFS znalazł { $count } zapisanych obiektów o łącznej wielkości { $size }.
    }
    Starsze wersje mogą wymagać ponownego pobrania tych plików.

commands-has-no-git-lfs-batch-endpoint =
    { $estimate }

    { $remote } nie ma punktu końcowego wsadowego Git LFS do weryfikacji tych kopii zapasowych. Można przejrzeć pamięć podręczną tutaj.

commands-before-clearing-the-cache-git-lfs =
    { $estimate }

    Przed wyczyszczeniem pamięci podręcznej Git LFS sprawdza, czy każdy kandydat jest zarchiwizowane na { $remote }. Jeśli weryfikacja się nie powiedzie, czyszczenie zostaje przerwane.

commands-review-git-lfs-cache-cleanup-2 = Przegląd czyszczenia pamięci podręcznej Git LFS
commands-verify-and-prune = Zweryfikuj i usuń
commands-more-actions = Więcej akcji
commands-reset-to-this-commit = Resetuj { $branch } do tego commita
commands-soft-keep-all-changes = Soft - zachowuje wszystkie zmiany
commands-mixed-keep-working-copy-but-reset = Mieszane - zachowaj kopię roboczą, ale zresetuj indeks
commands-hard-discard-all-changes = Hard - odrzuca wszystkie zmiany
commands-reset-to-this-commit-2 = Reset { $branch } do tego commita?
commands-hard-reset-throws-away-all-uncommitted = Twardy reset odrzuca wszystkie zmiany niezapisane w commitach. Polecenie Cofnij może przywrócić poprzednią pozycję gałęzi, ale nie odzyska odrzuconych zmian.
commands-reset-hard = Twardy reset
commands-fast-forward-to = Szybkie przejście { $branch } do { $to }
commands-merge-into-2 = Scalanie { $branch } do { $into }
commands-rebase-onto = Rebase { $branch } na { $onto }
commands-push-2 = Wyślij { $branch }
commands-move-to-without-a-merge-commit = Przenieś { $branch } do { $to } bez commita scalającego.
commands-merge-into-git-fast-forwards-when = Scal { $branch } do { $into }. Git szybko do przodu, gdy to możliwe.
commands-replay-s-commits-on-top-of = Odtwarzanie zatwierdzeń { $branch } na szczycie { $onto }.
commands-send-to-its-configured-push-destination = Wyślij { $branch } do skonfigurowanego miejsca docelowego pushu.
commands-runs-in = { " " }Działa w { $worktree }.
commands-checks-out-in-this-worktree = { " " }Przełącz { $branch } w tym drzewie roboczym.
commands-updates-the-current-worktree = { " " }Zaktualizuj bieżące drzewo robocze.
commands-one-of-the-selected-refs-is = Jeden z wybranych referencji nie jest już dostępny.
commands-one-of-the-selected-branches-changed = Jedna z wybranych gałęzi została zmieniona. Przejrzyj bieżące gałęzie i spróbuj ponownie.
commands-check-out-or-first-to-merge = Najpierw checkoutuj { $target } lub { $source }, aby je scalić lub zrebase'ować.
commands-start-a-pull-request-from-into = Rozpocznij pull request z { $source } do { $into }
commands-open-the-pull-request-form-with = Otwórz formularz pull request z zaznaczonymi tymi gałęziami.
commands-branch-actions-2 = Akcje gałęzi…
commands-checkout-2 = Przełącz na { $name }
commands-open-worktree-for = Otwórz worktree dla { $name }
commands-squash-merge-into = Scal. squash { $branch } do { $into }
commands-interactive-rebase-onto = Interaktywny Rebase { $branch } na { $onto }
commands-push-3 = Wyślij { $name }
commands-compare-with-upstream-2 = Porównaj z upstream · { $upstream }
commands-pull-fast-forward-only = Pull { $name } (tylko szybki przewijanie)
commands-start-a-pull-request-from = Rozpocznij pull request z { $name }
commands-the-hosting-service = Usługa hostingowa
commands-view-pull-request-on = Zobacz pull request #{ $number } na { $host }
commands-copy-link-for-pull-request = Skopiuj link do żądania pull #{ $number }
commands-explain-branch-changes-preview = Wyjaśnij zmiany gałęzi za pomocą AI (podgląd)
commands-set-upstream-now-deleted = Ustaw Upstream (obecnie { $upstream }, usunięty)
commands-set-upstream-now = Ustaw Upstream (obecnie { $upstream })
commands-create-worktree-from = Tworzenie worktree z { $name }
commands-rename-commit = Zmień nazwę commitu
commands-create-tag-here = Utwórz tag tutaj
commands-remove-worktree-and-delete = Usuń worktree i usuń { $name }…
commands-delete = Skreślić { $name }
commands-delete-2 = Usuń { $n }?
commands-delete-3 = Usuń
commands-the-branch-label-is-removed-you = Etykieta gałęzi jest usuwana. Możesz cofnąć tę operację przy użyciu przycisku Cofnij.
commands-delete-and = Skreślić pozycje { $branch } i { $upstream }…
commands-delete-and-2 = Usuń { $branch } i { $upstream }?
commands-the-local-branch-is-removed-undo = Lokalna gałąź jest usuwana ({ app-undo } przywraca ją) i { $upstream } jest usuwany na zdalnym serwerze dla wszystkich.
commands-delete-both = Usuń obie
commands-delete-from-the-remote = Usuń { $branch } z pilota?
commands-this-removes-the-branch-on-the = Spowoduje to usunięcie gałęzi na zdalnym serwerze dla wszystkich.
commands-hide-in-the-graph = Ukryj na grafie
commands-show-in-the-graph = Pokaż na grafie
commands-solo = Solo
commands-stop-soloing-this-branch = Przestań solować tę gałąź
commands-pin-to-left = Przypiąć do lewej
commands-unpin-from-left = Odpin od Lewego
commands-stop-soloing-all-branches = Przestań solo wszystkie gałęzie
commands-copy-branch-name = Kopiuj nazwę gałęzi
commands-copy-commit-sha = Kopiuj commit sha
commands-copy-link-to-branch = Skopiuj link do oddziału
commands-checkout-the-commit-at = Przełącz commit { $name }
commands-stop-solo = Zatrzymaj Solo
commands-show-annotation = Pokaż adnotację
commands-this-tag-has-no-annotation = Ten tag nie ma adnotacji.
commands-push-to-remote = Wyślij { $name } do repozytorium
commands-delete-from-remote = Usuń { $name } z repozytorium
commands-delete-from = Usuń { $tag } z { $remote }?
commands-delete-remote-tag = Usuń zdalny tag
commands-this-deletes-the-tag-on-the = Spowoduje to usunięcie tagu na urządzeniu zdalnym dla wszystkich. Lokalny tag zostanie zachowany.
commands-delete-locally = Usuń { $name } lokalnie
commands-copy-tag-name = Kopiuj nazwę tagu
commands-copy-link-to-this-tag = Skopiuj link do tego tagu
commands-cherry-pick-commit = Zastosuj wybrany commit
commands-revert-commit = Odwróć zmiany z commita
commands-relative-to-parent = Względem rodzica { $number }: { $sha }{ $summary }
commands-relative-to-parent-2 = { $action } w stosunku do rodzica { $number }?
commands-cherry-pick-merge-against-parent = Zastosuj zmiany scalenia w porównaniu z nadrzędnym { $number } ({ $parent }).
commands-revert-merge-against-parent = Cofnij zmiany scalenia w porównaniu z nadrzędnym { $number } ({ $parent }).
commands-cherry-pick = Wybierz
commands-revert = Cofnij
commands-bisect = Bisect
commands-mark-this-commit-good = Oznacz ten commit jako dobry
commands-mark-this-commit-bad = Oznacz ten commit jako zły
commands-skip-this-commit = Pomiń ten commit
commands-start-bisect-here-bad = Zacznij bisect tutaj (zły)
commands-known-good-commit-branch-or-tag = Znany-dobrze commit, gałąź lub tag
commands-start-bisect = Rozpocznij bisect

commands-squash-commits =
    { $count ->
        [one] Scal. squash { $count } commit
        [few] Scal. squash { $count } commity
        [many] Scal. squash { $count } commity
       *[other] Scal. squash { $count } commity
    }

commands-cherry-pick-commits =
    { $count ->
        [one] Wybierz { $count } commit
        [few] Wybierz { $count } commity
        [many] Wybierz { $count } commity
       *[other] Wybierz { $count } commity
    }

commands-checkout-branch = Przełącz gałąź
commands-checkout-this-commit-detached-head = Przełącz na ten commit (detached HEAD)
commands-this-commit = ten commit
commands-create-worktree-from-2 = Utwórz worktree z
commands-create-annotated-tag-here = Utwórz tag z adnotacją tutaj
commands-copy-commit-message = Kopiuj wiadomość commit
commands-copy-link-to-this-commit = Skopiuj link do tego commita
commands-create-fixup-commit-for-this-commit = Utwórz fixup commit dla tego commita
commands-commit-the-currently-staged-changes-as = Zcommituj aktualnie zaindeksowane zmiany jako poprawkę dla „{ $summary }”?
commands-create-fixup = Utwórz Fixup
commands-create-fixup-commit = Utwórz fixup commit
commands-rebase-onto-this-commit = Rebase { $branch } na ten commit
commands-edit-commit-history = Edytuj historię commitów
commands-create-patch-from-commit = Tworzenie łatki z commit
commands-share-a-private-patch = Udostępnianie prywatnej łatki
commands-push-and-start-a-pull-request = Wyślij { $branch } i rozpocznij prośbę o scalenie.
commands-compare-commit-against-working-directory = Porównanie commita z katalogiem roboczym
commands-copy-branch-name-2 = Kopiuj nazwę gałęzi: { $name }
commands-pin-to-left-2 = Przypiąć do lewej: { $name }
commands-unpin-from-left-2 = Odpiąć { $name } od lewej
commands-solo-2 = Solo: { $name }
commands-select-a-commit-on-the-checked = Wybierz commit na wycheckowanej gałęzi

commands-interactive-rebase-children-of =
    { $count ->
        [one] Interactive Rebase { $count } dziecko z { $sha }
        [few] Interactive Rebase { $count } dzieci z { $sha }
        [many] Interactive Rebase { $count } dzieci z { $sha }
       *[other] Interactive Rebase { $count } dzieci z { $sha }
    }

commands-interactive-rebase-from-here = Interactive Rebase { $branch } z tego miejsca

commands-recompose-commits-with-ai =
    { $count ->
        [one] Przekomponuj { $count } commit z tego miejsca z AI
        [few] Przekomponuj { $count } commity z tego miejsca za pomocą AI
        [many] Przekomponuj { $count } commitów z tego miejsca za pomocą AI
       *[other] Przekomponuj { $count } commitów stąd z AI
    }

commands-squash-into-the-commit-below = Squash w commit poniżej
commands-drop-commit = Usuń commit
commands-move-commit-up = Przenieś commit up
commands-move-commit-down = Przenieś commit w dół
commands-apply-stash = Zastosuj Stash
commands-create-branch-from-stash-2 = Tworzenie gałęzi ze stash…
commands-edit-stash-message = Edytuj wiadomość stash
commands-stash-message = Komentarz do stasza
commands-delete-stash = Usuń Stash
commands-delete-this-stash = Usuń ten stasz?
commands-copy-stash-sha = Kopiuj stash sha
commands-apply-stashed-file = Zastosuj stashed file
commands-restore-file-from-this-commit = Przywróć plik z tego commita
commands-replace-in-the-working-folder-with = Zastąpić { $file } w folderze roboczym jego wersją z { $sha }?Jego bieżące zmiany są przechowywane jako kopia zapasowa, którą można przywrócić z Akcji.
commands-restore-this-file = Przywrócić ten plik?
commands-unstage = Wycofaj z indeksu
commands-stage = Dodaj do indeksu
commands-stash-file = Stasz plik
commands-discard-changes = Odrzuć zmiany
commands-discard-unstaged-changes-to-the-rename = Odrzucić zmiany w pliku { $file }, których nie dodano do indeksu? Zmiana nazwy pozostanie w indeksie. Możesz cofnąć tę operację.
commands-discard-all-changes-to-you-can = Czy usunąć wszystkie zmiany w { $file }? Możesz to cofnąć.
commands-discard = Odrzuć
commands-discard-changes-2 = Porzucić zmiany?
commands-ignore-this-file = Ignoruj ten plik
commands-ignore-all-files-in = Ignoruj wszystkie pliki w "{ $folder }"
commands-ignore-all-files-with-extension = Ignoruj wszystkie pliki z rozszerzeniem { $extension }
commands-ignore = Ignoruj
commands-ignore-and-stop-tracking = Ignoruj i zatrzymaj śledzenie
commands-track-files-with-git-lfs = Śledź { $extension } plików z Git LFS
commands-create-patch-from-file-changes = Tworzenie łaty ze zmian pliku
commands-delete-file = Usuń plik
commands-delete-file-2 = Usuń plik
commands-delete-this-file = Usuń ten plik?
commands-permanently-delete-from-the-working-directory = Trwale usunąć { $file } z katalogu roboczego? Zawartość poza indeksem lub nieśledzona zostanie utracona. Zmiany w indeksie zostaną zachowane.
commands-lock-file = Blokada pliku
commands-unlock-file = Odblokuj plik
commands-track-this-extension-and-require-a = Śledź tę rozszerzenie i wymagaj blokady.
commands-git-lfs = Git LFS
commands-open-in-external-diff-tool = Otwórz w zewnętrznym narzędziu porównania
commands-open-in-external-merge-tool = Otwórz w zewnętrznym narzędziu do scalania
commands-copy-file-path = Kopiuj ścieżkę pliku

commands-stage-files =
    { $count ->
        [one] Indeksuj { $count } plik
        [few] Indeksuj { $count } pliki
        [many] Indeksuj { $count } plików
       *[other] Indeksuj { $count } plików
    }

commands-unstage-files =
    { $count ->
        [one] Unstage { $count } plik
        [few] Unstage { $count } pliki
        [many] Unstage { $count } plików
       *[other] Unstage { $count } pliki
    }

commands-stash-files =
    { $count ->
        [one] Stasz { $count } plik
        [few] Stasz { $count } pliki
        [many] Stasz { $count } plików
       *[other] Stasz { $count } plików
    }

commands-discard-changes-to-files =
    { $count ->
        [one] Porzucić zmiany w { $count } pliku
        [few] Porzucić zmiany w { $count } plikach
        [many] Porzucić zmiany w { $count } plikach
       *[other] Porzucić zmiany w { $count } plikach
    }

commands-discard-all-changes-to-files =
    { $count ->
        [one] Czy usunąć wszystkie zmiany w { $count } pliku? Możesz to cofnąć.
        [few] Czy usunąć wszystkie zmiany w { $count } plikach? Możesz to cofnąć.
        [many] Czy usunąć wszystkie zmiany w { $count } plikach? Możesz to cofnąć.
       *[other] Czy usunąć wszystkie zmiany w { $count } plikach? Możesz to cofnąć.
    }

commands-delete-files =
    { $count ->
        [one] Usuń { $count } plik
        [few] Usuń { $count } pliki
        [many] Usuń { $count } plików
       *[other] Usuń { $count } plików
    }

commands-delete-these-files = Usuń te pliki?

commands-permanently-delete-files =
    { $count ->
        [one] Trwale usunąć { $count } plik z katalogu roboczego?
        [few] Trwale usunąć { $count } pliki z katalogu roboczego?
        [many] Trwale usunąć { $count } plików z katalogu roboczego?
       *[other] Trwale usunąć { $count } plików z katalogu roboczego?
    }

commands-delete-files-2 = Usuń pliki
commands-copy-file-paths = Kopiowanie ścieżek plików
commands-copy-file-contents-to-clipboard = Kopiowanie zawartości pliku do schowka
commands-open-in = Otwórz w { $editor }
commands-open-file-in-default-program = Otwórz plik w domyślnym programie
commands-file-history-2 = Historia plików
commands-containing-folder-history = Zawierający historię folderów
commands-repo-actions = Akcje repozytorium
commands-navigation = Nawigacja
commands-command-palette = Paleta poleceń
commands-ui = UI
commands-fetch-all = Pobierz wszystko
commands-pull = Pobierz i scal
commands-push = Wyślij
commands-create-branch = Utwórz gałąź
commands-checkout = Przełącz
commands-switch-branch = Przełącz gałąź
commands-branch-actions = Akcje gałęzi
commands-merge-rebase-fast-forward-compare-branches = merge rebase fast forward porównaj gałęzie przeciągnij i upuść
commands-create-tag = Utwórz tag
commands-stash = Odłóż
commands-stash-and-keep-staged-changes = Odłóż zmiany, zachowując zmiany w indeksie
commands-stash-untracked-files-only = Odłóż tylko nieśledzone pliki
commands-pop-stash = Stash pop
commands-stage-all-changes = Dodaj wszystko do indeksu
commands-unstage-all-changes = Wycofaj wszystko z indeksu
commands-discard-all-changes = Odrzuć wszystkie zmiany
commands-reset-hard-all = Zresetuj wszystkie
commands-undo = Cofnij
commands-redo = Ponów
commands-focus-commit-message = Skup się na wiadomości commita
commands-view-working-directory-changes-wip = Zobacz zmiany w katalogu roboczym wip
commands-search-commits = Szukaj commitów
commands-review-commit-ai-context = Przegląd Commit AI Context
commands-file-history = Historia plików
commands-history = Historia
commands-blame = Blame
commands-open-repo-in-vs-code = Otwórz repozytorium w VS Code
commands-command-line-console = Konsola wiersza poleceń
commands-open-external-terminal = Otwórz zewnętrzny terminal
commands-folder-explorer-finder = Odkrywacz folderów
commands-open-in-file-manager = Otwórz w Menedżerze plików
commands-open-in-external-diff-merge-tool = Otwórz w zewnętrznym narzędziu do porównania/łączenia
commands-configure-gitflow = Skonfiguruj Gitflow
commands-configure-lfs = Skonfiguruj lfs
commands-initialize-lfs-on-this-repo = Inicjalizacja LFS na tym repozytorium
commands-prune-lfs-storage = Prune lfs przechowywania
commands-review-git-lfs-cache-cleanup = Przegląd Git LFS Cache Cleanup
commands-configure-commit-signing = Konfiguruj podpisywanie commita
commands-gpg-ssh-accounts-identity = Tożsamość konta gpg ssh
commands-add-remote = Dodaj zdalne repozytorium
commands-set-upstream = Ustaw Upstream
commands-add-a-new-worktree = Dodaj nowe drzewo robocze
commands-add-submodule = Dodaj podmoduł
commands-compare-commit-ranges = Porównaj zakresy commitów
commands-repository-maintenance = Utrzymanie repozytorium
commands-go-to-head = Przejdź do HEAD
commands-go-to-line = Przejdź do linii
commands-next-change = Następna zmiana
commands-previous-change = Poprzednia zmiana
commands-fetch-more-repository-history = Pobierz więcej historii repozytorium
commands-recover-commits-from-reflog = Odzyskiwanie commitów z reflogu
commands-clean-up-local-branches = Oczyść lokalne oddziały
commands-github-gitlab-bitbucket-azure-jira-trello = github gitlab bitbucket azure jira trello połącz
commands-integrations = Integracje
commands-sparse-checkout = Sparse Checkout
commands-new-tab = Nowa karta
commands-close-tab = Zamknij kartę
commands-reopen-closed-tab = Ponownie otwórz zamkniętą kartę
commands-open-tabs-list = Lista otwartych kart
commands-jump-to-the-next-open-tab = Przejście do następnej otwartej karty
commands-jump-to-the-previous-open-tab = Przejście do poprzedniej otwartej karty
commands-move-tab-left = Przenieś kartę w lewo
commands-reorder-rearrange = Przestaw kolejność
commands-move-tab-right = Przenieś kartę w prawo
commands-select-tab-1 = Wybierz zakładkę 1
commands-select-tab-2 = Wybierz kartę 2
commands-select-tab-3 = Wybierz zakładkę 3
commands-select-tab-4 = Wybierz kartę 4
commands-select-tab-5 = Wybierz kartę 5
commands-select-tab-6 = Wybierz kartę 6
commands-select-tab-7 = Wybierz kartę 7
commands-select-tab-8 = Wybierz kartę 8
commands-select-tab-9 = Wybierz kartę 9
commands-open-repo = Otwórz repozytorium
commands-search-for-a-repository-to-open = Wyszukaj repozytorium do otwarcia
commands-clone-repo = Klonuj repozytorium
commands-init-repo = Utwórz repozytorium
commands-initialize-create = Zainicjuj utwórz
commands-open-workspaces = Otwarte przestrzenie robocze
commands-manage-workspaces = Zarządzaj obszarami roboczymi
commands-workspace-group-repositories-create-delete-expor = workspace group repositories tworzenie usuwanie eksport
commands-open-repo-management = Zarządzanie otwartym repozytorium
commands-repositories-favorites-recent-fetch-all-pull = Ulubione repozytoria ostatni fetch wszystkie pull wszystkie
commands-open-favorite-repo-1 = Otwórz ulubione repozytorium 1
commands-open-favorite-repo-2 = Otwórz ulubione repozytorium 2
commands-open-favorite-repo-3 = Otwórz ulubione repozytorium 3
commands-open-favorite-repo-4 = Otwórz ulubione repozytorium 4
commands-open-favorite-repo-5 = Otwórz ulubione repozytorium 5
commands-open-favorite-repo-6 = Otwórz ulubione repozytorium 6
commands-open-favorite-repo-7 = Otwórz ulubione repozytorium 7
commands-open-favorite-repo-8 = Otwórz ulubione repozytorium 8
commands-open-favorite-repo-9 = Otwórz ulubione repozytorium 9
commands-toggle-command-palette = Przełącz paletę poleceń
commands-toggle-left-panel = Przełącz lewy panel
commands-toggle-commit-details-panel = Przełącz Panel Szczegółów Commit
commands-in-app-terminal-command-line-console = Konsola wiersza poleceń w aplikacji terminala
commands-toggle-terminal-panel = Przełącz panel terminala
commands-new-terminal-tab = Nowa karta terminalu
commands-close-terminal-tab = Zamknij kartę Terminal
commands-next-terminal-tab = Następna karta terminalu
commands-previous-terminal-tab = Poprzednia karta terminala
commands-select-terminal-tab-1 = Wybierz kartę Terminal 1
commands-select-terminal-tab-2 = Wybierz kartę Terminal 2
commands-select-terminal-tab-3 = Wybierz kartę Terminal 3
commands-select-terminal-tab-4 = Wybierz kartę Terminal 4
commands-select-terminal-tab-5 = Wybierz kartę Terminal 5
commands-select-terminal-tab-6 = Wybierz kartę Terminal 6
commands-select-terminal-tab-7 = Wybierz kartę Terminal 7
commands-select-terminal-tab-8 = Wybierz kartę Terminal 8
commands-select-terminal-tab-9 = Wybierz kartę Terminal 9
commands-increase-zoom = Zwiększ Zoom
commands-decrease-zoom = Zmniejsz Zoom
commands-reset-zoom = Przywróć powiększenie
commands-toggle-toolbar-labels = Przełącz etykiety paska narzędzi
commands-toggle-menus-in-title-bar = Przełączanie menu w pasku tytułu
commands-switch-theme = Zmień motyw
commands-switch-to-profile = Przełącz do profilu
commands-keyboard-shortcuts = Skróty klawiszowe
commands-preferences-options = Opcje preferencji
commands-settings = Ustawienia
commands-activity-log = Dziennik aktywności
commands-logs = dzienniki
commands-filter-the-left-panel = Filtrowanie lewego panelu
commands-toggle-full-screen = Przełącznik pełnoekranowy
commands-global = Global
commands-repository = Repozytorium
commands-terminal = Terminal
commands-open-a-repository-first = Otwórz najpierw repozytorium
commands-open-a-files-changes-first = Otwórz najpierw zmiany pliku
commands-external-comparison-of-saved-commits-ranges = Zapisane commity, zakresy i odłożenia zewnętrzne nie są dostępne. Użyj porównania w aplikacji dla tego wyboru.
commands-there-is-no-favorite-repository = Nie ma ulubionego repozytorium { $number }.
commands-editor-ide = { $group } edytor ide
commands-open-repo-in = Otwórz repozytorium w { $name }
commands-local-branch = Lokalny oddział
commands-remote-branch = Gałąź zdalna
commands-tag = Tag
commands-current-choice = bieżący
commands-workspace = Obszar roboczy

commands-workspace-repositories =
    { $count ->
        [one] { $count } repozytorium
        [few] { $count } repozytoria
        [many] { $count } repozytoriów
       *[other] { $count } repozytoriów
    }

commands-local = Lokalne
commands-remote = Zdalne
commands-branches = Gałęzie
commands-tags = Tagi
commands-files = Pliki
commands-search-for-commands-and-actions-e = Wyszukiwanie poleceń i akcji (np. Otwórz repozytorium)
commands-search-for-a-branch-to-checkout = Wyszukaj gałąź do checkoutu
commands-choose-the-source-branch = Wybierz gałąź źródłową
commands-choose-the-target-branch-or-tag = Wybierz docelową gałąź lub tag
commands-search-for-a-file-to-view = Wyszukaj plik, aby wyświetlić jego historię / blame
commands-search-for-a-file-to-view-2 = Wyszukaj plik, aby zobaczyć, kto co zrobił (tj. jego blame)
commands-search-for-a-theme-to-switch = Wyszukaj motyw, na który chcesz się przełączyć
commands-search-for-a-profile-to-switch = Wyszukiwanie profilu do przełączenia
commands-search-for-a-workspace-to-open = Wyszukaj przestrzeń roboczą do otwarcia
commands-loading-files = Ładowanie plików…
commands-no-matches = Brak meczów
commands-filter-shortcuts-f = Skróty do filtrów ({ $menu } + F)
commands-preview-default-for = Podgląd domyślny dla { $command }
commands-reset = Reset
commands-press-keys = Naciśnij klawisze…
commands-click-then-press-the-new-keys = Kliknij, a następnie naciśnij nowe klawisze (Esc anuluje, Backspace usuwa)
commands-same-scope-conflict = Konflikt o tym samym zakresie
commands-context-overlap = Nakładanie się kontekstu
commands-available-throughout-gitcraft-including-its-text = Dostępne w całym GitCraft, w tym jego pola tekstowe.
commands-available-throughout-gitcraft-when-a-text = Dostępne w całym GitCraft, gdy pole tekstowe nie ma fokusu.
commands-requires-an-open-repository-editor-shortcuts = Wymaga otwartego repozytorium. Skróty edytora mają pierwszeństwo, gdy ich panel obsługuje klucz.
commands-controls-the-built-in-terminal-for = Kontroluje wbudowany terminal dla aktywnego repozytorium.

commands-also-assigned-to =
    { $scope }
    { $hint }

    Przypisane również do
    { $others }

commands-no-shortcut = Brak skrótu
commands-default = Domyślne · { $shortcut }
commands-restore-default = Przywróć domyślne
commands-cancel = Anuluj
commands-default-also-assigned-to = Domyślnie przypisany również do { $overlaps }
commands-built-in = Wbudowany
commands-select-a-graph-row = Zaznaczanie wiersza wykresu
commands-stage-or-unstage-the-file-in = Dodaj lub usuń plik z indeksu w różnicy
commands-save-file-edits = Zapisz edycje pliku
commands-custom-shortcuts-need-ctrl-alt-or = Skróty niestandardowe wymagają naciśnięcia klawiszy Ctrl, Alt lub modyfikatora platformy (lub klawisza F).
commands-arrow-keys-or-j-k = ↑ / ↓ lub J / K
commands-home-end-keys = Home / End
commands-select-the-first-or-last-graph-row = Wybierz pierwszy lub ostatni załadowany wiersz wykresu
commands-clear-the-graph-selection-or-close = Wyczyszczenie zaznaczenia wykresu lub zamknięcie aktywnego widoku
commands-commit-from-the-summary-or-description = Commit z podsumowania lub opisu

commands-discard-review-details =
    { $prompt }

    { $items }

commands-discard-inverse-preview =
    Zmiany, które zostaną zastosowane do { $file } (+ przywraca linię, - usuwa linię)

    { $changes }

commands-discard-preview-limited = Podgląd skrócony. Akcja obejmuje pełne zaznaczenie.
commands-select-the-line-in-the-file-editor = Wybierz linię w edytorze plików, a następnie następny
commands-insert-a-line-below-or-above-in-the = Wstawianie wiersza poniżej lub powyżej w edytorze plików
commands-indent-or-outdent-lines-in-the-file = Wcięcie lub wycięcie linii w edytorze plików
commands-expand-or-shrink-the-selection-in-the = Rozszerzanie lub zmniejszanie zaznaczenia w edytorze plików

commands-discard-inverse-with-mode =
    Odrzucenie tych linii w { $file } cofa również następującą zmianę trybu pliku.
    { $mode }

    Linie do przywrócenia (+) lub usunięcia (-)
    { $changes }
