diff-unstaged = Poza indeksem
diff-staged = W indeksie
diff-working-folder = Folder roboczy
diff-copy-previous-path = Kopiowanie poprzedniej ścieżki
diff-previous-path = Poprzednia ścieżka
diff-copy-current-path = Kopiuj bieżącą ścieżkę
diff-current-path = Bieżąca ścieżka
diff-size-gib = { $size } GiB
diff-size-mib = { $size } MiB
diff-size-kib = { $size } KiB

diff-size-bytes =
    { $count ->
        [one] { $count } bajt
        [few] { $count } bajty
        [many] { $count } bajtów
       *[other] { $count } bajtów
    }

diff-cached-locally = Buforowane lokalnie
diff-download-required = Wymagane pobranie
diff-git-lfs-status-unavailable = Status Git LFS niedostępny
diff-git-lfs-object = Obiekt Git LFS
diff-object = Obiekt { $oid }
diff-object-2 = Obiekt { $old } → { $oid }
diff-install-or-enable-git-lfs-to = Zainstaluj lub włącz Git LFS, aby odzyskać przechowywany obiekt.
diff-the-working-file-contains-a-pointer = Plik roboczy zawiera wskaźnik. Pobierz obiekt przed jego przywróceniem.
diff-gitcraft-could-not-verify-this-pointer = GitCraft nie mógł zweryfikować tego wskaźnika względem pliku w indeksie i commitu. Sprawdź te wersje oraz wszelkie rozszerzenia Git LFS.
diff-restore-the-working-file-to-replace = Przywróć plik roboczy, aby zastąpić jego wskaźnik zawartością z pamięci podręcznej.
diff-download-this-revisions-object-to-the = Pobiera obiekt tej wersji do lokalnej pamięci podręcznej.
diff-the-object-is-available-in-the = Obiekt jest dostępny w pamięci podręcznej dla tej wersji.
diff-download-object = Pobierz obiekt
diff-restore-working-file = Przywróć plik roboczy
diff-reveal-working-file = Ujawnianie pliku roboczego
diff-file-exceeds-the-preview-limit = Plik przekracza limit { $limit } podglądów
diff-binary-file = Plik binarny
diff-after = Po
diff-before = Przed
diff-load-preview-up-to-20-mib = Załaduj podgląd (do 20 MiB)
diff-the-file-no-longer-matches-the = Plik nie pasuje już do podglądu kodowania. Przed zapisaniem ponownie przejrzyj format.
diff-encoding = Kodowanie
diff-keep-current-encoding = Zachowaj bieżące kodowanie
diff-utf-8-with-bom = UTF-8 z BOM
diff-line-endings = Końcówki linii
diff-keep-normal-save-behavior = Zachowaj normalne zachowanie zapisu
diff-convert-all-to-lf = Konwertuj wszystkie na LF
diff-convert-all-to-crlf = Konwertuj wszystkie na CRLF

diff-only-the-line-endings-changed =
    Zmieniły się tylko końcówki linii. Każda linia jest wyświetlana jako niezmieniona.
    { $old ->
        [crlf] CRLF
        [lf] LF
       *[mixed] Mieszane CRLF i LF
    } → { $new ->
        [crlf] CRLF
        [lf] LF
       *[mixed] Mieszane CRLF i LF
    }

diff-preview = Podgląd
diff-review-file-format = Format pliku przeglądu
diff-file-format-preview-unavailable = Podgląd formatu pliku niedostępny

diff-file-format-summary =
    { $file }

    Dekoder repozytorium · { $decoder }
    Nowe linie edytora · { $editor_endings }

    Na dysku
    { $original_encoding } · { $original_lines } · { $original_bytes ->
        [one] { $original_bytes } bajt
        [few] { $original_bytes } bajty
        [many] { $original_bytes } bajtów
       *[other] { $original_bytes } bajtów
    }

    Po zapisaniu
    { $output_encoding } · { $output_lines } · { $output_bytes ->
        [one] { $output_bytes } bajt
        [few] { $output_bytes } bajty
        [many] { $output_bytes } bajtów
       *[other] { $output_bytes } bajtów
    }

