commands-select-a-commit-before-creating-a = Επιλέξτε ένα commit πριν δημιουργήσετε ένα tag.
commands-git-signs-all-tags = Git υπογράφει όλα τα tags
commands-git-signs-annotated-tags = Το Git υπογράφει τις ετικέτες με σχολιασμό
commands-git-tag-signing-is-off = Η υπογραφή Git tag είναι απενεργοποιημένη
commands-gits-default-key = Το προεπιλεγμένο κλειδί του Git

commands-commit-signing-on-open =
    Commit { $sha }
    { $summary }

    Υπογραφή στο ανοιχτό · { $signing }

commands-the-local-branch-is-no-longer = Το τοπικό υποκατάστημα { $name } δεν είναι πλέον διαθέσιμο.
commands-has-no-upstream-branch-configured = Το { $name } δεν έχει ρυθμισμένο upstream branch.
commands-the-upstream-is-missing-locally-fetch = Το upstream { $upstream } δεν υπάρχει τοπικά. Fetch το remote του ή ενημερώστε το upstream του branch.
commands-unresolved-gitlink-conflict = Μη επιλυμένη σύγκρουση
commands-no-checkout = Δεν υπάρχει checkout
commands-checkout-has-local-changes = Ο checkout έχει τοπικές αλλαγές
commands-checkout-is-clean = Ο checkout είναι καθαρός
commands-checkout-status-unavailable = Κατάσταση checkout μη διαθέσιμη

commands-path-configured-url-recorded-in-parent =
    Δομή { $file }
    Διαμορφωμένο URL { $url }

    Καταγεγραμμένο στο HEAD του γονικού αποθετηρίου: { $recorded }
    Στοχάριστο στο προηγούμενο index { $staged }
    Έλεγχο { $checked_out }
    { $status }

commands-submodule-details = Λεπτομέρειες υπομονάδας
commands-leave-empty-to-inspect-only = Αφήστε κενό για να επιθεωρήσετε μόνο
commands-new-remote-url = Νέα απομακρυσμένη διεύθυνση URL
commands-close = Κλείσιμο
commands-review-url-change = Αλλαγή URL Review
commands-git-will-also-synchronize-the-remote = Το Git θα συγχρονίσει επίσης την απομακρυσμένη URL για αυτό το καταχωρημένο υπο-αποθετήριο.
commands-git-will-use-the-new-url = Το Git θα χρησιμοποιήσει την νέα URL την επόμενη φορά που θα inizialιστεί αυτό το υπο-αποθετήριο.

commands-gitmodules-submodule-url-current-new-the =
    { "." }gitmodules · submodule.{ $name }.url

    Τρέχον
    { $url }

    Νέο
    { $new_url }

    { $sync }
    Η καταγεγραμμένη αναθεώρηση και τα αρχεία εργασίας παραμένουν ως έχουν.

commands-review-submodule-url-change = Αλλαγή URL review υπο-μοδύλου
commands-update-url = Ενημέρωση διεύθυνσης URL
commands-copied-to-clipboard = Απεστατεμένο στο clipboard

commands-name-already-exists =
    { $kind ->
        [branch] Το υποκατάστημα { $name } υπάρχει ήδη.
       *[tag] Η ετικέτα { $name } υπάρχει ήδη.
    }

