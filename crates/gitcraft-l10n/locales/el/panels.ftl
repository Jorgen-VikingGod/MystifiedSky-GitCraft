panels-ai-notes = Σημειώσεις ({ $count })
panels-local-branches = Τοπικοί κλάδοι
panels-remotes = Απομακρυσμένα αποθετήρια
panels-worktrees = Δέντρα εργασίας
panels-stashes = Προσωρινές αποθηκεύσεις
panels-patches = Ενημερώσεις κώδικα
panels-pull-requests = Αιτήματα συγχώνευσης
panels-issues = Ζητήματα
panels-teams-and-conflict-prevention = Ομάδες και πρόληψη συγκρούσεων
panels-tags = Ετικέτες
panels-submodules = Υπομονάδες
panels-sidebar-sections = Σειρά πλευράς
panels-choose-which-sections-appear-and-set = Επιλέξτε ποιες ενότητες θα εμφανίζονται και ορίστε τη σειρά τους. Ενεργές προειδοποιήσεις μπορούν να φέρουν πίσω μια ενότητα.

panels-move-section =
    { $direction ->
        [up] Μετακίνηση { $section } προς τα πάνω
       *[down] Μετακίνηση { $section } κάτω
    }

panels-reset-to-default = Επαναφορά σε προεπιλογή
panels-done = Ολοκληρώθηκε
panels-collapse-panel-ctrl-j = Κλείσιμο Πאנέλου (Ctrl+J)
panels-agents = Πράκτορες
panels-list = Λίστα
panels-loading = Φόρτωση…
panels-viewing = Προβολή
panels-customize-sidebar-sections = Προσαρμογή ενοτήτων πλαϊνής γραμμής
panels-filter-ctrl-alt-f = Φίλτρο (Ctrl + Alt + f)
panels-clean-up-local-branches = Καθαρισμός τοπικών κλάδων
panels-local-heading = Τοπικά
panels-add-a-remote = Προσθήκη τηλεχειριστηρίου
panels-remote-heading = Απομακρυσμένα
panels-fetch = Fetch { $remote }
panels-remote-details-for = Λεπτομέρειες τηλεχειριστηρίου για { $remote }
panels-open-remote = Ανοιχτό τηλεχειριστήριο: { $remote }
panels-hide-all-remote-branches = Απόκρυψη όλων των { $remote } υποκαταστημάτων
panels-show-all-remote-branches = Εμφάνιση όλων των κλάδων { $remote }
panels-remove = Διαγραφή { $remote }
panels-add-a-new-worktree = Προσθήκη νέου worktree
panels-worktrees-heading = Δέντρα εργασίας
panels-main-worktree = Κλάδος δέντρου εργασίας
panels-open-worktree = Άνοιγμα worktree
panels-lock-worktree = Ε khóa worktree
panels-unlock-worktree = Απε khóa worktree
panels-remove-worktree = Διαγραφή worktree
panels-remove-worktree-and-delete-branch = Διαγραφή worktree και διαγραφή κλάδου…
panels-gitflow-settings = Ρυθμίσεις του Gitflow
panels-start-feature = Χαρακτηριστικό γνώρισμα έναρξης
panels-start-hotfix = Ξεκίνησε Hotfix
panels-start-release = Έναρξη της απελευθέρωσης

panels-right-click-to-finish-gitflow =
    { $kind ->
        [feature] Κάντε δεξί κλικ για να ολοκληρώσετε αυτήν τη λειτουργία
        [release] Κάντε δεξί κλικ για να ολοκληρώσετε αυτήν τη έκδοση
       *[hotfix] Κάντε δεξί κλικ για να ολοκληρώσετε αυτό το hotfix
    }

