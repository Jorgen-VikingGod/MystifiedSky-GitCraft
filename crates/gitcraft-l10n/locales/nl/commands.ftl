commands-select-a-commit-before-creating-a = Selecteer een commit voordat u een tag maakt.
commands-git-signs-all-tags = Git ondertekent alle tags
commands-git-signs-annotated-tags = Git tekent geannoteerde tags
commands-git-tag-signing-is-off = Git tag ondertekening is uitgeschakeld
commands-gits-default-key = Git's standaard sleutel

commands-commit-signing-on-open =
    Commit { $sha }
    { $summary }

    Tekenen op open · { $signing }

commands-the-local-branch-is-no-longer = De lokale vestiging { $name } is niet meer beschikbaar.
commands-has-no-upstream-branch-configured = { $name } heeft geen upstream branch geconfigureerd.
commands-the-upstream-is-missing-locally-fetch = De upstream { $upstream } ontbreekt lokaal. Fetch de remote of het upstream of update de upstream van de branch.
commands-unresolved-gitlink-conflict = Ongelost gitlink conflict
commands-no-checkout = Geen checkout mogelijk
commands-checkout-has-local-changes = Checkout heeft lokale wijzigingen
commands-checkout-is-clean = Checkout is schoon
commands-checkout-status-unavailable = Checkout status niet beschikbaar

commands-path-configured-url-recorded-in-parent =
    Pad { $file }
    Configuratie URL { $url }

    Vastgelegd in parent HEAD { $recorded }
    Klaargezet in ouder index { $staged }
    Uitgecheckt { $checked_out }
    { $status }

commands-submodule-details = Details van submodule
commands-leave-empty-to-inspect-only = Laat leeg om alleen te inspecteren
commands-new-remote-url = Nieuwe remote URL
commands-close = Sluiten
commands-review-url-change = URL-wijziging bekijken
commands-git-will-also-synchronize-the-remote = Git zal ook de remote URL voor deze geregistreerde submodule synchroniseren.
commands-git-will-use-the-new-url = Git zal de nieuwe URL gebruiken de volgende keer dat deze submodule geïnitialiseerd wordt.

commands-gitmodules-submodule-url-current-new-the =
    { "." }gitmodules · submodule.{ $name }.url

    Huidig
    { $url }

    Nieuw
    { $new_url }

    { $sync }
    De vastgelegde revisie en werkbestanden blijven zoals ze zijn.

commands-review-submodule-url-change = URL-wijziging van submodule bekijken
commands-update-url = URL bijwerken
commands-copied-to-clipboard = Kopieer naar klembord

commands-name-already-exists =
    { $kind ->
        [branch] De tak { $name } bestaat al.
       *[tag] De tag { $name } bestaat al.
    }