diff-preview-file-format = Format pliku podglądu
diff-save-reviewed-format = Zapisz przejrzany format
diff-the-editor-changed-review-the-file = Zmieniono edytor. Sprawdź format pliku ponownie.
diff-saved = Zapisane { $name }
diff-save-this-file-as-utf-8 = Zapisać ten plik jako UTF-8?
diff-the-current-encoding-cannot-represent-every = Aktualna kodyzacja nie może reprezentować wszystkich znaków. Oryginalny plik pozostaje bez zmian. Czy chcesz przekonwertować ten plik na UTF-8 z oznaczeniem kolejności bajtów, aby zachować swój tekst?
diff-save-as-utf-8 = Zapisz jako UTF-8
diff-some-bytes-could-not-be-decoded = Niektóre bajty nie mogły zostać zdekodowane. Przed edycją wybierz poprawne kodowanie repozytorium.
diff-back-to-commit-details-esc = Powrót do szczegółów commita (Esc)
diff-back-to-comparison-esc = Powrót do porównania (Esc)
diff-back-to-working-changes-esc = Wróć do zmian roboczych (Esc)
diff-unstage-file = Wycofaj plik z indeksu
diff-stage-file = Dodaj plik do indeksu
diff-binary = Binarne
diff-previous-change = Poprzednia zmiana
diff-next-change = Następna zmiana
diff-previous-change-shortcut = Poprzednia zmiana ({ $shortcut })
diff-next-change-shortcut = Następna zmiana ({ $shortcut })
diff-diff-view = Widok różnic
diff-file-view = Widok pliku
diff-hunk-view = Widok sekcji
diff-inline-view = Widok w linii
diff-split-view = Widok podzielony
diff-diff-display-settings = Ustawienia wyświetlania różnic
diff-display = Wyświetlacz
diff-word-wrap = Zwojnik tekstu
diff-moved-to-line = Przeniesiono do linii { $line }
diff-moved-from-line = Przeniesiony z linii { $line }
diff-collapse-unchanged-lines = Zwiń niezmienioną linię

diff-show-hidden-unchanged-lines =
    { $count ->
        [one] Pokaż 1 niezmienioną linię
        [few] Pokaż { $count } niezmienioną linię
        [many] Pokaż { $count } niezmienionych linii
       *[other] Pokaż { $count } niezmienionych linii
    }

diff-diff-options = Opcje Diff
diff-whitespace = Spacing
diff-show-all-whitespace-changes = Pokaż wszystkie zmiany białych spacji
diff-ignore-whitespace-at-line-ends = Ignoruj białe znaki na końcach linii
diff-ignore-changes-in-indentation-and-spacing = Ignoruj zmiany wcięcia i odstępów
diff-ignore-all-whitespace = Ignoruj wszystkie białe spacje
diff-line-matching = Dopasowanie linii
diff-algorithm-git-default = Domyślny Git
diff-algorithm-myers = Myers
diff-algorithm-minimal = Minimalny
diff-algorithm-patience = Patience
diff-algorithm-histogram = Histogram
diff-context-lines = Linie kontekstowe
diff-reset-diff-options = Resetowanie opcji Diff
diff-preview-the-markdown = Podgląd Markdown
diff-show-the-markdown-code = Pokaż kod Markdown
diff-find-in-file = Znajdź w pliku
diff-lfs-locked-by-you = LFS zablokowany przez Ciebie
diff-another-user = Inny użytkownik
diff-lfs-locked-by = LFS zablokowany przez { $owner }
diff-could-not-verify-lfs-lock = Nie można zweryfikować blokady LFS
diff-checking-lfs-lock = Sprawdzanie blokady LFS…
diff-lfs-read-only = LFS tylko do odczytu
diff-lock-file = Blokada pliku
diff-edit-in-working-directory = Edycja w katalogu roboczym
diff-edit-this-file = Edytuj ten plik
diff-edit-the-working-folder-copy-of = Edytuj kopię tego pliku w folderze roboczym
diff-save-changes = Zapisz zmiany
diff-save-ctrl-s = Zapisz (Ctrl+S)
diff-cancel = Anuluj
diff-review-format = Format recenzji…
diff-blame = Blame
diff-history = Historia
diff-open-the-current-file-in-your = Otwórz bieżący plik w skonfigurowanym edytorze
diff-open-working-copy = Otwórz kopię roboczą
diff-this-file-does-not-exist-in = Ten plik nie istnieje w katalogu roboczym.
diff-loading = Ładowanie…
diff-this-diff-exceeded-the-hunk-limit = Ten diff przekroczył limit wielkości. Pokazuje pełne porównanie z akcjami na poziomie pliku.
diff-find-in-modified = Znajdź w Zmodyfikowane
diff-find-in-original = Znajdź w oryginalnym
diff-comparing = Porównywanie…
diff-loading-diff = Ładowanie różnicy…
diff-no-text-changes-to-show = Brak zmian tekstu do wyświetlenia.