commands-create-branch-2 = Δημιουργία κλάδου
commands-create-branch-here = Δημιουργήστε υποκατάστημα εδώ
commands-branch-name = Όνομα κλάδου
commands-create-annotated-tag = Δημιουργία σχολιασμένης ετικέτας
commands-create-tag-2 = Δημιουργία tag
commands-reading-the-target-commit-and-tag = Διάβασμα των ρυθμίσεων υπογραφής του στόχου commit και tag.…
commands-annotation-message = Μήνυμα σχολιασμού
commands-annotation-message-optional = Μήνυμα σχολιασμού (προαιρετικό)
commands-tag-name = Όνομα tag
commands-enter-an-annotation-message = Εισαγάγετε ένα μήνυμα σχολιασμού.
commands-new-branch-name = Νέο όνομα κλάδου
commands-rename = Μετονομασία { $name }
commands-rename-2 = Μετονομασία
commands-create-branch-from-stash = Δημιουργία branch από stash
commands-stash-changes-and-keep-staged = Προσωρινή αποθήκευση και διατήρηση προετοιμασμένων αλλαγών
commands-stash-untracked-files-only-2 = Προσωρινή αποθήκευση μόνο των μη παρακολουθούμενων αρχείων
commands-stash-changes = Stash αλλαγών
commands-stash-title-optional = Τίτλος stash (προαιρετικό)
commands-set-an-upstream-branch-before-pulling = Ορίστε ένα κλάδο κατάντη πριν τραβήξετε.
commands-choose-the-remote-branch-this-local = Επιλέξτε τον απομακρυσμένο κλάδο από τον οποίο θα πρέπει να έλξει αυτός ο τοπικός κλάδος.
commands-choose-upstream = Επιλογή upstream
commands-set-an-upstream-branch = Ρυθμίστε upstream branch;
commands-compare-with-upstream = Σύγκριση με upstream
commands-reading-the-local-and-upstream-branch = Ανάγνωση των τοπικών και ανώτερων συμβουλών κλάδων…
commands-fetch-a-remote-to-list-its = Fetch από απομακρυσμένο για να δούμε τα branches του.
commands-stop-tracking = Διακοπή παρακολούθησης
commands-remote-branch-2 = Απομακρυσμένο υποκατάστημα
commands-choose-an-upstream-for = Επιλέξτε ένα ρεύμα για { $branch }.
commands-authors = Συγγραφείς
commands-name-or-email-one-per-line = Όνομα ή ηλεκτρονικό ταχυδρομείο, ένα ανά γραμμή
commands-committer-date-from-utc = Ημερομηνία commit του (UTC)
commands-committer-date-through-utc = Ημερομηνία commit (UTC)
commands-file-or-folder-path = Διαδρομή αρχείου ή φακέλου
commands-changes-containing = Αλλαγές που περιέχουν
commands-added-or-removed-lines-matching-a = Προστέθηκαν ή αφαιρέθηκαν γραμμές που ταιριάζουν με μια κανονική έκφραση
commands-added-or-removed-text = Προστέθηκε ή αφαιρέθηκε κείμενο
commands-content-search = Αναζήτηση περιεχομένου
commands-filter-commit-history = Φιλτράρισμα ιστορικού Commit
commands-search-the-selected-branches-across-their = Αναζήτηση στα επιλεγμένα κλαδιά σε όλο το ιστορικό τους. Εισάγετε έναν συντάκτη ανά γραμμή για να ταιριάξετε με οποιονδήποτε από αυτούς.
commands-save-filter = Αποθήκευση φίλτρου…
commands-enter-at-least-one-history-filter = Εισαγάγετε τουλάχιστον ένα φίλτρο ιστορικού πριν από την αποθήκευση.
commands-saved-filters = Αποθηκευμένα φίλτρα…
commands-apply-filters = Εφαρμογή φίλτρων
commands-filter-name = Όνομα φίλτρου
commands-save-and-apply = Αποθήκευση και εφαρμογή
commands-save-history-filter = Αποθήκευση φίλτρου ιστορικού
commands-enter-a-filter-name-of-1 = Εισαγάγετε ένα όνομα φίλτρου από 1 έως 80 χαρακτήρες.
commands-that-name-already-exists-choose-another = Αυτό το όνομα υπάρχει ήδη. Επιλέξτε άλλο όνομα ή καταργήστε το αποθηκευμένο φίλτρο.
commands-saved-filter = Αποθηκευμένο φίλτρο
commands-filters-are-saved-for-this-repository = Τα φίλτρα αποθηκεύονται για αυτό το αποθετήριο.
commands-saved-history-filters = Αποθηκευμένα φίλτρα ιστορικού
commands-delete-saved-filter = Διαγραφή αποθηκευμένου φίλτρου
commands-apply-filter = Εφαρμογή φίλτρου
commands-remote-details = Απομακρυσμένες λεπτομέρειες · { $name }
commands-reading-remote-destinations = Διαβάζοντας απομακρυσμένους προορισμούς…
commands-fetch = Fetch
commands-tracking-branches = Ακολουθούμενοι κλάδοι
commands-no-local-branches-track-this-remote = Δεν υπάρχουν τοπικά υποκαταστήματα που να παρακολουθούν αυτό το απομακρυσμένο.
commands-current = Τρέχουσα
commands-tracks = παρακολουθεί
commands-missing-locally = Λείπει τοπικά
commands-edit-remote = Επεξεργασία απομακρυσμένου
commands-fetch-url = URL ανάκτησης
commands-name = Όνομα
commands-push-url = URL αποστολής
commands-use-gits-configured-default = Χρησιμοποιήστε τις προεπιλεγμένες ρυθμίσεις του Git.
commands-save = Αποθήκευση
commands-enter-a-fetch-url = Εισάγετε URL fetch.
commands-remove = Αφαίρεση { $name }?
commands-remove-2 = Αφαίρεση
commands-the-remote-and-its-remote-tracking = Ο απομακρυσμένος και οι απομακρυσμένοι κλάδοι του απομακρυσμένου έχουν αφαιρεθεί από αυτό το αποθετήριο. Δεν αλλάζει τίποτα στον διακομιστή.
commands-create-a-new-branch-from = Δημιουργία νέου κλάδου από το { $start }
commands-create-this-as-a-new-branch = Δημιουργία αυτού ως νέου κλάδου από την υποβολή που έχει αναληφθεί
commands-folder-for-the-worktree = Φάκελος για worktree
commands-branch = Κλάδος
commands-existing-branch-or-a-new-branch = υπάρχον κλάδο, ή ένα νέο όνομα κλάδου
commands-a-worktree-is-a-second-working = Το worktree είναι ένα δεύτερο φάκελο εργασίας για το ίδιο αποθετήριο, με δικό του branch που έχει επιλεγεί.
commands-create-worktree = Δημιουργία Worktree
commands-checking-the-folder-and-branch = Έλεγχος του φακέλου και του κλάδου…
commands-worktree-already-exists = Υπάρχει ήδη worktree
commands-edit-details = Επεξεργασία λεπτομερειών
commands-open-worktree = Άνοιγμα Worktree
commands-lock = Κλείδωμα
commands-lock-worktree = Ε khóa worktree
commands-message-optional = Το μήνυμά σας (προαιρετικό):
commands-checking-the-folder-and-its-git = Έλεγχος του φακέλου και του Git status του.…
commands-review-worktree-removal = Εξέταση διαγραφής worktree
commands-could-not-check-worktree = Δεν έγινε έλεγχος worktree

commands-this-worktree-is-locked-unlock-it =
    Αυτό το worktree είναι κλειδωμένο. Απελευθερώστε το από το μενού Worktrees πριν το αφαιρέσετε.

    { $path }

commands-worktree-is-locked = Ο worktree είναι κλειδωμένος

commands-the-worktree-folder-is-missing-only =
    Ο φάκελος του worktree είναι χαμένο. Θα αφαιρεθεί μόνο η παλιά καταχώριση του.

    { $path }

commands-the-git-link-is-missing-the =
    Λείπει το σύνδεσμο Git. Ο φάκελος και τα αρχεία του θα διατηρηθούν.

    { $path }

commands-unresolved-conflicts = { " " }· Άλυτες συγκρούσεις

commands-staged-unstaged-untracked-deleting-these-changes =
    Έτοιμα { $staged } · Μη προετοιμασμένα { $unstaged } · Μη παρακολουθούμενα { $untracked }{ $conflicts }

    Η διαγραφή αυτών των αλλαγών απαιτεί ξεχωριστή επιβεβαίωση Force Remove.

commands-no-staged-unstaged-or-untracked-changes = Δεν υπάρχουν έτοιμα, μη προετοιμασμένα ή μη παρακολουχούμενα αλλαγές. Ο φάκελος και τα αρχεία του, συμπεριλαμβανομένων των αγνοημένων αρχείων, θα διαγραφούν.
commands-remove-registration = Αφαίρεση Εγγραφής
commands-remove-worktree = Διαγραφή Worktree
commands-remove-worktree-2 = Διαγραφή worktree;

commands-the-branch-will-be-kept =
    { $intro }

    Ο κλάδος θα διατηρηθεί.

commands-also-delete-the-branch = Διαγράψτε επίσης το υποκατάστημα { $branch }
commands-also-delete-from-the-remote = Επίσης διαγράψτε το { $upstream } από το τηλεχειριστήριο
commands-save-or-discard-open-editor-changes = Αποθηκεύστε ή απορρίψτε τις αλλαγές του ανοιχτού επεξεργαστή στο worktree πριν τον διαγράψετε.

commands-local-branch-will-also-be-deleted =
    { "" }

    Το τοπικό υποκατάστημα { $branch } θα διαγραφεί επίσης.

commands-remote-branch-will-also-be-deleted = { " " }Το απομακρυσμένο υποκατάστημα { $remote_branch } θα διαγραφεί επίσης.

commands-this-worktree-has-local-changes-force =
    Αυτό το worktree έχει τοπικές αλλαγές. Η επιβολή διαγραφής διαγράφει μόνιμα τον φάκελο και όλα τα αρχεία στο:

    { $path }

    Οι έτοιμες αλλαγές, οι μη προετοιμασμένες αλλαγές, τα μη παρακολουχούμενα αρχεία και τα αγνοημένα αρχεία σε αυτόν τον φάκελο θα χαθούν. Δημιουργήστε Commit ή κάντε backup οτιδήποτε θέλετε να διατηρήσετε πριν συνεχίσετε.{ $branches }