panels-finish = Τελειώστε { $branch }
panels-stop-tracking = Διακοπή παρακολούθησης { $pattern }
panels-another-user = Ένας άλλος χρήστης
panels-you = Εσύ
panels-locked-by = Κλειδωμένο από { $owner }
panels-unlock = Ξεκλειδώστε το { $file }
panels-force-unlock = Ξεκλείδωμα με δύναμη
panels-force-unlock-2 = Ξεκλείδωμα με δύναμη
panels-force-unlock-this-file = Να αναγκάσετε το ξεκλείδωμα αυτού του αρχείου;
panels-remove-the-git-lfs-lock-on = Αφαιρέστε το κλειδί Git LFS στο { $file }?
panels-could-not-verify-git-lfs-locks = Δεν υπήρξε επιτυχής επαλήθευση των κλειδιών Git LFS.
panels-no-patterns-tracked-yet-right-click = Δεν παρακολουθούνται κανένα μοτίβο. Κάντε δεξί κλικ σε αρχείο για να παρακολουθήσετε τον τύπο του με το LFS.
panels-stashes-heading = Προσωρινές αποθηκεύσεις
panels-patches-heading = ΕΝΗΜΕΡΏΣΕΙΣ ΚΏΔΙΚΑ
panels-save-uncommitted-changes-as-a-patch = Αποθήκευση μη υποβληθεισών αλλαγών ως ενημέρωσης κώδικα…
panels-apply-a-patch-file = Εφαρμογή ενός αρχείου ενημερωμένης έκδοσης κώδικα…
panels-share-a-private-patch = Κοινοποίηση ιδιωτικής ενημέρωσης κώδικα…
panels-teams-heading = ΟΜΆΔΕΣ
panels-checking-for-conflicts = Έλεγχος για συγκρούσεις…
panels-conflict-prevention-is-off-for-this = Η πρόληψη συγκρούσεων είναι απενεργοποιημένη για αυτό το αποθετήριο.
panels-merge-target = Συγχώνευση στο { $target }
panels-last-checked = Τελευταία επιθεώρηση { $time }
panels-no-conflicts-in-the-committed-changes = Δεν υπάρχουν διενέξεις στις υποβαλλόμενες αλλαγές.
panels-potential-conflicts-in-committed-changes-pick = Πιθανές συγκρούσεις σε υποβλημένες αλλαγές. Επιλέξτε ένα αρχείο για να συγκρίνετε και τις δύο συμβουλές.
panels-compare = Σύγκριση
panels-compare-with = Σύγκριση { $file } με { $target }
panels-compare-2 = Σύγκριση { $file } προϊόντων
panels-tags-heading = Ετικέτες
panels-add-submodule = Προσθήκη υπομονάδας
panels-submodules-heading = SUBMODULES
panels-this-submodule-is-in-sync-with = Αυτό το submodule είναι συγχρονισμένο με το αποθετήριό σας.
panels-this-submodule-is-out-of-sync = Αυτό το submodule είναι μη συγχρονισμένο με το αποθετήριό σας.
panels-your-submodule-directory-has-not-been = Ο κατάλογος υπομονάδων σας δεν έχει αρχικοποιηθεί.
panels-this-submodule-has-a-conflict = Αυτή η υπομονάδα έχει μια διένεξη.
panels-inspect-submodule = Εξέταση submodule
panels-open-submodule = Άνοιγμα υπομονάδας: { $path }
panels-initialize = Ενεργοποίηση { $path }
panels-update = Ενημέρωση { $path }
panels-delete-this-submodule = Διαγραφή αυτού του submodule
panels-remove-2 = Αφαίρεση
panels-remove-local-changes-must-be-committed = Αφαίρεση του { $path }; Πρώτα κάντε commit τις τοπικές αλλαγές, αποθηκεύστε τις σε stash ή κρατήστε αντίγραφο ασφαλείας.
panels-remove-this-submodule = Αφαίρεση αυτής της υπομονάδας;
panels-upstream-gone = upstream χα perdido
panels-hide-in-the-graph = Κρύψτε στο γράφημα
panels-show-in-the-graph = Εμφάνιση στο γράφημα
panels-the-upstream-branch-no-longer-exists = Ο προηγούμενος κλάδος { $upstream } δεν υπάρχει πλέον τοπικά. Δημιουργήστε fetch με pruning ή ορίστε έναν νέο προηγούμενο.
panels-checked-out = Ενεργοποιημένο
panels-double-click-to-open-its-worktree = Διπλό κλικ για να ανοίξει το worktree
panels-double-click-to-check-out-and = Κάντε διπλό κλικ για να αναλάβετε και να προωθήσετε γρήγορα τον τοπικό κλάδο αν είναι πίσω
panels-double-click-to-checkout = Διπλό κλικ για checkout