diff-show-unchanged-lines-above =
    { $count ->
        [one] Pokaż 1 więcej niezmienionej linii powyżej
        [few] Pokaż { $count } więcej niezmienionych linii powyżej
        [many] Pokaż { $count } więcej niezmienionych linii powyżej
       *[other] Pokaż { $count } więcej niezmienionych linii powyżej
    }

diff-show-unchanged-lines-below =
    { $count ->
        [one] Pokaż 1 więcej niezmienionej linii
        [few] Pokaż { $count } więcej niezmienionej linii
        [many] Pokaż { $count } więcej niezmienionej linii
       *[other] Pokaż { $count } więcej niezmienionych linii
    }

diff-stage-hunk = Dodaj fragment

diff-stage-lines =
    { $count ->
        [one] Dodaj { $count } linię
        [few] Dodaj { $count } linie
        [many] Dodaj { $count } linii
       *[other] Dodaj { $count } linii
    }

diff-discard-hunk = Odrzuć fragment

diff-discard-lines =
    { $count ->
        [one] Odrzuć { $count } linię
        [few] Odrzuć { $count } linie
        [many] Odrzuć { $count } linii
       *[other] Odrzuć { $count } linii
    }

diff-stash-hunk = Odłóż fragment
diff-stash-selected-lines = Odłóż wybrane linie
diff-unstage-hunk = Usuń z indeksu fragment

diff-unstage-lines =
    { $count ->
        [one] Unstage { $count } linia
        [few] Unstage { $count } linie
        [many] Unstage { $count } linii.
       *[other] Unstage { $count } linii
    }

diff-stash-lines =
    { $count ->
        [one] Stash { $count } linia
        [few] Stash { $count } linie
        [many] Stash { $count } linii
       *[other] Stash { $count } linii
    }

diff-select-all-changes-in-hunk = Zaznacz wszystkie zmiany w Hunk
diff-clear-line-selection = Wyczyść zaznaczenie linii

diff-copy-lines =
    { $count ->
        [one] Kopiuj { $count } linię
        [few] Kopiuj { $count } linie
        [many] Kopiuj { $count } linii
       *[other] Kopiuj { $count } linii
    }

diff-copy-hunk = Skopiuj fragment
diff-revert-hunk-in-working-tree = Przywróć Hunk w drzewie roboczym

diff-revert-lines-in-working-tree =
    { $count ->
        [one] Przywracanie { $count } linii w drzewie roboczym
        [few] Przywróć { $count } linie w drzewie roboczym
        [many] Przywróć { $count } linii w drzewie roboczym
       *[other] Przywróć { $count } linii w drzewie roboczym
    }

diff-apply-the-inverse-of-this-hunk = Zastosuj odwrotność tego fragmentu do katalogu roboczego

diff-discard-lines-confirm =
    { $count ->
        [one] Odrzucić { $count } linię?
        [few] Odrzucić { $count } linie?
        [many] Odrzucić { $count } linii?
       *[other] Odrzucić { $count } linii?
    }

diff-discard-this-hunk = Odrzucić ten fragment?
diff-discard = Odrzuć
diff-these-changes-are-removed-from-the = Zmiany te są usuwane z folderu roboczego. Możesz je przywrócić za pomocą przycisku Cofnij.