commands-force-remove = Δύναμη Αφαίρεσης
commands-force-remove-worktree = Δυνατή διαγραφή worktree;
commands-path = Διαδρομή
commands-remote-url = Απομακρυσμένη διεύθυνση URL
commands-reading-revisions-and-working-tree = Ανάγνωση αναθεωρήσεων και δέντρο εργασίας…
commands-initialize-gitflow = Εφαρμογή Gitflow
commands-update-gitflow-config = Ενημέρωση Ρυθμίσεων Gitflow
commands-main-master = Main/Master
commands-develop = Ανάπτυξη
commands-feature-prefix = Πρόσθετο πρόθεμα λειτουργίας
commands-release-prefix = Πρόσθετο πρόθεμα
commands-hotfix-prefix = Πρόθεμα επείγουσας επιδιόρθωσης
commands-version-tag-prefix = Πρόσθετο προፊקס για Version Tag
commands-changing-these-prefixes-will-cause-any = Η αλλαγή αυτών των προθέσεων θα κάνει οποιοδήποτε υπάρχοντα κλάδια με διαφορετικές προθέσεις να αγνοείται από το Gitflow.

commands-gitflow-name =
    { $kind ->
        [feature] Όνομα χαρακτηριστικού
        [release] Έκδοση Release
       *[hotfix] Έκδοση Hotfix
    }

commands-gitflow-start =
    { $kind ->
        [feature] Ξεκίνησε Feature
        [release] Ξεκίνησε Release
       *[hotfix] Ξεκίνησε Hotfix
    }

commands-gitflow-finish-named =
    { $kind ->
        [feature] Τελείωσε Feature· { $name }
        [release] Τελείωσε Release· { $name }
       *[hotfix] Τελείωσε Hotfix· { $name }
    }

commands-delete-branch = Διαγραφή κλάδου
commands-tag-message = Μήνυμα ετικέτας
commands-tag-message-2 = μήνυμα ετικέτας
commands-review-finish = Τελείωσε Review
commands-gitflow-finish-unavailable = Δεν διαθέσιμο Gitflow finish
commands-review-gitflow-finish = Αναθεώρηση ολοκλήρωσης Gitflow · { $name }

commands-source =
    Πηγή· { $branch }
    { $sha }

commands-previously-merged-into =
    { "" }

    Προηγουμένως συγχωνεύθηκε με το { $branch }

commands-merge-into =
    { "" }

    Συγχώνευση στο { $branch }
    { $sha }

commands-gitflow-finish =
    { $kind ->
        [feature] Τελείωσε Feature
        [release] Τελείωσε Release
       *[hotfix] Τελείωσε Hotfix
    }

commands-reuse-tag-at =
    { "" }
    Επαναχρησιμοποίηση ετικέτας { $tag } στο { $existing }

commands-create-annotated-tag-on-the-merge =
    { "" }
    Δημιουργήστε την σχολιασμένη ετικέτα { $tag } στο αποτέλεσμα της συγχώνευσης.

commands-delete-the-source-branch-after-the =
    { "" }

    Διαγράψτε τον κλάδο πηγή αφού οι συγχωνεύσεις είναι επιτυχείς.

commands-keep-the-source-branch =
    { "" }

    Διατηρήστε τον κλάδο πηγαίου κώδικα.