panels-hide-all =
    { $what ->
        [local] Απόκρυψη όλων των τοπικών κλάδων
        [remote] Απόκρυψη όλων των τηλεχειριστηρίων
       *[tag] Απόκρυψη όλων των ετικετών
    }

panels-show-all =
    { $what ->
        [local] Εμφάνιση όλων των τοπικών κλάδων
        [remote] Εμφάνιση όλων των remote
       *[tag] Εμφάνιση όλων των tags
    }

panels-local = Τοπικά
panels-remote = Απομακρυσμένα
panels-pull-requests-2 = Αιτήματα συγχώνευσης
panels-teams = Ομάδες
panels-expand-panel-ctrl-j = Ανοίξτε Πאנel (Ctrl+J)
panels-focus-section = Εστίαση { $section } τμήμα
panels-restore-sidebar-sections = Επαναφορά σειρών πλευράς
panels-no-matching-files = Δεν υπάρχουν αρχεία που να ταιριάζουν.
panels-this-folder-is-empty = Αυτός ο φάκελος είναι κενός.
panels-loading-files = Φόρτωση αρχείων…
panels-all-changes = Όλες οι αλλαγές
panels-tracked-changes-only = Μόνο εντοπισμένες αλλαγές
panels-keep-staged-changes = Διατήρηση προετοιμασμένων αλλαγών
panels-untracked-files-only = Μόνο μη παρακολουθούμενα αρχεία
panels-include-staged-unstaged-and-untracked-files = Περιέχετε τα έτοιμα, μη προετοιμασμένα και μη παρακολουθούμενα αρχεία.
panels-new-untracked-files-stay-in-the = Νέα μη παρακολουθούμενα αρχεία παραμένουν στον φάκελο εργασίας.
panels-stash-changes-and-new-files-while = Stash κάντε τις αλλαγές και τα νέα αρχεία διατηρώντας τα έτοιμα αρχεία στη θέση τους.
panels-leave-tracked-edits-and-the-index = Αφήστε τις εντοπισμένες επεξεργασίες και το ευρετήριο στη θέση τους.

panels-a-file-with-staged-and-unstaged =
    { "" }
    Ένα αρχείο με έτοιμες και μη προετοιμασμένες αλλαγές εμφανίζεται σε και στις δύο μετρήσεις.

panels-discard-summary =
    { $count ->
        [one] Επιβλεπόμενο { $count } αρχείο
       *[other] Επιβλεπόμενα { $count } αρχεία
    }

    Έτοιμα  { $staged }
    Μη προετοιμασμένα  { $unstaged }
    Μη παρακολουθούμενα  { $untracked }{ $overlap }

    Χρησιμοποιήστε Undo ή το discard backup στις Actions για να ανακτήσετε τα αρχεία.

panels-resolve-the-files-to-keep-the = Λύστε τα αρχεία για να διατηρήσετε τις επαναεφαρμογμένες αλλαγές.
panels-stash-pop-stopped-on-conflicts = Stash pop σταμάτησε σε συγκρούσεις
panels-stash-apply-stopped-on-conflicts = Stash apply σταμάτησε σε συγκρούσεις
panels-resolve-the-files-on-the-new = Επιλύστε τα αρχεία στο νέο κλάδο.
panels-stash-branch-stopped-on-conflicts = Stash branch σταμάτησε σε συγκρούσεις
panels-pull-completed-with-autostash-conflicts = Pull ολοκληρώθηκε με συγκρούσεις autostash.
panels-the-upstream-changes-are-on-the = Οι αλλαγές του προηγούμενου βρίσκονται στον κλάδο. Λύστε τις τοπικές αλλαγές που επαναεφάρμοσε το Git.
panels-other-conflicts-remain = Άλλες συγκρούσεις παραμένουν
panels-stash-conflicts-resolved = Συγκρούσεις Stash επιλυμένες

panels-recovery-summary =
    { $scope ->
        [stash] Διαδρομές Stash · { $unresolved } μη λøst · { $staged } έτοιμα · { $unstaged } μη προετοιμασμένα
       *[conflict] Διαδρομές συγκρούσεων · { $unresolved } μη λøst · { $staged } έτοιμα · { $unstaged } μη προετοιμασμένα
    }