commands-create-branch-2 = Branch aanmaken
commands-create-branch-here = Maak hier een vestiging aan
commands-branch-name = Branchnaam
commands-create-annotated-tag = Geannoteerde tag maken
commands-create-tag-2 = Maak een tag aan
commands-reading-the-target-commit-and-tag = De instellingen voor committen en tagondertekenen lezen…
commands-annotation-message = Bericht met annotatie
commands-annotation-message-optional = Annotatiebericht (optioneel)
commands-tag-name = Tag naam
commands-enter-an-annotation-message = Voer een annotatiebericht in.
commands-new-branch-name = Nieuwe taknaam
commands-rename = Hernoem { $name }
commands-rename-2 = Naam wijzigen
commands-create-branch-from-stash = Branch aanmaken vanuit stash
commands-stash-changes-and-keep-staged = Stash maken en klaargezette wijzigingen behouden
commands-stash-untracked-files-only-2 = Alleen niet-gevolgde bestanden in de stash zetten
commands-stash-changes = Wijzigingen in Stash
commands-stash-title-optional = Stash titel (optioneel)
commands-set-an-upstream-branch-before-pulling = Zet een stroomopwaartse tak voordat u trekt.
commands-choose-the-remote-branch-this-local = Kies de remote branch waar deze lokale branch vanuit moet pullen.
commands-choose-upstream = Kies voor Upstream
commands-set-an-upstream-branch = Upstream branch instellen?
commands-compare-with-upstream = Vergelijk met upstream
commands-reading-the-local-and-upstream-branch = De lokale en upstream branch tips lezen…
commands-fetch-a-remote-to-list-its = Fetch een remote om zijn branches te bekijken.
commands-stop-tracking = Stop volgen
commands-remote-branch-2 = Filiaal op afstand
commands-choose-an-upstream-for = Kies een stroomopwaarts voor { $branch }.
commands-authors = Auteurs
commands-name-or-email-one-per-line = Naam of e-mail, één per regel
commands-committer-date-from-utc = Committer datum vanaf (UTC)
commands-committer-date-through-utc = Committer datum tot (UTC)
commands-file-or-folder-path = Bestands- of mappad
commands-changes-containing = Wijzigingen die bevatten
commands-added-or-removed-lines-matching-a = Toegevoegde of verwijderde regels die overeenkomen met een reguliere expressie
commands-added-or-removed-text = Tekst toegevoegd of verwijderd
commands-content-search = Zoeken naar inhoud
commands-filter-commit-history = Commit geschiedenis filteren
commands-search-the-selected-branches-across-their = Zoek de geselecteerde branches door hun volledige geschiedenis heen, voer één auteur per regel in om met een van hen overeen te komen.
commands-save-filter = Filter opslaan…
commands-enter-at-least-one-history-filter = Voer ten minste één geschiedenisfilter in voordat u opslaat.
commands-saved-filters = Opgeslagen filters…
commands-apply-filters = Filters toepassen
commands-filter-name = Naam van filter
commands-save-and-apply = Opslaan en toepassen
commands-save-history-filter = Geschiedenisfilter opslaan
commands-enter-a-filter-name-of-1 = Voer een filternaam in van 1 tot 80 tekens.
commands-that-name-already-exists-choose-another = Deze naam bestaat al. Kies een andere naam of verwijder het opgeslagen filter.
commands-saved-filter = Opgeslagen filter
commands-filters-are-saved-for-this-repository = Filters worden opgeslagen voor deze opslagplaats.
commands-saved-history-filters = Filters voor opgeslagen geschiedenis
commands-delete-saved-filter = Opgeslagen filter verwijderen
commands-apply-filter = Filter toepassen
commands-remote-details = Remote details· { $name }
commands-reading-remote-destinations = Afgelegen bestemmingen lezen…
commands-fetch = Fetch
commands-tracking-branches = Volgende branches
commands-no-local-branches-track-this-remote = Geen lokale vestigingen volgen deze remote.
commands-current = Huidige
commands-tracks = volgt
commands-missing-locally = Ontbreekt lokaal
commands-edit-remote = Afstandsbediening bewerken
commands-fetch-url = URL voor ophalen
commands-name = Naam
commands-push-url = URL voor pushen
commands-use-gits-configured-default = Gebruik Git's geconfigureerde standaard
commands-save = Opslaan
commands-enter-a-fetch-url = Voer een fetch URL in.
commands-remove = Verwijderen van { $name }?
commands-remove-2 = Verwijderen
commands-the-remote-and-its-remote-tracking = De remote en zijn remote-tracking branches worden verwijderd uit deze repository, er verandert niets op de server.
commands-create-a-new-branch-from = Maak een nieuwe tak aan van { $start }
commands-create-this-as-a-new-branch = Maak dit aan als een nieuwe branch van de uitgecheckte commit
commands-folder-for-the-worktree = Map voor de werkboom
commands-branch = Branch
commands-existing-branch-or-a-new-branch = Een bestaande branch of een nieuwe branch naam
commands-a-worktree-is-a-second-working = Een werkboom is een tweede werkmap voor dezelfde Repository, met zijn eigen branch uitgevinkt.
commands-create-worktree = Maak Werkboom aan
commands-checking-the-folder-and-branch = De map en de tak controleren…
commands-worktree-already-exists = Worktree bestaat al
commands-edit-details = Details bewerken
commands-open-worktree = Open Werkboom
commands-lock = Vergrendelen
commands-lock-worktree = Werkboom vergrendelen
commands-message-optional = Uw bericht (optioneel):
commands-checking-the-folder-and-its-git = De map en de Git-status controleren…
commands-review-worktree-removal = Bekijk verwijdering werkboom
commands-could-not-check-worktree = Kon werkboom niet controleren

commands-this-worktree-is-locked-unlock-it =
    Deze werkboom is vergrendeld. Ontgrendel deze vanuit het Werkbomen menu voordat u deze verwijdert.

    { $path }

commands-worktree-is-locked = Werkboom is vergrendeld

commands-the-worktree-folder-is-missing-only =
    De werkboommap ontbreekt. Alleen de verouderde registratie wordt verwijderd.

    { $path }

commands-the-git-link-is-missing-the =
    De Git-koppeling ontbreekt. De map en de bestanden erin blijven behouden.

    { $path }

commands-unresolved-conflicts = { " " }· Onopgeloste conflicten

commands-staged-unstaged-untracked-deleting-these-changes =
    Klaargezet { $staged } · Niet klaargezet { $unstaged } · Niet gevolgd { $untracked }{ $conflicts }

    Het verwijderen van deze wijzigingen vereist een aparte Force Remove bevestiging.

commands-no-staged-unstaged-or-untracked-changes = Geen klaargezette, niet-klaargezette of niet-getrackte wijzigingen. De map en zijn bestanden, inclusief genegeerde bestanden, worden verwijderd.
commands-remove-registration = Verwijder de registratie
commands-remove-worktree = Verwijder Werkboom
commands-remove-worktree-2 = Werkboom verwijderen?

commands-the-branch-will-be-kept =
    { $intro }

    De branch wordt behouden.

commands-also-delete-the-branch = Verwijder ook de tak { $branch }
commands-also-delete-from-the-remote = Verwijder ook { $upstream } van de afstandsbediening
commands-save-or-discard-open-editor-changes = Sla of negeer open editorwijzigingen in de werkboom voordat u deze verwijdert.

commands-local-branch-will-also-be-deleted =
    { "" }

    Ook lokaal filiaal { $branch } wordt verwijderd.

commands-remote-branch-will-also-be-deleted = { " " }De remote branch { $remote_branch } wordt ook verwijderd.

commands-this-worktree-has-local-changes-force =
    Deze werkboom heeft lokale wijzigingen. Forceer verwijdering verwijdert de map en alle bestanden permanent op:

    { $path }

    Klaargezette wijzigingen, niet-klaargezette wijzigingen, niet-getrackte bestanden en genegeerde bestanden in deze map zullen verloren gaan. Commit of back-up alles wat u wilt behouden voordat u verdergaat.{ $branches }