diff-fold-line =
    { $action ->
        [unfold] Rozwiń linię { $line }
       *[fold] Linia składania { $line }
    }

diff-go-to-sticky-line = Przejdź do linii { $line }
diff-fold-all = Złożyć wszystko
diff-unfold-all = Rozwiń wszystko
diff-side-by-side = Obok siebie
# Porównanie obrazów, w którym nowszy obraz przesuwa się po starszym za linią podziału.
diff-swipe = Przesuwanie
# Porównanie obrazów, w którym nowszy obraz przenika ze starszym.
diff-onion-skin = Skórka cebulowa
# Porównanie obrazów, które wyróżnia piksele, w których obie wersje się różnią.
diff-difference = Różnica
# Panel Obraz dla zmiany pliku graficznego, obok paneli pliku i różnic.
diff-image-view = Obraz
# Jak czytnik ekranu nazywa linię podziału przesuwania i jak ją przesuwać oraz przemieszczać widok.
diff-swipe-position = Pozycja przesuwania
diff-swipe-how-to = Przeciągnij, aby przesunąć linię podziału, przytrzymaj Shift i przeciągnij, aby przesunąć obrazy, albo zaznacz ją i użyj klawiszy strzałek.
# Dlaczego tryby Przesuwanie, Skórka cebulowa i Różnica są wyłączone, gdy brakuje jednej wersji obrazu.
diff-needs-both-versions = Wymaga obu wersji
diff-fit = Dopasuj
diff-actual-size = Rzeczywisty rozmiar
diff-show-one-image-pixel-per-screen = Pokaż jeden piksel obrazu na piksel ekranu
diff-linked-zoom = Zoom powiązany
diff-after-opacity = Po przezroczystości
diff-drag-to-pan-both-images = Przeciągnij, aby przesunąć oba obrazy
diff-drag-to-pan = Przeciągnij, aby przesunąć
# Jak duża różnica na kanał koloru jest jeszcze traktowana jako brak zmiany w trybie Różnica.
diff-image-sensitivity = Czułość
diff-image-sensitivity-tip = Jak bardzo piksel musi się różnić, aby uznać go za zmieniony. Niższa wartość jest bardziej rygorystyczna.
# Pokazywane, gdy dwie wersje obrazu są porównywane poza wątkiem interfejsu.
diff-comparing-images = Porównywanie obrazów…

# Jak dużo obrazu się zmieniło: $count pikseli, $percent procent.
diff-image-pixels-changed =
    { $count ->
        [one] Zmieniono { $count } piksel ({ $percent } %)
        [few] Zmieniono { $count } piksele ({ $percent } %)
        [many] Zmieniono { $count } pikseli ({ $percent } %)
       *[other] Zmieniono { $count } pikseli ({ $percent } %)
    }