panels-retained-stash = Διατηρημένο Stash · { $sha }· { $message }
panels-check-stashes-for-the-copy-git = Ελέγξτε τα Stashes για την αντίγραφο που έsave το Git μετά τη σύγκρουση.
panels-the-original-stash-is-absent-from = Το αρχικό stash δεν υπάρχει στη τρέχουσα λίστα Stash.

panels-review-resolved-stash-paths =
    { $count ->
        [one] Εξέταση { $count } επιλυμένου διαδρομής και οποιωνδήποτε άλλων επανεφαρμογμένων αλλαγών πριν κάνετε commit ή διαγράψετε το stash.
       *[other] Εξέταση { $count } επιλυμένων διαδρομών και οποιωνδήποτε άλλων επανεφαρμογμένων αλλαγών πριν κάνετε commit ή διαγράψετε το stash.
    }

panels-review-stash = Εξέταση Stash
panels-dismiss = Αποκτήσεις
panels-partially-staged = Μερικώς έτοιμο
panels-partially-staged-2 = { $path } (Μερικώς έτοιμο)

panels-partially-staged-this-file-has-staged =
    { "" }
    Μερικά έτοιμα · Αυτό το αρχείο έχει έτοιμες και μη προετοιμασμένες αλλαγές.

panels-collapse-all = Σύμπτυξη όλων των
panels-expand-all = Ανοίξτε Όλα

panels-file-changes-in-working-directory =
    { $count ->
        [one] { $count } αλλαγή αρχείων στον κατάλογο εργασίας
       *[other] { $count } αλλαγές αρχείων στον κατάλογο εργασίας
    }

panels-view-changes = Προβολή των αλλαγών
panels-back-to-history = Επιστροφή στην Ιστορία
panels-move-to-bottom = Μετακίνηση στο κάτω μέρος
panels-move-to-right = Μετακίνηση προς τα δεξιά
panels-recompose-with-ai = Ανασχεδιασμός με AI
panels-sorted-by-path-click-to-sort = Ταξινόμηση κατά διαδρομή (κάντε κλικ για ταξινόμηση κατά κατάσταση)
panels-sorted-by-status-click-to-sort = Ταξινόμηση κατά κατάσταση (κάντε κλικ για ταξινόμηση κατά διαδρομή)
panels-path = Διαδρομή
panels-tree = Δέντρο
panels-resolve-the-conflicts-or-abort-the = Επιλύστε τις διενέξεις ή ακυρώστε τη λειτουργία πριν από την απόρριψη των αλλαγών.
panels-checking-discard = Έλεγχος των αλλαγών για απορρίμματα…
panels-review-discard = Εξέταση απορρίψης
panels-discard-all = Απώλεια Όλων
panels-discard-all-changes = Απόρριψη όλων των αλλαγών;
panels-cannot-preview-discard = Δεν είναι δυνατή η προεπισκόπηση της απόρριψης
panels-check-again = Ελέγξτε ξανά
panels-close = Κλείσιμο
panels-pulled-branch = Τραβημένο κλαδί
panels-stashed-local-changes = Stashed τοπικές αλλαγές
panels-current-changes = Τρέχουσες αλλαγές
panels-stashed-changes = Προσωρινά αποθηκευμένες αλλαγές
panels-discard-all-changes-2 = Απόρριψη όλων των αλλαγών

panels-file-changes-on-branch =
    { $count ->
        [one] { $count } αλλαγή αρχείου σε
       *[other] { $count } αλλαγές αρχείων σε
    }

panels-compose-commits-with-ai = Δημιουργία commit με AI
panels-conflicts-in-progress = Συγκρούσεις σε εξέλιξη

panels-file-conflicts-were-found =
    { $count ->
        [one] Βρέθηκε μια διένεξη αρχείων
       *[other] Βρέθηκαν { $count } διενέξεις αρχείων
    }