commands-optimize-local-git-data-rebuild-the = Βελτιστοποίηση των τοπικών δεδομένων Git, αναδόμηση του γράφου commit ή καθαρισμός παλαιών απομακρυσμένων κλάδων παρακολούθησης.
commands-run-garbage-collection = Εκτελέστε τη συλλογή απορριμμάτων
commands-run-git-garbage-collection = Εκτέλεσε Git garbage collection;
commands-git-may-remove-unreachable-objects-according = Το Git ενδέχεται να διαγράψει μη προσβάσιμα αντικείμενα σύμφωνα με τον ρυθμισμένο χρόνο λήξης. Οι ονομασμένοι κλάδοι, οι ετικέτες και οι καταχωρίσεις stash παραμένουν διαθέσιμα.
commands-run-maintenance = Εκτέλεσε συντήρηση
commands-write-commit-graph = Γράψτε γράφημα υποβολής
commands-fetch-and-prune-remotes = Fetch και καθαρισμός απομακρυσμένων
commands-add-a-remote-before-fetching-history = Προσθέστε ένα απομακρυσμένο πριν από την ανάκτηση του ιστορικού.
commands-fetch-500-more-commits = Fetch 500 επιπλέον commits
commands-fetch-all-history = Fetch όλη την ιστορία
commands-download-filtered-objects = Λήψη φιλτραρισμένων αντικειμένων
commands-this-repository-already-has-complete-history = Αυτό το αποθετήριο έχει ήδη πλήρες ιστορικό.
commands-choose-how-much-to-download-full = Επιλέξτε πόσο να κατεβάσετε. Το πλήρες ιστορικό ή τα φιλτραρισμένα αντικείμενα μπορεί να είναι μεγάλα.
commands-no-discarded-changes-to-recover = Δεν υπάρχουν απορριφθείσες αλλαγές για ανάκτηση.
commands-backup = Αντίγραφο ασφαλείας
commands-recover-discarded-changes = Ανάκτηση απορριφθέντων αλλαγών
commands-restores-the-files-and-staging-from = Επαναφέρει τα αρχεία και το staging από αυτό το backup. Εάν οι τρέχουσες αλλαγές σας αλληλοεπικαλύπτονται, το Git μπορεί να αρνηθεί την επαναφορά ή να αναφέρει συγκρούσεις.
commands-restore = Επαναφορά
commands-after = Μετά
commands-before = Πριν
commands-compare = Σύγκριση
commands-compare-two-versions-of-a-series = Σύγκρινε δύο εκδόσεις μιας σειράς commits, όπως πριν και μετά ένα rebase.
commands-no-commits-to-compare = Δεν υπάρχουν commits για σύγκριση.
commands-compare-commit-ranges-2 = Σύγκριση εύρους υποβολών: { $before } → { $after }
commands-search-the-last-200-entries = Αναζήτηση στις τελευταίες 200 καταχωρήσεις
commands-pattern-for-example-psd-or-assets = Μοτίβο (για παράδειγμα *.psd ή assets/**)
commands-track = Παρακολούθηση
commands-track-with-git-lfs = Παρακολούθηση με Git LFS
commands-checking-the-local-cache = Έλεγχος της τοπικής προσωρινής μνήμης…
commands-git-lfs-cache = Προσωρινή μνήμη Git LFS
commands-git-lfs-found-no-cached-objects = Το Git LFS δεν βρήκε κατεχοποιημένα αντικείμενα που πληρούν για καθαρισμό.

commands-git-lfs-found-cached-totaling-older =
    { $path }

    { $count ->
        [one] Το Git LFS βρήκε { $count } αποθηκευμένο αντικείμενο με συνολικό μέγεθος { $size }.
       *[other] Το Git LFS βρήκε { $count } αποθηκευμένα αντικείμενα με συνολικό μέγεθος { $size }.
    }
    Παλαιότερες revisions μπορεί να χρειαστούν να κατεβάσουν ξανά αυτά τα αρχεία.

commands-has-no-git-lfs-batch-endpoint =
    { $estimate }

    Το { $remote } δεν έχει τελήτεια Git LFS batch endpoint για να επαληθευτούν αυτά τα backups. Μπορείτε να ελέγξετε την προσωρινή αποθήκευση εδώ.

commands-before-clearing-the-cache-git-lfs =
    { $estimate }

    Πριν από την εκκαθάριση της προσωρινής μνήμης, το Git LFS επαληθεύει ότι υπάρχει αντίγραφο κάθε υποψήφιου αντικειμένου στο { $remote }. Αν αποτύχει η επαλήθευση, η εκκαθάριση σταματά.

commands-review-git-lfs-cache-cleanup-2 = Εξέταση καθαρισμού προσωρινής αποθήκευσης Git LFS
commands-verify-and-prune = Επαλήθευση και κοπή
commands-more-actions = Περισσότερες ενέργειες
commands-reset-to-this-commit = Επαναφορά του { $branch } σε αυτόν τον commit
commands-soft-keep-all-changes = Soft - διατήρηση όλων των αλλαγών
commands-mixed-keep-working-copy-but-reset = Μικτό - διατήρηση της εργασιακής αντιγραφής αλλά reset του index
commands-hard-discard-all-changes = Σκληρό - απόρριψη όλων των αλλαγών
commands-reset-to-this-commit-2 = Επαναφορά του { $branch } σε αυτόν τον Commit;
commands-hard-reset-throws-away-all-uncommitted = Η επαναφορά με hard απορρίπτει όλες τις αλλαγές που δεν έχουν καταχωριστεί σε commit. Η αναίρεση μπορεί να επαναφέρει τον κλάδο στην προηγούμενη θέση του, αλλά δεν μπορεί να ανακτήσει τις αλλαγές που απορρίφθηκαν.
commands-reset-hard = Επαναφορά Hard
commands-fast-forward-to = Γρήγορη προώθηση { $branch } έως { $to }
commands-merge-into-2 = Συγχώνευση { $branch } σε { $into }
commands-rebase-onto = Rebase { $branch } σε { $onto }
commands-push-2 = Σπρώξτε { $branch }
commands-move-to-without-a-merge-commit = Μετακίνηση του { $branch } στο { $to } χωρίς commit συγχώνευσης.
commands-merge-into-git-fast-forwards-when = Συγχώνευση του { $branch } στο { $into }. Το Git κάνει fast-forward όταν είναι δυνατόν.
commands-replay-s-commits-on-top-of = Επαναπαραγωγή των commits του { $branch } πάνω από το { $onto }.
commands-send-to-its-configured-push-destination = Στείλτε το { $branch } στον διαμορφωμένο προορισμό ώθησης.
commands-runs-in = { " " }Εκτελείται στο { $worktree }.
commands-checks-out-in-this-worktree = { " " }Εντοπίζει το { $branch } σε αυτό το worktree.
commands-updates-the-current-worktree = { " " }Ενημερώνει το τρέχον worktree.
commands-one-of-the-selected-refs-is = Ένα από τα επιλεγμένα κείμενα δεν είναι πλέον διαθέσιμο.
commands-one-of-the-selected-branches-changed = Ένας από τους επιλεγμένους κλάδους άλλαξε. Ελέγξτε τους τρέχοντες κλάδους και προσπαθήστε ξανά.
commands-check-out-or-first-to-merge = Πρώτα κάντε checkout του { $target } ή του { $source } για να συγχωνεύσετε ή να κάνετε rebase.
commands-start-a-pull-request-from-into = Ξεκινήστε ένα αίτημα έλξης από το { $source } στο { $into }
commands-open-the-pull-request-form-with = Ανοίξτε τη φόρμα αιτήματος έλξης με επιλεγμένους αυτούς τους κλάδους.
commands-branch-actions-2 = Ενέργειες υποκαταστήματος…
commands-checkout-2 = Μετάβαση στο { $name }
commands-open-worktree-for = Άνοιγμα worktree για { $name }
commands-squash-merge-into = Σκουός συγχώνευση { $branch } σε { $into }
commands-interactive-rebase-onto = Διαδραστικός Rebase του { $branch } πάνω στο { $onto }
commands-push-3 = Σπρώξτε { $name }
commands-compare-with-upstream-2 = Σύγκριση με το προηγούμενο · { $upstream }
commands-pull-fast-forward-only = Τραβήξτε { $name } (μόνο γρήγορη προώθηση)
commands-start-a-pull-request-from = Ξεκινήστε ένα αίτημα έλξης από { $name }
commands-the-hosting-service = Η υπηρεσία φιλοξενίας
commands-view-pull-request-on = Προβολή αιτήματος έλξης #{ $number } στο { $host }
commands-copy-link-for-pull-request = Αντιγραφή συνδέσμου για αίτημα έλξης #{ $number }
commands-explain-branch-changes-preview = Εξήγηση αλλαγών κλάδου με AI (προεπισκόπηση)
commands-set-upstream-now-deleted = Ορισμός Αντίθετου ρεύματος (τώρα { $upstream }, διαγράφηκε)
commands-set-upstream-now = Ορισμός Αντίθετου ρεύματος (τώρα { $upstream })
commands-create-worktree-from = Δημιουργία worktree από { $name }
commands-rename-commit = Αλλαγή ονόματος commit
commands-create-tag-here = Δημιουργήστε ετικέτα εδώ
commands-remove-worktree-and-delete = Διαγραφή worktree και διαγραφή { $name }…
commands-delete = Διαγράφεται το { $name }
commands-delete-2 = Διαγραφή { $n };
commands-delete-3 = Διαγραφή
commands-the-branch-label-is-removed-you = Η ετικέτα του κλάδου αφαιρείται. Μπορείτε να το αναιρέσετε με το Αναίρεση.
commands-delete-and = Διαγράφονται οι { $branch } και { $upstream }…
commands-delete-and-2 = Διαγραφή { $branch } και { $upstream };
commands-the-local-branch-is-removed-undo = Ο τοπικός κλάδος καταργείται (η Αναίρεση τον επαναφέρει) και το { $upstream } διαγράφεται στον απομακρυσμένο διακομιστή για όλους.
commands-delete-both = Διαγραφή και των δύο
commands-delete-from-the-remote = Διαγραφή του { $branch } από το remote;
commands-this-removes-the-branch-on-the = Αυτό καταργεί το κλάδο στον απομακρυσμένο διακομιστή για όλους.
commands-hide-in-the-graph = Κρύψτε στο γράφημα
commands-show-in-the-graph = Εμφάνιση στο γράφημα
commands-solo = Σόλο
commands-stop-soloing-this-branch = Σταματήστε να κάνετε σόλο αυτόν τον κλάδο
commands-pin-to-left = Καρφίτσωμα προς τα αριστερά
commands-unpin-from-left = Αποσύνδεση από Αριστερά
commands-stop-soloing-all-branches = Σταματήστε να κάνετε σόλο όλους τους κλάδους
commands-copy-branch-name = Αντιγραφή ονόματος κλάδου
commands-copy-commit-sha = Αντιγραφή sha commit
commands-copy-link-to-branch = Αντιγραφή συνδέσμου στο υποκατάστημα
commands-checkout-the-commit-at = Checkout του commit στο { $name }
commands-stop-solo = Σταματήστε το Σόλο
commands-show-annotation = Εμφάνιση annotation
commands-this-tag-has-no-annotation = Αυτή η ετικέτα δεν έχει σχολιασμό.
commands-push-to-remote = Σπρώξτε το { $name } στο τηλεχειριστήριο
commands-delete-from-remote = Διαγραφή { $name } από το απομακρυσμένο
commands-delete-from = Διαγραφή { $tag } από { $remote };
commands-delete-remote-tag = Διαγραφή απομακρυσμένης ετικέτας
commands-this-deletes-the-tag-on-the = Αυτό διαγράφει το tag στο remote για όλους. Το τοπικό σας tag διατηρείται.
commands-delete-locally = Διαγραφή { $name } τοπικά
commands-copy-tag-name = Αντιγραφή ονόματος tag
commands-copy-link-to-this-tag = Αντιγράψτε το σύνδεσμο σε αυτή την ετικέτα
commands-cherry-pick-commit = Εφαρμογή επιλεγμένου commit
commands-revert-commit = Αναίρεση commit
commands-relative-to-parent = Σχετικά με τον γονέα { $number }: { $sha }{ $summary }
commands-relative-to-parent-2 = { $action } σε σχέση με το γονέα { $number };
commands-cherry-pick-merge-against-parent = Εφαρμόστε τις αλλαγές της συγχώνευσης σε σύγκριση με το γονικό { $number } ({ $parent }).
commands-revert-merge-against-parent = Αναίρεση των αλλαγών της συγχώνευσης σε σύγκριση με το γονικό { $number } ({ $parent }).
commands-cherry-pick = Cherry Pick
commands-revert = Revert
commands-bisect = Bisect
commands-mark-this-commit-good = Σήμανση αυτού του commit ως καλού
commands-mark-this-commit-bad = Σήμανση αυτού του commit ως ελαττωματικού
commands-skip-this-commit = Παράλειψη αυτού του commit
commands-start-bisect-here-bad = Ξεκινήστε διχοτόμηση εδώ (κακό)
commands-known-good-commit-branch-or-tag = Commit, branch ή tag που είναι γνωστό ότι είναι σωστός
commands-start-bisect = Ξεκίνησε bisect

commands-squash-commits =
    { $count ->
        [one] Συνδυασμός { $count } commit
       *[other] Συνδυασμός { $count } commits
    }

commands-cherry-pick-commits =
    { $count ->
        [one] Εφαρμογή { $count } Commit
       *[other] Εφαρμογή { $count } Commits
    }

commands-checkout-branch = Μετακίνηση σε Κλάδο
commands-checkout-this-commit-detached-head = Μετακίνηση σε αυτόν τον Commit (detached HEAD)
commands-this-commit = αυτός ο Commit
commands-create-worktree-from-2 = Δημιουργία worktree από
commands-create-annotated-tag-here = Δημιουργήστε σχολιασμένη ετικέτα εδώ
commands-copy-commit-message = Αντιγραφή μηνύματος υποβολής
commands-copy-link-to-this-commit = Αντιγραφή σύνδεσμος σε αυτόν τον Commit
commands-create-fixup-commit-for-this-commit = Δημιουργία fixup Commit για αυτόν τον Commit
commands-commit-the-currently-staged-changes-as = Commit των τρεχουσών ετοιμασμένων αλλαγών ως fixup για «{ $summary }»?
commands-create-fixup = Δημιουργία Fixup
commands-create-fixup-commit = Δημιουργία fixup Commit
commands-rebase-onto-this-commit = Rebase { $branch } πάνω σε αυτόν τον Commit
commands-edit-commit-history = Επεξεργασία ιστορικού Commit
commands-create-patch-from-commit = Δημιουργία patch από Commit
commands-share-a-private-patch = Κοινή χρήση ιδιωτικής σύνδεσης
commands-push-and-start-a-pull-request = Push το { $branch } και ξεκινήστε ένα αίτημα συγχώνευσης
commands-compare-commit-against-working-directory = Σύγκριση υποβολής με τον κατάλογο εργασίας
commands-copy-branch-name-2 = Αντιγραφή ονόματος κλάδου: { $name }
commands-pin-to-left-2 = Καρφίτσωμα προς τα αριστερά: { $name }
commands-unpin-from-left-2 = Ξεκαρφίτσωμα { $name } από τα Αριστερά
commands-solo-2 = Σόλο: { $name }
commands-select-a-commit-on-the-checked = Επιλέξτε ένα Commit στον ελεγχόμενο κλάδο

commands-interactive-rebase-children-of =
    { $count ->
        [one] Interactive Rebase { $count } παιδί από { $sha }
       *[other] Διαδραστικός Rebase { $count } παιδιών του { $sha }
    }

commands-interactive-rebase-from-here = Interactive Rebase { $branch } από εδώ

commands-recompose-commits-with-ai =
    { $count ->
        [one] Ανασυναρμολόγηση { $count } Commit από εδώ με AI
       *[other] Ανασυνθέστε { $count } commits από εδώ με AI
    }

commands-squash-into-the-commit-below = Συγχώνευση με το παρακάτω commit (squash)
commands-drop-commit = Αφαίρεση Commit
commands-move-commit-up = Μετακίνηση υποβολής επάνω
commands-move-commit-down = Μετακίνηση υποβολής κάτω
commands-apply-stash = Εφαρμογή Stash
commands-create-branch-from-stash-2 = Δημιουργία branch από stash…
commands-edit-stash-message = Επεξεργασία μηνύματος Stash
commands-stash-message = Μήνυμα Stash
commands-delete-stash = Διαγραφή Stash
commands-delete-this-stash = Διαγραφή αυτού του Stash;
commands-copy-stash-sha = Αντιγραφή sha Stash
commands-apply-stashed-file = Εφαρμογή αρχείου Stash
commands-restore-file-from-this-commit = Επαναφορά αρχείου από αυτή την υποβολή
commands-replace-in-the-working-folder-with = Αντικατάσταση του { $file } στο φάκελο εργασίας με την έκδοσή του από το { $sha }; Οι τρέχουσες αλλαγές του διατηρούνται ως αντίγραφο ασφαλείας που μπορείτε να επαναφέρετε από τις Ενέργειες.
commands-restore-this-file = Επαναφορά αυτού του αρχείου;
commands-unstage = Αναίρεση προετοιμασίας
commands-stage = Προετοιμασία
commands-stash-file = Stash αρχείου
commands-discard-changes = Απώλεια αλλαγών
commands-discard-unstaged-changes-to-the-rename = Να απορριφθούν οι αλλαγές στο { $file } που δεν έχουν προστεθεί στο ευρετήριο; Η μετονομασία θα παραμείνει στο ευρετήριο. Μπορείτε να αναιρέσετε την ενέργεια.
commands-discard-all-changes-to-you-can = Να απορριφθούν όλες οι αλλαγές στο { $file }; Μπορείτε να το αναιρέσετε.
commands-discard = Απόρριψη
commands-discard-changes-2 = Απόρριψη αλλαγών;
commands-ignore-this-file = Παράβλεψη αυτού του αρχείου
commands-ignore-all-files-in = Παράβλεψη όλων των αρχείων στο "{ $folder }"
commands-ignore-all-files-with-extension = Παράβλεψη όλων των αρχείων με επέκταση { $extension }
commands-ignore = Παράβλεψη
commands-ignore-and-stop-tracking = Αγνόηση και διακοπή παρακολούθησης
commands-track-files-with-git-lfs = Παρακολουθήστε αρχεία { $extension } με Git LFS
commands-create-patch-from-file-changes = Δημιουργία ενημερωμένου κώδικα από αλλαγές αρχείων
commands-delete-file = Διαγραφή αρχείου
commands-delete-file-2 = Διαγραφή αρχείου
commands-delete-this-file = Διαγραφή αυτού του αρχείου;
commands-permanently-delete-from-the-working-directory = Οριστική διαγραφή του { $file } από τον κατάλογο εργασίας; Το μη προετοιμασμένο ή μη παρακολουθούμενο περιεχόμενο θα χαθεί. Οι προετοιμασμένες αλλαγές θα διατηρηθούν.
commands-lock-file = Κλείδωμα αρχείου
commands-unlock-file = Ξεκλείδωμα του αρχείου
commands-track-this-extension-and-require-a = Παρακολουθήστε αυτή την επέκταση και απαιτήστε κλειδί
commands-git-lfs = Git LFS
commands-open-in-external-diff-tool = Άνοιγμα σε εξωτερικό εργαλείο διαφοράς
commands-open-in-external-merge-tool = Άνοιγμα σε εξωτερικό εργαλείο συγχώνευσης
commands-copy-file-path = Αντιγραφή διαδρομής αρχείου

commands-stage-files =
    { $count ->
        [one] Προετοιμασία { $count } αρχείου
       *[other] Προετοιμάστε { $count } αρχεία
    }

commands-unstage-files =
    { $count ->
        [one] Αποπροετοιμάστε { $count } αρχείο
       *[other] Αποπροετοιμάστε { $count } αρχεία
    }

commands-stash-files =
    { $count ->
        [one] Stash { $count } αρχείο
       *[other] Stash { $count } αρχεία
    }

commands-discard-changes-to-files =
    { $count ->
        [one] Απόρριψη αλλαγών σε { $count } αρχείο
       *[other] Απόρριψη αλλαγών σε { $count } αρχεία
    }

commands-discard-all-changes-to-files =
    { $count ->
        [one] Απόρριψη όλων των αλλαγών σε { $count } αρχείο; Μπορείτε να το αναιρέσετε αυτό.
       *[other] Να απορριφθούν όλες οι αλλαγές στα { $count } αρχεία; Μπορείτε να το αναιρέσετε αυτό.
    }

commands-delete-files =
    { $count ->
        [one] Διαγραφή { $count } αρχείου
       *[other] Διαγραφή { $count } αρχείων
    }

commands-delete-these-files = Διαγραφή αυτών των αρχείων;

commands-permanently-delete-files =
    { $count ->
        [one] Μόνιμη διαγραφή { $count } αρχείου από τον κατάλογο εργασίας;
       *[other] Να διαγράψετε μόνιμα { $count } αρχεία από τον κατάλογο εργασίας;
    }

commands-delete-files-2 = Διαγραφή Αρχείων
commands-copy-file-paths = Αντιγραφή διαδρομών αρχείων
commands-copy-file-contents-to-clipboard = Αντιγραφή περιεχομένων αρχείου στο πρόχειρο
commands-open-in = Ανοίγει σε { $editor }
commands-open-file-in-default-program = Άνοιγμα αρχείου στο προεπιλεγμένο πρόγραμμα
commands-file-history-2 = Ιστορικό αρχείων
commands-containing-folder-history = Περιέχει το ιστορικό φακέλων
commands-repo-actions = Ενέργειες αποθετηρίου
commands-navigation = Πλοήγηση
commands-command-palette = Παλέτα εντολών
commands-ui = UI
commands-fetch-all = Ανάκτηση όλων
commands-pull = Pull
commands-push = Push
commands-create-branch = Δημιουργία κλάδου
commands-checkout = Μετάβαση
commands-switch-branch = αλλαγή κλάδου
commands-branch-actions = Ενέργειες υποκαταστήματος
commands-merge-rebase-fast-forward-compare-branches = merge rebase fast forward σύγκριση κλάδων drag drop
commands-create-tag = Δημιουργία Tag
commands-stash = Stash
commands-stash-and-keep-staged-changes = Προσωρινή αποθήκευση και διατήρηση προετοιμασμένων αλλαγών
commands-stash-untracked-files-only = Προσωρινή αποθήκευση μόνο των μη παρακολουθούμενων αρχείων
commands-pop-stash = Stash pop
commands-stage-all-changes = Προετοιμασία όλων
commands-unstage-all-changes = Αναίρεση προετοιμασίας όλων
commands-discard-all-changes = Απόρριψη όλων των αλλαγών
commands-reset-hard-all = Επαναφέρετε σκληρά όλα
commands-undo = Αναίρεση
commands-redo = Επανάληψη
commands-focus-commit-message = Εστίαση μήνυσης Commit
commands-view-working-directory-changes-wip = Προβολή αλλαγών στον κατάλογο εργασίας
commands-search-commits = Αναζήτηση commit
commands-review-commit-ai-context = Εξέταση Πλαισίου Commit AI
commands-file-history = Ιστορικό αρχείων
commands-history = Ιστορικό
commands-blame = Blame
commands-open-repo-in-vs-code = Άνοιγμα Αποθετηρίου στο VS Code
commands-command-line-console = Κονσόλα γραμμής εντολών
commands-open-external-terminal = Άνοιγμα εξωτερικού τερματικού
commands-folder-explorer-finder = Εξερευνητής φακέλων
commands-open-in-file-manager = Άνοιγμα στη Διαχείριση Αρχείων
commands-open-in-external-diff-merge-tool = Άνοιγμα σε εξωτερικό εργαλείο σύγκρισης/συγχώνευσης
commands-configure-gitflow = Ρύθμιση Gitflow
commands-configure-lfs = Ρύθμιση του lfs
commands-initialize-lfs-on-this-repo = Εφαρμόστε LFS σε αυτό το αποθετήριο
commands-prune-lfs-storage = Καθαρισμός αποθήκευσης lfs
commands-review-git-lfs-cache-cleanup = Εξέταση καθαρισμού προσωρινής αποθήκευσης Git LFS
commands-configure-commit-signing = Ρύθμιση Υπογραφής Commit
commands-gpg-ssh-accounts-identity = Ταυτότητα λογαριασμών
commands-add-remote = Προσθήκη απομακρυσμένου αποθετηρίου
commands-set-upstream = Ρύθμιση Upstream
commands-add-a-new-worktree = Προσθήκη νέου worktree
commands-add-submodule = Προσθήκη υπομονάδας
commands-compare-commit-ranges = Σύγκριση εύρους υποβολών
commands-repository-maintenance = Συντήρηση του αποθετηρίου
commands-go-to-head = Πηγή στο HEAD
commands-go-to-line = Μετάβαση στη Γραμμή
commands-next-change = Επόμενη αλλαγή
commands-previous-change = Προηγούμενη αλλαγή
commands-fetch-more-repository-history = Fetch περισσότερη ιστορία αποθετηρίου
commands-recover-commits-from-reflog = Επαναφορά commits από reflog
commands-clean-up-local-branches = Καθαρισμός τοπικών κλάδων
commands-github-gitlab-bitbucket-azure-jira-trello = github gitlab bitbucket azure jira trello συνδε forbind
commands-integrations = Ενσωματώσεις
commands-sparse-checkout = Sparse Checkout
commands-new-tab = Νέα καρτέλα
commands-close-tab = Κλείσιμο καρτέλας
commands-reopen-closed-tab = Επανάληψη κλειστής καρτέλας
commands-open-tabs-list = Άνοιγμα λίστας καρτελών
commands-jump-to-the-next-open-tab = Μετάβαση στην επόμενη ανοιχτή καρτέλα
commands-jump-to-the-previous-open-tab = Μετάβαση στην προηγούμενη ανοιχτή καρτέλα
commands-move-tab-left = Μετακίνηση καρτέλας αριστερά
commands-reorder-rearrange = Επανατοποθέτηση
commands-move-tab-right = Μετακίνηση καρτέλας δεξιά
commands-select-tab-1 = Επιλέξτε την καρτέλα 1
commands-select-tab-2 = Επιλέξτε την καρτέλα 2
commands-select-tab-3 = Επιλέξτε την καρτέλα 3
commands-select-tab-4 = Επιλέξτε την καρτέλα 4
commands-select-tab-5 = Επιλέξτε την καρτέλα 5
commands-select-tab-6 = Επιλέξτε την καρτέλα 6
commands-select-tab-7 = Επιλέξτε την καρτέλα 7
commands-select-tab-8 = Επιλέξτε την καρτέλα 8
commands-select-tab-9 = Επιλέξτε την καρτέλα 9
commands-open-repo = Άνοιγμα αποθετηρίου
commands-search-for-a-repository-to-open = Αναζήτηση για ένα αποθετήριο για να ανοίξετε
commands-clone-repo = Κλωνοποίηση αποθετηρίου
commands-init-repo = Δημιουργία αποθετηρίου
commands-initialize-create = Δημιουργία
commands-open-workspaces = Ανοιχτοί χώροι εργασίας
commands-manage-workspaces = Διαχείριση Workspaces
commands-workspace-group-repositories-create-delete-expor = Δημιουργία αποθετηρίων ομάδων χώρου εργασίας Διαγραφή εξαγωγής
commands-open-repo-management = Διαχείριση ανοικτού αποθετηρίου
commands-repositories-favorites-recent-fetch-all-pull = Αγαπημένα αποθετήρια πρόσφατη fetch όλα pull όλα
commands-open-favorite-repo-1 = Άνοιγμα αγαπημένου αποθετηρίου 1
commands-open-favorite-repo-2 = Άνοιγμα αγαπημένου αποθετηρίου 2
commands-open-favorite-repo-3 = Άνοιγμα αγαπημένου αποθετηρίου 3
commands-open-favorite-repo-4 = Άνοιγμα αγαπημένου αποθετηρίου 4
commands-open-favorite-repo-5 = Άνοιγμα αγαπημένου αποθετηρίου 5
commands-open-favorite-repo-6 = Άνοιγμα αγαπημένου αποθετηρίου 6
commands-open-favorite-repo-7 = Άνοιγμα αγαπημένου αποθετηρίου 7
commands-open-favorite-repo-8 = Άνοιγμα αγαπημένου αποθετηρίου 8
commands-open-favorite-repo-9 = Άνοιγμα αγαπημένου αποθετηρίου 9
commands-toggle-command-palette = Εναλλαγή παλέτας εντολών
commands-toggle-left-panel = Εναλλαγή αριστερού πίνακα
commands-toggle-commit-details-panel = Αλλαγή Πאנέλου Λεπτομερειών Commit
commands-in-app-terminal-command-line-console = Κονσόλα γραμμής εντολών τερματικού εντός εφαρμογής
commands-toggle-terminal-panel = Εναλλαγή του πίνακα τερματικού
commands-new-terminal-tab = Νέα καρτέλα τερματικού
commands-close-terminal-tab = Κλείσιμο της καρτέλας Τερματικό
commands-next-terminal-tab = Επόμενη καρτέλα τερματικού
commands-previous-terminal-tab = Προηγούμενη καρτέλα τερματικού
commands-select-terminal-tab-1 = Επιλέξτε την καρτέλα 1 του τερματικού
commands-select-terminal-tab-2 = Επιλέξτε την καρτέλα 2 του τερματικού
commands-select-terminal-tab-3 = Επιλέξτε την καρτέλα 3 του τερματικού
commands-select-terminal-tab-4 = Επιλέξτε την καρτέλα 4 του τερματικού
commands-select-terminal-tab-5 = Επιλέξτε την καρτέλα 5 του τερματικού
commands-select-terminal-tab-6 = Επιλέξτε την καρτέλα 6 του τερματικού
commands-select-terminal-tab-7 = Επιλέξτε την καρτέλα 7 του τερματικού
commands-select-terminal-tab-8 = Επιλέξτε την καρτέλα 8 του τερματικού
commands-select-terminal-tab-9 = Επιλέξτε την καρτέλα 9
commands-increase-zoom = Αύξηση Zoom
commands-decrease-zoom = Μείωση Zoom
commands-reset-zoom = Επαναφορά μεγέθυνσης
commands-toggle-toolbar-labels = Εναλλαγή ετικετών γραμμής εργαλείων
commands-toggle-menus-in-title-bar = Εναλλαγή μενού στη γραμμή τίτλου
commands-switch-theme = Αλλαγή Θέματος
commands-switch-to-profile = Αλλαγή Προφίλ
commands-keyboard-shortcuts = Συντομεύσεις πληκτρολογίου
commands-preferences-options = Επιλογές προτιμήσεων
commands-settings = Ρυθμίσεις
commands-activity-log = Αρχείο καταγραφής δραστηριότητας
commands-logs = Λογboards
commands-filter-the-left-panel = Φιλτράρετε το αριστερό πλαίσιο
commands-toggle-full-screen = Εναλλαγή πλήρους οθόνης
commands-global = Παγκόσμια
commands-repository = Αποθετήριο
commands-terminal = Τερματικό
commands-open-a-repository-first = Άνοιγμα ενός αποθετηρίου πρώτα
commands-open-a-files-changes-first = Άνοιγμα πρώτα των αλλαγών ενός αρχείου
commands-external-comparison-of-saved-commits-ranges = Η εξωτερική σύγκριση αποθηκευμένων commits, εύρους και stashes δεν είναι διαθέσιμη. Χρησιμοποιήστε το diff εντός εφαρμογής για αυτήν την επιλογή.
commands-there-is-no-favorite-repository = Δεν υπάρχει αγαπημένο αποθετήριο { $number }.
commands-editor-ide = { $group } επεξεργαστής IDE
commands-open-repo-in = Άνοιγμα αποθετηρίου σε { $name }
commands-local-branch = Τοπικό υποκατάστημα της ΕΛΣΤΑΤ
commands-remote-branch = Απομακρυσμένο υποκατάστημα
commands-tag = Ετικέτα
commands-current-choice = τρέχουσα
commands-workspace = Χώρος εργασίας

commands-workspace-repositories =
    { $count ->
        [one] { $count } αποθετήριο
       *[other] { $count } αποθετήρια
    }

commands-local = Τοπικά
commands-remote = Απομακρυσμένα
commands-branches = Κλάδοι
commands-tags = Ετικέτες
commands-files = Αρχεία
commands-search-for-commands-and-actions-e = Αναζήτηση εντολών και ενεργειών (π.χ. Άνοιγμα αποθετηρίου)
commands-search-for-a-branch-to-checkout = Αναζήτηση κλάδου για checkout
commands-choose-the-source-branch = Επιλέξτε τον κλάδο προέλευσης
commands-choose-the-target-branch-or-tag = Επιλέξτε τον κλάδο ή την ετικέτα προορισμού
commands-search-for-a-file-to-view = Αναζήτηση αρχείου για να δείτε την ιστορία του / blame
commands-search-for-a-file-to-view-2 = Αναζήτηση αρχείου για να δείτε ποιος έκανε τι (δηλαδή το blame του)
commands-search-for-a-theme-to-switch = Αναζήτηση για ένα θέμα για εναλλαγή
commands-search-for-a-profile-to-switch = Αναζήτηση για ένα προφίλ για εναλλαγή
commands-search-for-a-workspace-to-open = Αναζήτηση για ένα χώρο εργασίας για να ανοίξετε
commands-loading-files = Φόρτωση αρχείων…
commands-no-matches = Δεν υπάρχουν αγώνες
commands-filter-shortcuts-f = Συντομεύσεις φίλτρων ({ $menu } + F)
commands-preview-default-for = Προεπισκόπηση προεπιλογής για { $command }
commands-reset = Επαναφορά
commands-press-keys = Πίεση πλήκτρων…
commands-click-then-press-the-new-keys = Κάντε κλικ και πατήστε τα νέα πλήκτρα (Esc για ακύρωση, Backspace για κατάργηση)
commands-same-scope-conflict = Συγκρούσεις ιδίου πεδίου εφαρμογής
commands-context-overlap = Επικάλυψη Περιεχομένου
commands-available-throughout-gitcraft-including-its-text = Διατίθεται σε όλο το GitCraft, συμπεριλαμβανομένων των πεδίων κειμένου.
commands-available-throughout-gitcraft-when-a-text = Διατίθεται σε όλο το GitCraft όταν ένα πεδίο κειμένου δεν έχει εστίαση.
commands-requires-an-open-repository-editor-shortcuts = Απαιτείται ένα ανοιχτό αποθετήριο. Οι συντομεύσεις του Editor έχουν προτεραιότητα όταν το παράθυρο τους χειρίζεται το πλήκτρο.
commands-controls-the-built-in-terminal-for = Ελέγχει το ενσωματωμένο τερματικό για το ενεργό αποθετήριο.

commands-also-assigned-to =
    { $scope }
    { $hint }

    Επίσης ανατεθείσα σε
    { $others }

commands-no-shortcut = Δεν υπάρχει συντόμευση
commands-default = Προεπιλεγμένη ρύθμιση · { $shortcut }
commands-restore-default = Επαναφορά Προεπιλογών
commands-cancel = Ακύρωση
commands-default-also-assigned-to = Η προεπιλογή έχει επίσης εκχωρηθεί στο { $overlaps }
commands-built-in = Ενσωματωμένο
commands-select-a-graph-row = Επιλογή σειράς γραφήματος
commands-stage-or-unstage-the-file-in = Προετοιμάστε ή αποπροετοιμάστε το αρχείο στο diff
commands-save-file-edits = Αποθήκευση επεξεργασιών αρχείων
commands-custom-shortcuts-need-ctrl-alt-or = Οι προσαρμοσμένες συντομεύσεις απαιτούν Ctrl, Alt ή τον τροχόνα της πλατφόρμας (ή ένα πλήκτρο F).
commands-arrow-keys-or-j-k = ↑ / ↓ ή J / K
commands-home-end-keys = Home / End
commands-select-the-first-or-last-graph-row = Επιλογή της πρώτης ή της τελευταίας γραμμής γραφήματος που έχει φορτωθεί
commands-clear-the-graph-selection-or-close = Απαλοιφή της επιλογής γραφήματος ή κλείσιμο της ενεργής προβολής
commands-commit-from-the-summary-or-description = Commit από τη σύνοψη ή την περιγραφή

commands-discard-review-details =
    { $prompt }

    { $items }

commands-discard-inverse-preview =
    Αλλαγές που θα εφαρμοστούν στο { $file } (+ επαναφέρει μια γραμμή, - αφαιρεί μια γραμμής)

    { $changes }

commands-discard-preview-limited = Η προεπισκόπηση συντομεύεται. Η ενέργεια περιλαμβάνει ολόκληρη την επιλογή.
commands-select-the-line-in-the-file-editor = Επιλέξτε τη γραμμή στον επεξεργαστή αρχείων, στη συνέχεια την επόμενη
commands-insert-a-line-below-or-above-in-the = Εισαγωγή μιας γραμμής κάτω ή πάνω στον επεξεργαστή αρχείων
commands-indent-or-outdent-lines-in-the-file = Εσοχή ή εσοχή γραμμών στον επεξεργαστή αρχείων
commands-expand-or-shrink-the-selection-in-the = Ανάπτυξη ή συρρίκνωση της επιλογής στο πρόγραμμα επεξεργασίας αρχείων

commands-discard-inverse-with-mode =
    Η διαγραφή αυτών των γραμμών στο { $file } αντιστρέφει επίσης την αλλαγή κατάστασης του αρχείου που ακολουθεί.
    { $mode }

    Γραμμές για ανάκτηση (+) ή διαγραφή (-)
    { $changes }
