agents-choose-a-coding-agent-in-preferences = Wybierz agenta kodowania w obszarze Preferencje > Narzędzia zewnętrzne.
agents-this-session-has-an-invalid-resume = Ta sesja ma nieprawidłowy identyfikator CV.
agents-choose-powershell-in-terminal-preferences-to = Wybierz PowerShell w Preferencjach terminala, aby użyć tej ścieżki pliku wykonywalnego.
agents-no-saved-sessions = Brak zapisanych sesji
agents-recent-saved-activity = Ostatnia zapisana aktywność
agents-saved-turn-completed = Zapisana tura zakończona
agents-older-saved-activity = Starsza zapisana aktywność
agents-agent = Agent
agents-new-branch-name = Nowa nazwa gałęzi
agents-start = Uruchom
agents-start-an-agent-session-in-a = Rozpocznij sesję agenta w nowym worktree
agents-start-an-agent-session-for-this = Uruchom sesję agenta dla tego problemu
agents-adding-worktree = Dodawanie worktree…
agents-open-a-repository-to-see-its = Otwórz repozytorium, aby zobaczyć jego worktrees i zapisane sesje kodowania.
agents-coding-agent = Agent kodujący
agents-worktrees = Drzewa robocze
agents-filter-worktrees-and-sessions = Filtruj drzewa robocze i sesje
agents-sort-as-git-lists-them = Sortuj: jak Git je wyświetla
agents-sort-by-branch-name = Sortuj: według nazwy oddziału
agents-sort-latest-agent-activity-first = Sortuj: najpierw najnowsza aktywność agenta
agents-choose-coding-agent = Wybierz agenta kodowania
agents-agent-preferences = Preferencje agenta
agents-start-in-this-repositorys-terminal = Uruchom w terminalu tego repozytorium
agents-more-agent-options = Więcej opcji agenta
agents-choose-a-coding-agent = Wybierz agenta kodowania
agents-start-session = Rozpocznij { $agent } sesję
agents-start-in-a-new-worktree-now = Rozpocznij w nowym drzewie roboczym
agents-start-in-new-worktree = Rozpocznij w nowym drzewie roboczym…
agents-finding-saved-sessions = Znajdowanie zapisanych sesji…
agents-could-not-read-saved-sessions = Nie udało się odczytać zapisanych sesji.
agents-no-recent-hook-reports = Brak ostatnich raportów o hakach
agents-enable-the-hook-for-claude-code = Włącz hook dla Claude Code lub Codex CLI, a następnie uruchom agenta w jego worktree.
agents-agent-preferences-2 = Preferencje agenta
agents-no-matching-worktrees-or-sessions = Brak pasujących drzew roboczych lub sesji.
agents-codex-cli-and-claude-code-session = Historia sesji Codex CLI i Claude Code
agents-runs-in-the-terminal = { " " }· { $agent } biegnie w terminalu.
agents-open-worktree = Otwórz drzewo robocze
agents-view-working-changes = Zobacz pracujące zmiany
agents-worktree-actions = Akcje drzewa roboczego
agents-start-here = Zacznij { $agent } tutaj
agents-show-agent-terminal = Pokaż terminal agenta
agents-no-terminal-is-running-in-this = W tym worktree nie działa terminal.
agents-copy-worktree-path = Kopiuj ścieżkę worktree
agents-view-changes = Wyświetl zmiany
agents-locked = Zablokowane
agents-no-file-changes = Brak zmian plików
agents-changes-unavailable = Zmiany niedostępne
agents-loading-changes = Ładowanie zmian…
agents-running = Bieganie
agents-waiting-for-you = Czekam na Ciebie
agents-asking-permission = Prośba o zgodę
agents-done = Gotowe
agents-hook-report = Raport o haczyku · { $when }

agents-reported-worktree-working-folder =
    Zgłoszone { $recorded }
    Worktree· { $path }
    Folder roboczy · { $cwd }

agents-wants-to-use = Chce używać { $tool }
agents-allow = Zezwól
agents-deny = Odmów

agents-sessions =
    { $count ->
        [one] { $count } sesja
        [few] { $count } sesje
        [many] { $count } sesji
       *[other] { $count } sesji
    }

agents-session-history-reflects-activity-saved-by = Historia sesji odzwierciedla aktywność zapisaną przez agenta.
agents-resume = Kontynuuj
agents-copy-resume-command = Skopiuj polecenie kontynuacji
agents-copy-session-id = Kopiuj id sesji
agents-resume-session = Kontynuuj sesję

agents-browse-all-sessions =
    { $count ->
        [one] Przeglądaj { $count } sesję
        [few] Przeglądaj wszystkie { $count } sesje
        [many] Przeglądaj wszystkie { $count } sesji
       *[other] Przeglądaj wszystkie { $count } sesji
    }

agents-show-recent-sessions = Pokaż ostatnie sesje
agents-terminal = Terminal { $number }
agents-new-terminal = Nowy terminal
agents-kill-this-terminal-session = Zabija tę sesję terminala
agents-minimize-the-terminal = Zminimalizowanie terminala
agents-restore-the-terminal = Przywróć terminal
agents-find-in-terminal-ctrl-shift-f = Znajdź w terminalu (Ctrl+Shift+F)
agents-hide-the-terminal-ctrl = Ukryj terminal (Ctrl+`)
agents-the-terminal-could-not-start = Terminal nie mógł się uruchomić: { $error }
agents-the-shell-has-exited-open-a = Powłoka została zamknięta. Otwórz nowy terminal za pomocą +.
agents-input-not-sent = Wejście nie wysłane: { $error }
agents-copy = Kopiuj
agents-paste = Wklej
agents-clear = Wyczyść
agents-find-in-terminal = Znajdź w terminalu
agents-no-match = Brak dopasowania
agents-previous-match-shift-enter = Poprzedni mecz (Shift+Enter)
agents-next-match-enter = Następny mecz (Enter)
agents-close-terminal-search-esc = Zamknij wyszukiwanie terminala (Esc)