panels-conflicted-files = Διενέξεις αρχείων ({ $count })
panels-mark-all-resolved = Σημείωση όλων ως επιλυμένων
panels-current = Τρέχουσα
panels-incoming = Εισερχόμενη
panels-take-current = Χρήση τρέχουσας έκδοσης ({ $branch })
panels-take-incoming = Χρήση εισερχόμενης έκδοσης ({ $branch })
panels-open-in-the-merge-tool = Άνοιγμα στο εργαλείο συγχώνευσης
panels-mark-resolved = Εντοπισμένο
panels-filter-changed-files = Φίλτρο αλλαγμένων αρχείων
panels-clear = Καθαρίστε
panels-files-shown-of-total = { $label } ({ $shown } από { $total })
panels-unstaged-files = Μη προετοιμασμένα αρχεία
panels-stage-all-including-hidden = Ετοιμάστε όλες τις αλλαγές, συμπεριλαμβανομένων των αρχείων που κρύβονται από το φίλτρο
panels-stage-all = Προετοιμασία όλων
panels-stage-all-changes = Προετοιμασία όλων
panels-no-unstaged-changes = Δεν υπάρχουν μη προετοιμασμένες αλλαγές
panels-no-unstaged-files-match-the-filter = Δεν υπάρχουν μη προετοιμασμένα αρχεία που ταιριάζουν στο φίλτρο
panels-working-directory-clean = Κατάλογος εργασίας καθαρός
panels-stage-file = Προετοιμασία αρχείου
panels-staged-files = Έτοιμα αρχεία
panels-unstage-all-including-hidden = Αποετοιμάστε όλες τις αλλαγές, συμπεριλαμβανομένων των αρχείων που κρύβονται από το φίλτρο
panels-unstage-all = Αναίρεση προετοιμασίας όλων
panels-unstage-all-changes = Αναίρεση προετοιμασίας όλων
panels-unstage-file = Αναίρεση προετοιμασίας αρχείου
panels-no-staged-files-match-the-filter = Δεν υπάρχουν έτοιμα αρχεία που ταιριάζουν στο φίλτρο
panels-commit = Commit
panels-patch = Έμπλαστρο
panels-stash = Stash
panels-amend-previous-commit-option = Αλλαγή προηγούμενου Commit
panels-generate-a-commit-message-with-ai = Δημιουργία μηνύματος commit με AI
panels-review-ai-context = Εξέταση Πλαισίου AI…
panels-could-not-generate-a-commit-message = Δεν ήταν δυνατή η δημιουργία μηνύματος υποβολής. { $error }
panels-copy-error = Σφάλμα αντιγραφής
panels-ai-settings = Ρυθμίσεις AI
panels-share-your-uncommitted-changes-as-a = Αποστέλψτε τις μη αποθηκευμένες αλλαγές σας ως αρχείο .patch, χωρίς να κάνετε push σε κλάδο. Τα μη παρακολουθούμενα αρχεία πρέπει πρώτα να ετοιμαστούν. Οποιοσδήποτε μπορεί να τις εφαρμόσει με GitCraft ή git apply.
panels-stash-title = Τίτλος Stash
panels-name-the-stash-with-ai = Ονόμαδο Stash με AI
panels-commit-options = Επιλογές Commit
panels-compose-with-ai = Δημιουργία με AI
panels-split-your-changes-into-focused-commits = Διαχωρίστε τις αλλαγές σας σε εστιασμένες υποβολές με τεχνητή νοημοσύνη
panels-explain-the-working-changes-with-ai = Εξηγήστε τις εργασίες αλλαγών με AI
panels-unavailable = Μη διαθέσιμο
panels-git-default-key = Κλειδί Git προεπιλογή
panels-off = Απενεργοποιημένο
panels-author = Συγγραφέας · { $author } ώρες
panels-this-amend-keeps-as-the-author = Αυτό το amend διατηρεί το { $author } ως συγγραφέα.
panels-signing = Υπογραφή · { $signing }

panels-effective-git-signing-configuration-for-this =
    Εφικτή ρύθμιση Git signing για αυτό το δέντρο εργασίας
    { $signing }