diff-images-identical = Obrazy są identyczne.
diff-image-different-sizes = Obrazy mają różne rozmiary; obszary poza wspólną częścią liczą się jako zmienione.
diff-image-compared-reduced = Porównano w zmniejszonym rozmiarze.
diff-could-not-compare-images = Nie można porównać tych obrazów: { $error }
# Pokazywane, gdy pikseli obrazu jest za dużo, aby porównywać je pojedynczo.
diff-image-too-large = Obraz { $width } × { $height } pikseli jest zbyt duży, aby go wyświetlić
diff-no-image = Brak obrazu
diff-loading-image = Ładowanie obrazu…
diff-could-not-preview-this-image = Nie można było wyświetlić podglądu tego obrazu
diff-json-syntax-error = Błąd składni JSON. { $error }
diff-synchronize-scrolling = Synchronizacja przewijania
diff-resize-comparison-panes = Zmiana rozmiaru okien porównania
diff-original = Oryginalny
diff-modified = Zmodyfikowane
diff-cursor-undo = Anuluj kursor
diff-cursor-redo = Powtórz kursor
diff-copy-with-syntax-highlighting = Kopiuj z podświetlaniem składni
diff-previous = Poprzednie
diff-previous-match-shift-enter = Poprzedni mecz (Shift+Enter)
diff-next = Następny
diff-next-match-enter = Następny mecz (Enter)
diff-match-case = Dopasuj wielkość liter
diff-word = Słowo
diff-match-whole-word = Dopasuj całe słowo
diff-use-regular-expression = Użyj wyrażenia regularnego
diff-invalid-regular-expression = Nieprawidłowe wyrażenie regularne
diff-no-matches = Brak meczów
diff-close-find = Zamknij wyszukiwanie
diff-go-to-line-hint = Linia (1–{ $lines }) lub linia:kolumna
diff-enter-a-line-from-1-to = Wprowadź wiersz od 1 do { $lines }
diff-close-go-to-line = Przejdź do linii
diff-open-a-text-file-to-go-to = Otwórz plik tekstowy, aby przejść do linii
diff-replace = Zastąpić
diff-show-replacement-controls = Pokaż elementy sterujące zastępcze
diff-replace-with = Zastąpić przez
diff-replace-match = Zastąp dopasowanie
diff-replace-all = Zastąp wszystko
diff-the-result-would-be-larger-than = Wynik byłby większy niż 8 MiB, więc nic nie zostało zastąpione.
diff-copy = Kopiuj
diff-select-all = Zaznacz wszystko
diff-diff-overview = Przegląd Diff
diff-minimap = Minimapa
diff-minimap-status = Po lewej stronie zielone oznaczenia to dodania, niebieskie to edycje, a czerwone to usunięcia. Dwie ścieżki po prawej stronie pokazują najpierw zmiany w indeksie, a potem zmiany poza indeksem.
diff-gutter-staged = Zmiana w indeksie. Kliknij prawym przyciskiem myszy, aby odindeksować jej fragment.
diff-gutter-unstaged = Zmiana poza indeksem. Kliknij prawym przyciskiem myszy dla akcji hunków.
diff-gutter-hunk = Fragment { $number }
diff-more-unicode-characters-in-this-file = Więcej znaków Unicode w tym pliku. Pokazano pierwsze 1000 dopasowań.
diff-invisible-unicode-character-u = Niewidzialny znak Unicode U+{ $code }
diff-unicode-character-u-resembles = Unicode znak U+{ $code } przypomina { $other }
diff-unicode-character-u-resembles-u = Symbol Unicode U+{ $code } przypomina U+{ $other }
diff-outline = Kontur
diff-filter-symbols = Deklaracje i nagłówki filtrów
diff-outline-empty = Brak pasujących deklaracji lub nagłówków.
diff-outline-limit = Pokazano wyniki z pierwszych { $count } wpisów.
diff-outline-entry = { $line }  { $label }
diff-search-every-line = Wszystkie linie
diff-search-deletions = Usunięte linie
diff-search-additions = Dodano linie
diff-search-context = Niezmienione linie
diff-inline-blame = Autorzy zmian w wierszach
diff-inline-blame-paused = Inline blame jest wstrzymane, gdy ten plik ma niezapisane zmiany.
diff-inline-blame-stale = Blame nie pasuje już do tego pliku. Odśwież diff, aby spróbować ponownie.
diff-json-compare = Porównaj wartości JSON
diff-json-invalid = Obie wersje muszą zawierać prawidłowy JSON. Użyj tekstu diff, aby przejrzeć te zmiany.
diff-json-same = Wartości JSON z parsowania się zgadzają. Sprawdź różnicę tekstu pod kątem kluczy duplikatów i różnic w precyzji liczb.
diff-json-shortened = ... Otwórz różnicę tekstu, aby przejrzeć pozostałe zmiany.

diff-json-result =
    Każda ścieżka pokazuje poprzednią wartość (-) i nową wartość (+). Tablice używają pozycji, a duplikaty kluczy używają ostatniej wartości.

    { $changes }

