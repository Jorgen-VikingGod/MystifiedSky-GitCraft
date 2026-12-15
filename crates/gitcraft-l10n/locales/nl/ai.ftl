ai-your-draft-changed-while-this-was =
    { "" }

    Uw concept is gewijzigd terwijl dit werd gegenereerd.

ai-generated-commit-message = Aangemaakt commit bericht
ai-use-generated-message = Gegenereerd bericht gebruiken
ai-the-ai-size-limit-was-reached = De AI-groottelimiet is bereikt. GitCraft heeft een samenvatting gemaakt van de gewijzigde bestanden.

ai-your-stash-title-changed-while-this =
    { $text }

    Je stash titel is veranderd terwijl deze werd gegenereerd.

ai-generated-stash-title = Gegenereerde stash titel
ai-use-generated-title = Gegenereerde titel gebruiken

ai-generated-using-your-selected-ai-connection =
    { $text }

    Gegenereerd met behulp van de door u geselecteerde AI-verbinding. Bekijk het resultaat voordat u het gebruikt.

ai-create-commits-button =
    { $count ->
        [one] Maak { $count } commit aan
       *[other] Maak { $count } commits aan
    }

ai-create-commits-list =
    { $list }

    U kunt dit ongedaan maken met Ongedaan maken.

ai-create-commits-title =
    { $count ->
        [one] { $count } commit maken?
       *[other] { $count } commits maken?
    }

ai-the-request-returned-no-error-details = De aanvraag gaf geen foutdetails terug. Probeer het opnieuw of test de verbinding in { core-ai-settings }.
ai-could-not-generate-a-commit-message = Kon een commitboodschap niet genereren. { $error }
ai-checking-which-files-to-share = Controleren welke bestanden u wilt delen…
ai-send-and-continue = Verzenden en doorgaan
ai-send-these-untracked-files-to-ai = Deze niet-getraceerde bestanden naar AI sturen?
ai-writing-a-commit-message = Een commit bericht schrijven…
ai-naming-the-stash = Stash benoemen…
ai-grouping-your-changes-into-commits = Je wijzigingen groeperen in commits…
ai-review-commit-ai-context = AI-context voor commit bekijken
ai-close = Sluiten
ai-preset-name = Naam van voorinstelling
ai-instructions = Instructies
ai-ai-instruction-preset = AI instructie voorinstelling
ai-save-preset = Voorinstelling opslaan
ai-an-instruction-preset-already-has-that = Een instructievoorinstelling heeft al die naam voor deze functie.
ai-delete-preset = Voorinstelling verwijderen
ai-explain-again = Leg het opnieuw uit
ai-explain = Uitleggen: { $summary }
ai-explaining-the-commit = De commit uitleggen…
ai-what-changes = Wat { $branch } verandert
ai-explaining = { $branch } uitleggen…
ai-no-branch-to-compare-with = Geen branch om mee te vergelijken
ai-commit-or-stash-your-working-changes = Commiteer of stash eerst je werkende wijzigingen, zodat alleen deze commits opnieuw worden samengesteld.

ai-recompose-commits-text =
    { $count ->
        [one] De nieuwste commit op deze branch wordt ongedaan gemaakt (de wijzigingen blijven in de werkmap) en opnieuw samengesteld in nieuwe commits met AI. Je kunt het resultaat bekijken voordat het wordt gecommit, en { app-undo } brengt de originele commit terug.
       *[other] De { $count } nieuwste commits op deze branch worden ongedaan gemaakt (hun wijzigingen blijven in de werkmap) en opnieuw samengesteld in nieuwe commits met AI. Je kunt het resultaat bekijken voordat het wordt gecommit, en { app-undo } brengt de originele commits terug.
    }

ai-recompose = Opnieuw samenstellen

ai-recompose-commits-title =
    { $count ->
        [one] { $count } commit opnieuw samenstellen met AI?
       *[other] { $count } commits opnieuw samenstellen met AI?
    }

ai-explain-working-changes = Werkwijzigingen uitleggen
ai-explaining-the-working-changes = Uitleg van de werkende wijzigingen…
ai-merging-both-sides = Samenvoegen van beide zijden…
ai-writing-the-pull-request = Het schrijven van het pull verzoek…