panels-reading-git-identity = Διάβασμα ταυτότητας Git…
panels-push-after-committing = Push μετά το commit
panels-co-authors = Συν-συγγραφείς:
panels-adds-a-co-authored-by-line = Προσθέτει μια γραμμή Co-authored-by για κάθε άτομο (διαχωρίστε τα άτομα με κόμμα)
panels-name-email = Όνομα <email>, …
panels-skip-git-hooks = Αγνοήστε Git hooks
panels-add-a-signed-off-by-trailer = Προσθέστε ένα Signed-off-by trailer χρησιμοποιώντας την ταυτότητα Git σας
panels-sign-off-dco = Προσθήκη βεβαίωσης προέλευσης (DCO, Signed-off-by)
panels-amend-message-only = Τροποποίηση μηνύματος μόνο
panels-staged-unstaged-stay = { $staged } έτοιμα · { $unstaged } μη προετοιμασμένα παραμένουν
panels-commit-includes-the-staged-changes-unstaged = Ο commit περιλαμβάνει τις έτοιμες αλλαγές. Οι μη προετοιμασμένες αλλαγές και τα μη παρακολουθούμενα αρχεία παραμένουν στον φάκελο εργασίας.
panels-scope = Πεδίο εφαρμογής
panels-waiting-for-git = Αναμονή Git
panels-no-tracked-changes-for-a-patch = Δεν υπάρχουν παρατηρούμενες αλλαγές για μια ενημέρωση κώδικα
panels-save-patch = Αποθήκευση Patch
panels-no-changes-in-this-scope = Δεν υπάρχουν αλλαγές σε αυτό το πεδίο εφαρμογής

panels-stash-changes-to-files =
    { $count ->
        [one] Stash Αλλαγές σε { $count } Αρχείο
       *[other] Stash Αλλαγές σε { $count } Αρχεία
    }

panels-resolve-conflicts-to-commit =
    { $count ->
        [one] Λύση { $count } Σύγκρουσης σε Commit
       *[other] Λύση { $count } Σύγκρουσεων σε Commit
    }

panels-commit-and-merge = Commit και Συγχώνευση
panels-no-changes-to-commit = Καμία Αλλαγή για Commit
panels-stage-files-to-commit = Προετοιμάστε Αρχεία για Commit
panels-type-a-message-to-commit = Πληκτρολογήστε Μήνυμα για Commit
panels-amend-previous-commit = Αλλάξτε Προηγούμενο Commit
panels-amend-previous-commit-and-push = Τροποποίηση προηγούμενης υποβολής και ώθησης

panels-commit-changes-to-files =
    { $count ->
        [one] Commit Αλλαγές σε { $count } Αρχείο
       *[other] Commit Αλλαγές σε { $count } Αρχεία
    }

panels-commit-changes-to-files-and-push =
    { $count ->
        [one] Commit Αλλαγές σε { $count } Αρχείο και Push
       *[other] Commit Αλλαγές σε { $count } Αρχεία και Push
    }

