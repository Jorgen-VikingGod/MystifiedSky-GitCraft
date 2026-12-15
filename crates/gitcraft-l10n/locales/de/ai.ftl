ai-your-draft-changed-while-this-was =
    { "" }

    Ihr Entwurf hat sich geändert, während dieser generiert wurde.

ai-generated-commit-message = Generierte Commit-Nachricht
ai-use-generated-message = Generierte Nachricht verwenden
ai-the-ai-size-limit-was-reached = Die AI-Größenbeschränkung wurde erreicht. GitCraft erstellte eine Zusammenfassung der geänderten Dateien.

ai-your-stash-title-changed-while-this =
    { $text }

    Der Titel Ihres Stashes hat sich geändert, während dieser generiert wurde.

ai-generated-stash-title = Generierter Stash-Titel
ai-use-generated-title = Generierten Titel verwenden

ai-generated-using-your-selected-ai-connection =
    { $text }

    Generiert mit der von Ihnen gewählten KI-Verbindung. Überprüfen Sie das Ergebnis, bevor Sie es verwenden.

ai-create-commits-button =
    { $count ->
        [one] Erstellen Sie { $count } Commit
       *[other] Erstellen von { $count } Commits
    }

ai-create-commits-list =
    { $list }

    Sie können dies mit Rückgängig rückgängig machen.

ai-create-commits-title =
    { $count ->
        [one] { $count } Commit erstellen?
       *[other] { $count } Commits erstellen?
    }

ai-the-request-returned-no-error-details = Die Anfrage lieferte keine Fehlerdetails zurück. Versuchen Sie es erneut oder testen Sie die Verbindung in { core-ai-settings }.
ai-could-not-generate-a-commit-message = Eine Commit-Meldung konnte nicht generiert werden. { $error }
ai-checking-which-files-to-share = Überprüfen, welche Dateien freigegeben werden sollen…
ai-send-and-continue = Senden und fortfahren
ai-send-these-untracked-files-to-ai = Diese nicht verfolgten Dateien an AI senden?
ai-writing-a-commit-message = Eine Commit-Nachricht schreiben…
ai-naming-the-stash = Stash benennen…
ai-grouping-your-changes-into-commits = Gruppieren Ihrer Änderungen in Commits…
ai-review-commit-ai-context = Überprüfen des Commit-AI-Kontexts
ai-close = Schließen
ai-preset-name = Name der Voreinstellung
ai-instructions = Anleitung
ai-ai-instruction-preset = AI-Anweisungsvorgabe
ai-save-preset = Präzesse speichern
ai-an-instruction-preset-already-has-that = Ein Anweisungs-Preset hat bereits diesen Namen für diese Funktion.
ai-delete-preset = Voreinstellung löschen
ai-explain-again = Erneut erklären
ai-explain = Erklären: { $summary }
ai-explaining-the-commit = Commit erklären…
ai-what-changes = Was { $branch } ändert
ai-explaining = { $branch } erklären…
ai-no-branch-to-compare-with = Kein Branch zum Vergleichen
ai-commit-or-stash-your-working-changes = Commit oder stash deine Arbeitsänderungen zuerst, so dass nur diese Commits neu zusammengesetzt werden.

ai-recompose-commits-text =
    { $count ->
        [one] Der neueste Commit auf diesem Branch wird rückgängig gemacht (die Änderungen bleiben im Arbeitsordner) und mit AI wieder in neue Commits zusammengesetzt. Du kannst das Ergebnis vor dem Commit überprüfen, und { app-undo } bringt den ursprünglichen Commit zurück.
       *[other] Die { $count } neuesten Commits auf diesem Branch werden rückgängig gemacht (ihre Änderungen bleiben im Arbeitsordner) und mit AI wieder in neue Commits zusammengesetzt. Du kannst das Ergebnis vor dem Commit überprüfen, und { app-undo } bringt die ursprünglichen Commits zurück.
    }

ai-recompose = Neu zusammensetzen

ai-recompose-commits-title =
    { $count ->
        [one] { $count } Commit mit AI neu zusammenstellen?
       *[other] { $count } Commits mit AI neu zusammenstellen?
    }

ai-explain-working-changes = Erklären Sie Arbeitsänderungen
ai-explaining-the-working-changes = Erklärt die geänderten Dateien.…
ai-merging-both-sides = Beide Seiten zusammenführen…
ai-writing-the-pull-request = Die Pull-Anfrage schreiben…
