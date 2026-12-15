ai-your-draft-changed-while-this-was =
    { "" }

    Ditt utkast ändrades medan det här genererades.

ai-generated-commit-message = Genererat commit-meddelande
ai-use-generated-message = Använd genererat meddelande
ai-the-ai-size-limit-was-reached = Storleksgränsen för AI har nåtts. GitCraft förberedde en sammanfattning av de ändrade filerna.

ai-your-stash-title-changed-while-this =
    { $text }

    Din stash titel ändrades medan detta genererades.

ai-generated-stash-title = Genererad stash-titel
ai-use-generated-title = Använd genererad titel

ai-generated-using-your-selected-ai-connection =
    { $text }

    Genereras med din valda AI-anslutning. Granska resultatet innan du använder det.

ai-create-commits-button =
    { $count ->
        [one] Skapa { $count } commit
       *[other] Skapa { $count } commits
    }

ai-create-commits-list =
    { $list }

    Du kan ångra detta med Ångra.

ai-create-commits-title =
    { $count ->
        [one] Skapa { $count } commit?
       *[other] Skapa { $count } commits?
    }

ai-the-request-returned-no-error-details = Förfrågan returnerade inga feldetaljer. Försök igen eller testa anslutningen i { core-ai-settings }.
ai-could-not-generate-a-commit-message = Kunde inte generera ett incheckningsmeddelande. { $error }
ai-checking-which-files-to-share = Kontrollera vilka filer som ska delas…
ai-send-and-continue = Skicka och fortsätt
ai-send-these-untracked-files-to-ai = Skicka dessa ospårade filer till AI?
ai-writing-a-commit-message = Skriva ett commit-meddelande…
ai-naming-the-stash = Namnge lägg undan…
ai-grouping-your-changes-into-commits = Gruppera dina ändringar i commits…
ai-review-commit-ai-context = Granska AI-kontexten för commit
ai-close = Stäng
ai-preset-name = Förinställt namn
ai-instructions = Instruktioner
ai-ai-instruction-preset = AI instruktion förinställning
ai-save-preset = Spara förinställning
ai-an-instruction-preset-already-has-that = En instruktionsförinställning har redan det namnet för den här funktionen.
ai-delete-preset = Ta bort förinställning
ai-explain-again = Förklara igen
ai-explain = Förklara: { $summary }
ai-explaining-the-commit = Förklara incheckning…
ai-what-changes = Vad { $branch } förändrar
ai-explaining = Förklara { $branch }…
ai-no-branch-to-compare-with = Ingen gren att jämföra med
ai-commit-or-stash-your-working-changes = Gör först en commit av dina lokala ändringar eller lägg dem i en stash så att bara dessa commits sätts samman på nytt.

ai-recompose-commits-text =
    { $count ->
        [one] Den senaste commiten på denna gren ångras (dess ändringar stannar kvar i arbetskatalogen) och sammanställs igen till nya commits med AI. Du kan granska resultatet innan det är commitat, och Ångra tar tillbaka den ursprungliga commiten.
       *[other] De { $count } nyaste commitsen på denna gren ångras (deras ändringar stannar kvar i arbetsmappen) och sammanställs igen till nya commits med AI. Du kan granska resultatet innan det committas, och Ångra tar tillbaka de ursprungliga commitsen.
    }

ai-recompose = Rekonstruera

ai-recompose-commits-title =
    { $count ->
        [one] Recompose { $count } commit med AI?
       *[other] Omkomponera { $count } commits med AI?
    }

ai-explain-working-changes = Förklara arbetsförändringar
ai-explaining-the-working-changes = Förklaring av de ändringar som görs…
ai-merging-both-sides = Sammanfoga båda sidor…
ai-writing-the-pull-request = Skriva pull-förfrågan…