panels-wait-for-the-running-commit-to = Περιμένουμε να τελειώσει η τρέχουσα υποβολή πριν την υποβάλουμε ξανά.
panels-resolve-and-stage-every-conflicted-file = Λύστε και ετοιμάστε κάθε συγκρουσμένο αρχείο πριν κάνετε commit.
panels-amend-a-published-commit = Αλλάξτε δημοσιευμένο commit;
panels-this-commit-is-already-on-its = Αυτή η υποβολή βρίσκεται ήδη στον κλάδο της Η τροποποίησή της αλλάζει το αναγνωριστικό της και μπορεί να απαιτήσει μια ώθηση βίας.
panels-amend-commit = Τροποποίηση commit
panels-filter-visible-files = Φιλτράρισμα ορατών αρχείων
panels-retry-folder-load = Επανατομέω φόlder
panels-submodule-at = Submodule στο { $commit }
panels-this-path-contains-bytes-outside-utf = Αυτός ο δρόμος περιέχει βάσεις εκτός UTF-8 και δεν μπορεί να ανοίξει.
panels-loading-commit = Φόρτωση commit…
panels-commit-label = Commit:
panels-copy-commit-sha = Αντιγραφή sha commit
panels-close-esc = Κλείσιμο (Esc)
panels-explain-this-commit-with-ai = Εξηγήστε αυτό το commit με AI
panels-verified-signature = Επαληθευμένη υπογραφή
panels-bad-signature = Κακή υπογραφή
panels-valid-signature-unknown-trust = Έγκυρη υπογραφή, άγνωστη αξιοπιστία
panels-expired-signature = Ληγμένη υπογραφή
panels-signature-key-expired = Το κλειδί υπογραφής έληξε
panels-signature-key-revoked = Κλειδί υπογραφής ανακληθέν
panels-signature-could-not-be-checked = Η υπογραφή δεν μπορούσε να ελεγχθεί
panels-authored-date = δημιουργός { $date }
panels-based-on = Με βάση το
panels-parent = Γονέας
panels-more-parents = +{ $count } περισσότερα
panels-compare-with-2 = Συγκρίνετε με άλλα
panels-parent-2 = Γονέας { $number } · { $sha }
panels-delete-reviewed-stash = Διαγραφή Ελεγμένου Stash
panels-delete-the-saved-copy-after-reviewing = Διαγραφή του αποθηκευμένου αντιγράφου μετά την αναθεώρηση των αρχείων του
panels-resolve-the-conflicts-first = Επιλύστε πρώτα τις συγκρούσεις
panels-modified-count = { $count } τροποποιημένα
panels-added-count = + { $count } προστέθηκαν
panels-deleted-count = − { $count } διαγράφεται
panels-files = Αρχεία
panels-include-unchanged-files = Συμπερίληψη αμετάβλητων αρχείων
panels-browse-every-file-in-this-commit = Περιήγηση σε κάθε αρχείο σε αυτή την υποβολή, συμπεριλαμβανομένων των αρχείων που δεν άλλαξε
panels-loading-files-2 = Φόρτωση αρχείων…
panels-no-file-changes-to-show = Δεν υπάρχουν αλλαγές αρχείων για εμφάνιση.
panels-the-stash-or-conflict-state-changed = Αλλάχθηκε το κατάσταση stash ή συγκρούσεων. Επανεξετάστε το πριν το διαγράψετε.
panels-delete-the-saved-stash-after-reviewing = Διαγράψτε το αποθηκευμένο stash { $sha } ({ $message }) αφού ελέγξετε τα επανεφαρμοσμένα αρχεία;
panels-delete-reviewed-stash-2 = Διαγραφή ελεγμένου stash;
panels-delete-stash = Διαγραφή Stash
panels-resolve-the-current-conflicts-before-deleting = Λύστε τις τρέχουσες συγκρούσεις πριν διαγράψετε το αποθηκευμένο stash.
panels-compare-with-upstream = Σύγκριση με upstream
panels-viewing-diff-between-a-commit-and = Προβολή diff μεταξύ commit και WIP
panels-combined-changes = Συνδυασμένες αλλαγές
panels-viewing-diff-between-2-commits = Προβολή διαφοράς μεταξύ 2 υποβολών
panels-close-comparison-esc = Κλείσιμο σύγκρισης (Απόδραση)
panels-from = Από
panels-to = Σε
panels-working-directory = Δίσκος εργασίας
panels-copy = Αντίγραφο { $sha }
panels-the-upstream-is-a-local-branch = Το upstream είναι ένας τοπικός κλάδος.
panels-comparison-uses-a-snapshot-of-fetch = Σύγκριση με στιγμιότυπο του { $remote }. Κατάσταση Fetch όταν ζητήθηκε: { $status }
panels-swap-endpoints = Ανταλλαγή συνδέσμων

panels-files-changed =
    { $count ->
        [one] { $count } αρχείο τροποποιήθηκε
       *[other] { $count } αρχεία άλλαξαν
    }

panels-clear-selection-esc = Απαλοιφή επιλογής (Απαλοιφής επιλογής (
panels-selected-commit-actions = Επιλεγμένες ενέργειες commit
panels-interactive-rebase = Διαδραστική Rebase

panels-drop-commits =
    { $count ->
        [one] Διαγραφή { $count } Commit
       *[other] Διαγραφή { $count } commits
    }

panels-commits-selected =
    { $count ->
        [one] Επιλεγμένος { $count } commit
       *[other] Επιλεγμένα { $count } commits
    }

panels-select-consecutive-commits-to-see-their = Επιλέξτε διαδοχικές υποβολές για να δείτε τις συνδυασμένες αλλαγές τους.
panels-commit-summary = Περίληψη Commit
panels-description = Περιγραφή
panels-no-spelling-suggestions = Δεν υπάρχουν προτάσεις ορθογραφίας