diff-external-update = Plik został zmieniony poza GitCraft lub nie można go było zweryfikować. Sprawdź wersję dysku przed zapisaniem.
diff-copy-unsaved = Kopiuj niezapisany tekst
diff-reload-working = Przeładuj z dysku
diff-format-buffer = Formatowanie za pomocą zewnętrznego narzędzia
diff-formatter-error = Formatowanie nie powiodło się
diff-formatter-unchanged = Formater zwrócił ten sam tekst.
diff-formatter-title = Podgląd sformatowanego tekstu
diff-formatter-review = Przejrzyj sformatowany tekst. Zastosowanie go zmienia wersję roboczą. Zapisz osobno, aby zapisać plik.
diff-formatter-apply = Zastosuj do wersji roboczej
diff-formatter-final-newline = Obecny jest znak nowej linii
diff-formatter-no-final-newline = brak końcowego nowego wiersza
diff-formatter-endings = LF × { $lf }, CRLF × { $crlf }, { $final_break }
diff-formatter-endings-before = Aktualne zakończenia linii: { $details }
diff-formatter-endings-after = Liczba sformatowanych końcówek linii: { $details }
diff-ignore-blank-lines = Ignoruj zmiany pustych linii
diff-character-marks = Wyróżnianie zmienionych znaków w słowach
diff-recovery-found = GitCraft znalazł niezapisany szkic dla tego pliku. Przywrócenie go pozostawia plik na dysku bez zmian.
diff-recovery-restore = Przywróć wersję roboczą
diff-recovery-remove = Usuń zapisany szkic
diff-recovery-unavailable = Kopie robocze są niedostępne. Inne okno może edytować ten plik, lub kopia mogła nie zostać zapisana.
diff-recovery-conflict = Plik na dysku został zmieniony. Skopiuj tekst poniżej przed zamknięciem tego szkicu. GitCraft zachowa wersję na dysku.
diff-recovery-loading = Sprawdzanie niezapisanego szkicu…
diff-recovery-cleanup = GitCraft nie mógł usunąć kopii zapasowej. Otwórz plik, aby przejrzeć zapisany szkic lub spróbuj usunąć go ponownie.
diff-recovery-retry = Ponownie spróbuj Draft Backup
diff-structure-title = Zmiany strukturalne w { $file }
diff-structure-limit = Porównaj pliki do 1 MiB na wersję.
diff-compare-toml = Porównaj wartości TOML
diff-compare-json-lines = Porównaj linie JSON
diff-compare-blocks = Porównaj deklaracje
diff-json-lines-invalid = Każda linia w obu plikach musi zawierać jedną wartość JSON.

diff-json-lines-result =
    Pierwszy numer ścieżki jest indeksem rekordu, zaczynając od zera. Poprzednie wartości używają -, a nowe wartości używają +. Duplikaty kluczy używają ostatniej wartości.

    { $changes }

diff-toml-limit = Jest zbyt wiele wpisów TOML lub ich ścieżki są zbyt długie. Zamiast tego użyj tekstu diff.
diff-toml-invalid = Obie wersje muszą zawierać prawidłowy TOML.
diff-toml-same = Komentarze i kolejność kluczy są ignorowane.

diff-toml-result =
    Każda ścieżka pokazuje poprzednią wartość (-) i nową wartość (+). Indeksy tablic zaczynają się od zera.

    { $changes }

diff-structure-source-limit = Porównaj do 20000 linii na wersję z maksymalnie 2000 bajtów na linię.
diff-structure-no-blocks = Nie rozpoznano żadnych nazwanych bloków. Sprawdź porównanie tekstu.
diff-structure-order = Kolejność deklaracji została zmieniona.
diff-structure-other = Zmieniono tekst lub układ poza rozpoznanymi blokami.
diff-structure-same-blocks = Rozpoznane deklaracje są zgodne. Sprawdź tekst diff, aby uzyskać szczegóły.

diff-structure-blocks =
    Zakresy poprzednich (-) i nowych (+) linii dla zmienionych deklaracji. To podsumowanie rozpoznaje nazwane bloki z nawias otwierający w linii deklaracji. Porównuje ich tekst, w tym formatowanie.

    { $changes }

diff-hunk-only-line-endings =
    Zmieniły się tylko zakończenia wierszy.
    { $old ->
        [crlf] CRLF
        [lf] LF
       *[mixed] Mieszane CRLF i LF
    } → { $new ->
        [crlf] CRLF
        [lf] LF
       *[mixed] Mieszane CRLF i LF
    }