commands-force-remove = Forceer verwijderen
commands-force-remove-worktree = Forceren verwijderen worktree?
commands-path = Pad
commands-remote-url = URL van remote
commands-reading-revisions-and-working-tree = Revisies lezen en werkboom…
commands-initialize-gitflow = Initialiseer Gitflow
commands-update-gitflow-config = Gitflow-configuratie bijwerken
commands-main-master = Main/Master
commands-develop = Ontwikkelen
commands-feature-prefix = Feature voorprefix
commands-release-prefix = Release-voorvoegsel
commands-hotfix-prefix = Voorvoegsel van hotfix
commands-version-tag-prefix = Versie Tag voorvoegsel
commands-changing-these-prefixes-will-cause-any = Het wijzigen van deze voorlopers zal ervoor zorgen dat bestaande branches met verschillende voorlopers door Gitflow worden genegeerd.

commands-gitflow-name =
    { $kind ->
        [feature] Featurenaam
        [release] Releaseversie
       *[hotfix] Hotfixversie
    }

commands-gitflow-start =
    { $kind ->
        [feature] Feature starten
        [release] Release starten
       *[hotfix] Hotfix starten
    }

commands-gitflow-finish-named =
    { $kind ->
        [feature] Feature afronden· { $name }
        [release] Release afronden· { $name }
       *[hotfix] Hotfix afronden· { $name }
    }

commands-delete-branch = Verwijder een tak
commands-tag-message = Tagbericht
commands-tag-message-2 = tag bericht
commands-review-finish = Review afronden
commands-gitflow-finish-unavailable = Gitflow afronding niet beschikbaar
commands-review-gitflow-finish = Bekijk Gitflow finish · { $name }

commands-source =
    Bron· { $branch }
    { $sha }

commands-previously-merged-into =
    { "" }

    Voorheen samengevoegd met { $branch }

commands-merge-into =
    { "" }

    Samenvoegen met { $branch }
    { $sha }

commands-gitflow-finish =
    { $kind ->
        [feature] Feature afronden
        [release] Release afronden
       *[hotfix] Hotfix afronden
    }

commands-reuse-tag-at =
    { "" }
    Tag { $tag } bij { $existing } opnieuw gebruiken

commands-create-annotated-tag-on-the-merge =
    { "" }
    Maak een geannoteerde tag { $tag } aan op het samenvoegresultaat.

commands-delete-the-source-branch-after-the =
    { "" }

    Verwijder de bron branch nadat de merging is geslaagd.

commands-keep-the-source-branch =
    { "" }

    Bewaar de bron branch.

commands-optimize-local-git-data-rebuild-the = Optimaliseer lokale Git data, herbouw de commit grafiek, of ruim verouderde remote-tracking branches op.
commands-run-garbage-collection = Voer afvalverwijdering uit
commands-run-git-garbage-collection = Git garbage collection uitvoeren?
commands-git-may-remove-unreachable-objects-according = Git kan onbereikbare objecten verwijderen volgens de geconfigureerde vervaldatum, maar benoemde branches, tags en stash-items blijven beschikbaar.
commands-run-maintenance = Voer onderhoud uit
commands-write-commit-graph = Commit grafiek schrijven
commands-fetch-and-prune-remotes = Fetch en prune remotes
commands-add-a-remote-before-fetching-history = Voeg een afstandsbediening toe voordat u de geschiedenis ophaalt.
commands-fetch-500-more-commits = Fetch 500 meer commits
commands-fetch-all-history = Alle geschiedenis ophalen
commands-download-filtered-objects = Gefilterde objecten downloaden
commands-this-repository-already-has-complete-history = Deze repository heeft al een volledige geschiedenis.
commands-choose-how-much-to-download-full = Kies hoeveel u wilt downloaden. Volledige geschiedenis of gefilterde objecten kunnen groot zijn.
commands-no-discarded-changes-to-recover = Geen weggegooide wijzigingen om te herstellen.
commands-backup = Back-up
commands-recover-discarded-changes = Verworpen wijzigingen herstellen
commands-restores-the-files-and-staging-from = Herstelt de bestanden en staging van deze back-up. Als uw huidige wijzigingen overlappen, kan Git de herstelling weigeren of conflicten melden.
commands-restore = Herstellen
commands-after = Na
commands-before = Voor
commands-compare = Vergelijken
commands-compare-two-versions-of-a-series = Vergelijk twee versies van een reeks commits, zoals voor en na een rebase.
commands-no-commits-to-compare = Geen commits om te vergelijken.
commands-compare-commit-ranges-2 = Vergelijk commitbereiken: { $before } → { $after }
commands-search-the-last-200-entries = Zoek in de laatste 200 inzendingen
commands-pattern-for-example-psd-or-assets = Patroon (bijvoorbeeld *.psd of assets/**)
commands-track = Volg
commands-track-with-git-lfs = Track met Git LFS
commands-checking-the-local-cache = De lokale cache controleren…
commands-git-lfs-cache = Git LFS-cache
commands-git-lfs-found-no-cached-objects = Git LFS vond geen gecachte objecten die in aanmerking komen voor opruiming.

commands-git-lfs-found-cached-totaling-older =
    { $path }

    { $count ->
        [one] Git LFS vond { $count } gecachte object met een totaal van { $size }.
       *[other] Git LFS vond { $count } gecachte objecten met een totaal van { $size }.
    }
    Oudere revisies moeten deze bestanden opnieuw downloaden.

commands-has-no-git-lfs-batch-endpoint =
    { $estimate }

    { $remote } heeft geen Git LFS batch-endpoint om deze back-ups te verifiëren. De cache kan hier worden bekeken.

commands-before-clearing-the-cache-git-lfs =
    { $estimate }

    Voordat de cache wordt geleegd, controleert Git LFS of elk kandidaat is geback-upt op { $remote }. Als de verificatie faalt, stopt de opruiming.

commands-review-git-lfs-cache-cleanup-2 = Bekijk Git LFS cache opschonen
commands-verify-and-prune = Verifiëren en snoeien
commands-more-actions = Meer acties
commands-reset-to-this-commit = Reset { $branch } naar deze commit
commands-soft-keep-all-changes = Zacht - behoud alle wijzigingen
commands-mixed-keep-working-copy-but-reset = Gemengd - werkkopie behouden maar index opnieuw instellen
commands-hard-discard-all-changes = Hard - alle wijzigingen verwijderen
commands-reset-to-this-commit-2 = Reset { $branch } naar deze commit?
commands-hard-reset-throws-away-all-uncommitted = Een harde reset verwerpt alle wijzigingen die nog niet zijn gecommit. Ongedaan maken kan de branch terugzetten, maar kan de verworpen wijzigingen niet herstellen.
commands-reset-hard = Hard opnieuw instellen
commands-fast-forward-to = Snel vooruit { $branch } tot { $to }
commands-merge-into-2 = { $branch } samenvoegen met { $into }
commands-rebase-onto = Rebase { $branch } naar { $onto }
commands-push-2 = Push { $branch }
commands-move-to-without-a-merge-commit = Verplaats { $branch } naar { $to } zonder een merge commit.
commands-merge-into-git-fast-forwards-when = Merge { $branch } naar { $into }. Git doet een fast-forward wanneer mogelijk.
commands-replay-s-commits-on-top-of = Herhaal { $branch }'s commits bovenop { $onto }.
commands-send-to-its-configured-push-destination = Stuur { $branch } naar de geconfigureerde pushbestemming.
commands-runs-in = { " " }Loopt in { $worktree }.
commands-checks-out-in-this-worktree = { " " }Checkt { $branch } uit in deze worktree.
commands-updates-the-current-worktree = { " " }Update de huidige werkboom.
commands-one-of-the-selected-refs-is = Een van de geselecteerde referenties is niet meer beschikbaar.
commands-one-of-the-selected-branches-changed = Een van de geselecteerde branches is gewijzigd. Bekijk de huidige branches en probeer het opnieuw.
commands-check-out-or-first-to-merge = Check eerst { $target } of { $source } uit om ze samen te voegen of te rebasen.
commands-start-a-pull-request-from-into = Een pull request starten van { $source } naar { $into }
commands-open-the-pull-request-form-with = Open het pull request formulier met deze branches geselecteerd.
commands-branch-actions-2 = Branch Acties…
commands-checkout-2 = Schakel over naar { $name }
commands-open-worktree-for = Open werkboom voor { $name }
commands-squash-merge-into = Squash { $branch } samenvoegen tot { $into }
commands-interactive-rebase-onto = Interactieve Rebase { $branch } naar { $onto }
commands-push-3 = Push { $name }
commands-compare-with-upstream-2 = Vergelijk met upstream · { $upstream }
commands-pull-fast-forward-only = Pull { $name } (alleen snel vooruit)
commands-start-a-pull-request-from = Start een pull request vanaf { $name }
commands-the-hosting-service = De hosting service
commands-view-pull-request-on = Bekijk pullverzoek #{ $number } op { $host }
commands-copy-link-for-pull-request = Kopieer link voor pull request #{ $number }
commands-explain-branch-changes-preview = Branchwijzigingen laten uitleggen door AI (voorbeeld)
commands-set-upstream-now-deleted = Upstream instellen (nu { $upstream }, verwijderd)
commands-set-upstream-now = Upstream instellen (nu { $upstream })
commands-create-worktree-from = Maak werkboom aan uit { $name }
commands-rename-commit = Hernoem commit
commands-create-tag-here = Maak hier een tag aan
commands-remove-worktree-and-delete = Verwijder werkboom en verwijder { $name }…
commands-delete = Verwijderen { $name }
commands-delete-2 = Verwijderen { $n }?
commands-delete-3 = Verwijderen
commands-the-branch-label-is-removed-you = Het taklabel wordt verwijderd. Je kunt dit ongedaan maken met Ongedaan maken.
commands-delete-and = { $branch } en { $upstream } schrappen…
commands-delete-and-2 = Verwijder { $branch } en { $upstream }?
commands-the-local-branch-is-removed-undo = De lokale branch wordt verwijderd ({ app-undo } herstelt het) en { $upstream } wordt voor iedereen verwijderd op de externe server.
commands-delete-both = Beide verwijderen
commands-delete-from-the-remote = Verwijder { $branch } van de remote?
commands-this-removes-the-branch-on-the = Dit verwijdert de branch op de externe server voor iedereen.
commands-hide-in-the-graph = Verberg in de grafiek
commands-show-in-the-graph = Toon in de grafiek
commands-solo = Solo
commands-stop-soloing-this-branch = Stop met soloen van deze branch
commands-pin-to-left = Pin naar links
commands-unpin-from-left = Ontpin van Links
commands-stop-soloing-all-branches = Stop met het soloeren van alle branches
commands-copy-branch-name = Kopieer branch naam
commands-copy-commit-sha = Kopieer commit sha
commands-copy-link-to-branch = Kopieer link naar branch
commands-checkout-the-commit-at = Checkout de commit op { $name }
commands-stop-solo = Stop Solo spelen
commands-show-annotation = Toon annotatie
commands-this-tag-has-no-annotation = Deze tag heeft geen annotatie.
commands-push-to-remote = Push { $name } naar afstandsbediening
commands-delete-from-remote = Verwijder { $name } van de afstandsbediening
commands-delete-from = { $tag } verwijderen uit { $remote }?
commands-delete-remote-tag = Verwijder Remote Tag
commands-this-deletes-the-tag-on-the = Dit verwijdert de tag op de remote voor iedereen. Uw lokale tag wordt behouden.
commands-delete-locally = { $name } lokaal verwijderen
commands-copy-tag-name = Kopieer tagnaam
commands-copy-link-to-this-tag = Kopieer link naar deze tag
commands-cherry-pick-commit = Geselecteerde commit toepassen
commands-revert-commit = Commit terugdraaien
commands-relative-to-parent = Relatief ten opzichte van ouder { $number }: { $sha }{ $summary }
commands-relative-to-parent-2 = { $action } relatief ten opzichte van ouder { $number }?
commands-cherry-pick-merge-against-parent = Pas de wijzigingen van de samenvoeging toe in vergelijking met bovenliggende { $number } ({ $parent }).
commands-revert-merge-against-parent = Maak de wijzigingen van de samenvoeging ongedaan in vergelijking met bovenliggende { $number } ({ $parent }).
commands-cherry-pick = Cherry Pick spelen
commands-revert = Revert
commands-bisect = Bisect
commands-mark-this-commit-good = Markeer deze commit als goed
commands-mark-this-commit-bad = Markeer deze commit als slecht
commands-skip-this-commit = Sla deze commit over
commands-start-bisect-here-bad = Begin hier met bisect (slecht)
commands-known-good-commit-branch-or-tag = Bekende commit, branch of tag
commands-start-bisect = Begin bisect

commands-squash-commits =
    { $count ->
        [one] { $count } commit samenvoegen
       *[other] { $count } commits samenvoegen
    }

commands-cherry-pick-commits =
    { $count ->
        [one] { $count } geselecteerde commit toepassen
       *[other] { $count } geselecteerde commits toepassen
    }

commands-checkout-branch = Branch wisselen
commands-checkout-this-commit-detached-head = Dit commit selecteren (losgekoppeld HEAD)
commands-this-commit = Deze commit
commands-create-worktree-from-2 = Werkboom maken vanaf
commands-create-annotated-tag-here = Maak hier een geannoteerde tag aan
commands-copy-commit-message = Kopieer commit bericht
commands-copy-link-to-this-commit = Kopieer link naar deze commit
commands-create-fixup-commit-for-this-commit = Maak een fixup commit voor deze commit
commands-commit-the-currently-staged-changes-as = Commit de momenteel klaargezette wijzigingen als een fixup voor “{ $summary }”?
commands-create-fixup = Fixup aanmaken
commands-create-fixup-commit = Fixup commit aanmaken
commands-rebase-onto-this-commit = Rebase { $branch } op deze commit
commands-edit-commit-history = Commit geschiedenis bewerken
commands-create-patch-from-commit = Patch maken van commit
commands-share-a-private-patch = Een privépatch delen
commands-push-and-start-a-pull-request = Push { $branch } en start een pull request
commands-compare-commit-against-working-directory = Vergelijk commit met de werkmap
commands-copy-branch-name-2 = Kopieer branch naam: { $name }
commands-pin-to-left-2 = Pin naar links: { $name }
commands-unpin-from-left-2 = Ontpin { $name } van Links
commands-solo-2 = Solo: { $name }
commands-select-a-commit-on-the-checked = Selecteer een commit op de uitgecheckte branch

commands-interactive-rebase-children-of =
    { $count ->
        [one] Interactief Rebase { $count } kind van { $sha }
       *[other] Interactieve Rebase { $count } kinderen van { $sha }
    }

commands-interactive-rebase-from-here = Interactive Rebase { $branch } vanaf hier

commands-recompose-commits-with-ai =
    { $count ->
        [one] Hercomponeer { $count } commit vanaf hier met AI
       *[other] Hercomponeer { $count } commits vanaf hier met AI
    }

commands-squash-into-the-commit-below = Squash in de commit hieronder
commands-drop-commit = Verwijder commit
commands-move-commit-up = Verplaats commit omhoog
commands-move-commit-down = Verplaats commit naar beneden
commands-apply-stash = Stash toepassen
commands-create-branch-from-stash-2 = Branch aanmaken vanuit stash…
commands-edit-stash-message = Bewerk stash bericht
commands-stash-message = Stash bericht
commands-delete-stash = Stash verwijderen
commands-delete-this-stash = Deze stash verwijderen?
commands-copy-stash-sha = Kopieer stash sha
commands-apply-stashed-file = Stashed bestand toepassen
commands-restore-file-from-this-commit = Bestand herstellen van deze commit
commands-replace-in-the-working-folder-with = Als u { $file } in de werkmap wilt vervangen door de versie van { $sha }, worden de huidige wijzigingen bewaard als een back-up die u kunt herstellen vanuit Acties.
commands-restore-this-file = Herstel dit bestand?
commands-unstage = Uit de index halen
commands-stage = Klaarzetten
commands-stash-file = Stash-bestand
commands-discard-changes = Wijzigingen verwerpen
commands-discard-unstaged-changes-to-the-rename = Verwijder niet-klaargezette wijzigingen in { $file }? De hernoeming blijft klaargezet. U kunt dit ongedaan maken.
commands-discard-all-changes-to-you-can = Alle wijzigingen in { $file } verwijderen? U kunt dit ongedaan maken.
commands-discard = Verwerpen
commands-discard-changes-2 = Wijzigingen verwijderen?
commands-ignore-this-file = Negeer dit bestand
commands-ignore-all-files-in = Negeer alle bestanden in "{ $folder }"
commands-ignore-all-files-with-extension = Negeer alle bestanden met extensie { $extension }
commands-ignore = Negeren
commands-ignore-and-stop-tracking = Negeer en stop volgen
commands-track-files-with-git-lfs = { $extension } bestanden volgen met Git LFS
commands-create-patch-from-file-changes = Patch maken van bestandswijzigingen
commands-delete-file = Bestand verwijderen
commands-delete-file-2 = Bestand verwijderen
commands-delete-this-file = Dit bestand verwijderen?
commands-permanently-delete-from-the-working-directory = { $file } definitief uit de werkmap verwijderen? Niet-klaargezette of niet-gevolgde inhoud gaat verloren. Klaargezette wijzigingen blijven behouden.
commands-lock-file = Vergrendel bestand
commands-unlock-file = Ontgrendel het bestand
commands-track-this-extension-and-require-a = Volg deze extensie en vereis een lock
commands-git-lfs = Git LFS
commands-open-in-external-diff-tool = Openen in externe Diff-tool
commands-open-in-external-merge-tool = Openen in extern samenvoegprogramma
commands-copy-file-path = Bestandspad kopiëren

commands-stage-files =
    { $count ->
        [one] Stage { $count } bestand
       *[other] Stage { $count } bestanden
    }

commands-unstage-files =
    { $count ->
        [one] Niet-klaargezet { $count } bestand
       *[other] Niet-klaargezet { $count } bestanden
    }

commands-stash-files =
    { $count ->
        [one] Stash { $count } bestand
       *[other] Stash { $count } bestanden
    }

commands-discard-changes-to-files =
    { $count ->
        [one] Wijzigingen in { $count } bestand verwijderen
       *[other] Wijzigingen in { $count } bestanden verwijderen
    }

commands-discard-all-changes-to-files =
    { $count ->
        [one] Alle wijzigingen in { $count } bestand verwijderen? U kunt dit ongedaan maken.
       *[other] Alle wijzigingen in { $count } bestanden verwijderen? U kunt dit ongedaan maken.
    }

commands-delete-files =
    { $count ->
        [one] Verwijder { $count } bestand
       *[other] Verwijder { $count } bestanden
    }

commands-delete-these-files = Deze bestanden verwijderen?

commands-permanently-delete-files =
    { $count ->
        [one] Permanent { $count } bestand verwijderen uit de werkmap?
       *[other] Permanent { $count } bestanden verwijderen uit de werkmap?
    }

commands-delete-files-2 = Bestanden verwijderen
commands-copy-file-paths = Bestandspaden kopiëren
commands-copy-file-contents-to-clipboard = Kopieer de inhoud van het bestand naar het klembord
commands-open-in = Openen in { $editor }
commands-open-file-in-default-program = Bestand openen in standaardprogramma
commands-file-history-2 = Geschiedenis van bestanden
commands-containing-folder-history = Bevat mapgeschiedenis
commands-repo-actions = Acties voor opslagplaats
commands-navigation = Navigatie
commands-command-palette = Opdrachtpalet
commands-ui = UI
commands-fetch-all = Alles ophalen
commands-pull = Pull
commands-push = Push
commands-create-branch = Branch aanmaken
commands-checkout = Uitchecken
commands-switch-branch = Schakel de tak
commands-branch-actions = Branch Acties
commands-merge-rebase-fast-forward-compare-branches = merge rebase fast forward vergelijk branches slepen neerzetten
commands-create-tag = Tag aanmaken
commands-stash = Stash
commands-stash-and-keep-staged-changes = Stash maken en klaargezette wijzigingen behouden
commands-stash-untracked-files-only = Alleen niet-gevolgde bestanden in de stash zetten
commands-pop-stash = Stash pop
commands-stage-all-changes = Alles klaarzetten
commands-unstage-all-changes = Alles uit de index halen
commands-discard-all-changes = Alle wijzigingen verwerpen
commands-reset-hard-all = Alles hard resetten
commands-undo = Ongedaan maken
commands-redo = Opnieuw
commands-focus-commit-message = Focus commit bericht
commands-view-working-directory-changes-wip = Bekijk werkmapwijzigingen wip
commands-search-commits = Commits zoeken
commands-review-commit-ai-context = Beoordeling Commit AI Context
commands-file-history = Geschiedenis van bestanden
commands-history = Geschiedenis
commands-blame = Blame
commands-open-repo-in-vs-code = Open opslagplaats in VS Code
commands-command-line-console = Opdrachtregelconsole
commands-open-external-terminal = Externe terminal openen
commands-folder-explorer-finder = Map explorer zoeker
commands-open-in-file-manager = Openen in Bestandsbeheer
commands-open-in-external-diff-merge-tool = Openen in externe Diff/Merge tool
commands-configure-gitflow = Configureer Gitflow
commands-configure-lfs = lfs configureren
commands-initialize-lfs-on-this-repo = LFS initialiseren op deze repository
commands-prune-lfs-storage = Prune lfs opslag
commands-review-git-lfs-cache-cleanup = Beoordeel Git LFS Cache Cleanup
commands-configure-commit-signing = Commit Signing configureren
commands-gpg-ssh-accounts-identity = Identiteit van gpg ssh-accounts
commands-add-remote = Remote toevoegen
commands-set-upstream = Upstream instellen
commands-add-a-new-worktree = Nieuwe werkboom toevoegen
commands-add-submodule = Submodule toevoegen
commands-compare-commit-ranges = Vergelijk commit ranges
commands-repository-maintenance = Onderhoud van repository
commands-go-to-head = Ga naar HEAD
commands-go-to-line = Ga naar Line
commands-next-change = Volgende wijziging
commands-previous-change = Vorige wijziging
commands-fetch-more-repository-history = Fetch meer repositorygeschiedenis
commands-recover-commits-from-reflog = Herstel commits van reflog
commands-clean-up-local-branches = Lokale branches opruimen
commands-github-gitlab-bitbucket-azure-jira-trello = github gitlab bitbucket azure jira trello verbinden
commands-integrations = Integraties
commands-sparse-checkout = Sparse Checkout
commands-new-tab = Nieuw tabblad
commands-close-tab = Tabblad sluiten
commands-reopen-closed-tab = Gesloten tabblad opnieuw openen
commands-open-tabs-list = Lijst met tabbladen openen
commands-jump-to-the-next-open-tab = Naar het volgende geopende tabblad gaan
commands-jump-to-the-previous-open-tab = Ga naar het vorige geopende tabblad
commands-move-tab-left = Tabblad naar links verplaatsen
commands-reorder-rearrange = herschik
commands-move-tab-right = Tabblad naar rechts verplaatsen
commands-select-tab-1 = Selecteer tabblad 1
commands-select-tab-2 = Selecteer tabblad 2
commands-select-tab-3 = Selecteer tabblad 3
commands-select-tab-4 = Selecteer tabblad 4
commands-select-tab-5 = Selecteer tabblad 5
commands-select-tab-6 = Selecteer tabblad 6
commands-select-tab-7 = Selecteer tabblad 7
commands-select-tab-8 = Selecteer tabblad 8
commands-select-tab-9 = Selecteer tabblad 9
commands-open-repo = Repository openen
commands-search-for-a-repository-to-open = Zoek naar een opslagplaats om te openen
commands-clone-repo = Repository klonen
commands-init-repo = Repository aanmaken
commands-initialize-create = initialiseer maak
commands-open-workspaces = Open werkruimten
commands-manage-workspaces = Werkruimten beheren
commands-workspace-group-repositories-create-delete-expor = Werkruimtegroepopslagplaatsen aanmaken verwijderen exporteren
commands-open-repo-management = Repositorybeheer openen
commands-repositories-favorites-recent-fetch-all-pull = Repositories favorieten recent fetch all pull all
commands-open-favorite-repo-1 = Open Favoriet Repository 1
commands-open-favorite-repo-2 = Open Favoriet Repository 2
commands-open-favorite-repo-3 = Open Favoriet Repository 3
commands-open-favorite-repo-4 = Open Favoriet Repository 4
commands-open-favorite-repo-5 = Open Favoriet Repository 5
commands-open-favorite-repo-6 = Open Favoriet Repository 6
commands-open-favorite-repo-7 = Open Favoriet Repository 7
commands-open-favorite-repo-8 = Open Favoriet Repository 8
commands-open-favorite-repo-9 = Favoriete opslagplaats openen 9
commands-toggle-command-palette = Opdrachtpalet in- of uitschakelen
commands-toggle-left-panel = Linkerpaneel in- of uitschakelen
commands-toggle-commit-details-panel = Schakel Commit Details Paneel in
commands-in-app-terminal-command-line-console = Commandoregelconsole in-app
commands-toggle-terminal-panel = Terminalpaneel in- of uitschakelen
commands-new-terminal-tab = Nieuw Terminal-tabblad
commands-close-terminal-tab = Tabblad Terminal sluiten
commands-next-terminal-tab = Volgende terminaltabblad
commands-previous-terminal-tab = Vorige Terminal-tabblad
commands-select-terminal-tab-1 = Selecteer Terminal tabblad 1
commands-select-terminal-tab-2 = Selecteer Terminal tabblad 2
commands-select-terminal-tab-3 = Selecteer Terminal tabblad 3
commands-select-terminal-tab-4 = Selecteer Terminal tabblad 4
commands-select-terminal-tab-5 = Selecteer Terminal tabblad 5
commands-select-terminal-tab-6 = Selecteer Terminal tabblad 6
commands-select-terminal-tab-7 = Selecteer het tabblad Terminal 7
commands-select-terminal-tab-8 = Selecteer het tabblad Terminal 8
commands-select-terminal-tab-9 = Selecteer het tabblad Terminal 9
commands-increase-zoom = Zoom verhogen
commands-decrease-zoom = Zoom verlagen
commands-reset-zoom = Zoom opnieuw instellen
commands-toggle-toolbar-labels = Werkbalklabels in- of uitschakelen
commands-toggle-menus-in-title-bar = Menu's in titelbalk schakelen
commands-switch-theme = Thema wisselen
commands-switch-to-profile = Overschakelen naar profiel
commands-keyboard-shortcuts = Sneltoetsen
commands-preferences-options = Opties voor voorkeuren
commands-settings = Instellingen
commands-activity-log = Activiteitenlogboek
commands-logs = loggen
commands-filter-the-left-panel = Filter het linkerpaneel
commands-toggle-full-screen = Volledig scherm inschakelen
commands-global = Globaal
commands-repository = Repository
commands-terminal = Terminal
commands-open-a-repository-first = Open eerst een repository
commands-open-a-files-changes-first = Open eerst de wijzigingen van een bestand
commands-external-comparison-of-saved-commits-ranges = Externe vergelijking van opgeslagen commits, ranges en stashes is niet beschikbaar, gebruik de in-app diff voor deze selectie.
commands-there-is-no-favorite-repository = Er is geen favoriete repository { $number }.
commands-editor-ide = { $group } editor ideeën
commands-open-repo-in = Repository in { $name } openen
commands-local-branch = De lokale vestiging
commands-remote-branch = Afgelegen vestiging
commands-tag = Tag
commands-current-choice = huidige
commands-workspace = Werkruimte

commands-workspace-repositories =
    { $count ->
        [one] { $count } repository
       *[other] { $count } repositories
    }

commands-local = Lokaal
commands-remote = Remote
commands-branches = Branches
commands-tags = Tags
commands-files = Bestanden
commands-search-for-commands-and-actions-e = Zoek opdrachten en acties (bijv. Repository openen)
commands-search-for-a-branch-to-checkout = Zoek naar een branch om naar te schakelen
commands-choose-the-source-branch = Kies de brontak
commands-choose-the-target-branch-or-tag = Kies de doeltak of tag
commands-search-for-a-file-to-view = Zoek naar een bestand om de geschiedenis / blame te bekijken
commands-search-for-a-file-to-view-2 = Zoek naar een bestand om te zien wie wat heeft gedaan (d.w.z. zijn blame)
commands-search-for-a-theme-to-switch = Zoek een thema om naar over te schakelen
commands-search-for-a-profile-to-switch = Zoek een profiel om naar over te schakelen
commands-search-for-a-workspace-to-open = Zoek een werkruimte om te openen
commands-loading-files = Bestanden worden geladen…
commands-no-matches = Geen wedstrijden gevonden
commands-filter-shortcuts-f = Snelkoppelingen filteren ({ $menu } + F)
commands-preview-default-for = Voorbeeld van { $command } bekijken
commands-reset = Opnieuw instellen
commands-press-keys = Druk op toetsen…
commands-click-then-press-the-new-keys = Klik en druk op de nieuwe toetsen (Esc annuleert, Backspace verwijdert)
commands-same-scope-conflict = Conflict van dezelfde scope
commands-context-overlap = Contextoverlapping
commands-available-throughout-gitcraft-including-its-text = Beschikbaar in GitCraft, inclusief de tekstvelden.
commands-available-throughout-gitcraft-when-a-text = Beschikbaar in GitCraft wanneer een tekstveld geen focus heeft.
commands-requires-an-open-repository-editor-shortcuts = Vereist een open opslagplaats. Editorsnelkoppelingen hebben voorrang wanneer hun paneel de toets afhandelt.
commands-controls-the-built-in-terminal-for = Bedient de ingebouwde terminal voor de actieve opslagplaats.

commands-also-assigned-to =
    { $scope }
    { $hint }

    Ook toegewezen aan
    { $others }

commands-no-shortcut = Geen snelkoppeling
commands-default = Standaard · { $shortcut }
commands-restore-default = Standaard herstellen
commands-cancel = Annuleren
commands-default-also-assigned-to = Standaard ook toegewezen aan { $overlaps }
commands-built-in = Ingebouwd
commands-select-a-graph-row = Een grafiekrij selecteren
commands-stage-or-unstage-the-file-in = Stageer of onstageer het bestand in de diff
commands-save-file-edits = Bestandswijzigingen opslaan
commands-custom-shortcuts-need-ctrl-alt-or = Voor aangepaste sneltoetsen moet u Ctrl, Alt of de platformmodificator (of een F-toets) gebruiken.
commands-arrow-keys-or-j-k = ↑ / ↓ of J / K
commands-home-end-keys = Home / End
commands-select-the-first-or-last-graph-row = De eerste of laatste geladen grafiekrij selecteren
commands-clear-the-graph-selection-or-close = De grafiekselectie wissen of de actieve weergave sluiten
commands-commit-from-the-summary-or-description = Commit vanuit de samenvatting of beschrijving

commands-discard-review-details =
    { $prompt }

    { $items }

commands-discard-inverse-preview =
    Wijzigingen die worden toegepast op { $file } (+ herstelt een regel, - verwijdert een regel)

    { $changes }

commands-discard-preview-limited = Voorvertoning ingekort. De actie omvat de volledige selectie.
commands-select-the-line-in-the-file-editor = Selecteer de regel in de bestandseditor, dan de volgende
commands-insert-a-line-below-or-above-in-the = Een regel eronder of erboven invoegen in de bestandseditor
commands-indent-or-outdent-lines-in-the-file = Lijnen inspringen of uitspringen in de bestandseditor
commands-expand-or-shrink-the-selection-in-the = De selectie in de bestandseditor uitbreiden of verkleinen

commands-discard-inverse-with-mode =
    Het negeren van deze regels in { $file } maakt ook de volgende wijziging van de bestandsmodus ongedaan.
    { $mode }

    Te herstellen regels (+) of te verwijderen regels (-)
    { $changes }
