diff-unstaged = Μη προετοιμασμένα
diff-staged = Έτοιμα
diff-working-folder = Δίσκος εργασίας
diff-copy-previous-path = Αντιγραφή προηγούμενης διαδρομής
diff-previous-path = Προηγούμενη διαδρομή
diff-copy-current-path = Αντιγραφή τρέχουσας διαδρομής
diff-current-path = Τρέχουσα διαδρομή
diff-size-gib = { $size } GiB
diff-size-mib = { $size } MiB
diff-size-kib = { $size } KiB

diff-size-bytes =
    { $count ->
        [one] { $count } byte
       *[other] { $count } bytes
    }

diff-cached-locally = Αποθηκευμένο τοπικά
diff-download-required = Απαιτείται λήψη
diff-git-lfs-status-unavailable = Διαθεσιμότητα Git LFS μη διαθέσιμη
diff-git-lfs-object = Αντικείμενο Git LFS
diff-object = Αντικείμενο { $oid }
diff-object-2 = Σελίδα { $old } από { $oid }
diff-install-or-enable-git-lfs-to = Εγκαταστήστε ή ενεργοποιήστε το Git LFS για ανάκτηση του αποθηκευμένου αντικειμένου.
diff-the-working-file-contains-a-pointer = Το αρχείο εργασίας περιέχει έναν δείκτη. Κάντε λήψη του αντικειμένου πριν από την επαναφορά του.
diff-gitcraft-could-not-verify-this-pointer = Το GitCraft δεν κατάφερε να επαληθεύσει αυτό το δείκτη με τα ετοιμασμένα και τα commit. Ελέγξτε αυτές τις εκδόσεις και τις τυχόν επέκτασεις Git LFS.
diff-restore-the-working-file-to-replace = Επαναφέρετε το αρχείο εργασίας για να αντικαταστήσετε τον δείκτη του με τα προσωρινά αποθηκευμένα περιεχόμενα.
diff-download-this-revisions-object-to-the = Κατεβάστε το αντικείμενο αυτής της αναθεώρησης στην τοπική προσωρινή μνήμη.
diff-the-object-is-available-in-the = Το αντικείμενο είναι διαθέσιμο στην προσωρινή μνήμη για αυτήν την αναθεώρηση.
diff-download-object = Λήψη αντικειμένου
diff-restore-working-file = Επαναφορά αρχείου εργασίας
diff-reveal-working-file = Εμφάνιση αρχείου εργασίας
diff-file-exceeds-the-preview-limit = Το αρχείο υπερβαίνει το όριο προεπισκόπησης { $limit }
diff-binary-file = Βinaire αρχείο
diff-after = Μετά
diff-before = Πριν
diff-load-preview-up-to-20-mib = Προεπισκόπηση φόρτωσης (μέχρι 20 ΜΒ)
diff-the-file-no-longer-matches-the = Το αρχείο δεν ταιριάζει πλέον με την προεπισκόπηση κωδικοποίησης. Ελέγξτε ξανά τη μορφή πριν από την αποθήκευση.
diff-encoding = Κωδικοποίηση
diff-keep-current-encoding = Διατήρηση τρέχουσας κωδικοποίησης
diff-utf-8-with-bom = UTF-8 με BOM
diff-line-endings = Τερματικά γραμμών
diff-keep-normal-save-behavior = Διατήρηση κανονικού συμπεριφοράς αποθήκευσης
diff-convert-all-to-lf = Μετατροπή όλων σε LF
diff-convert-all-to-crlf = Μετατροπή όλων σε CRLF

diff-only-the-line-endings-changed =
    Αλλάχθηκαν μόνο τα τεληκτικά. Κάθε γραμμή εμφανίζεται ως αμετάβλητη.
    { $old ->
        [crlf] CRLF
        [lf] LF
       *[mixed] μείγμα CRLF και LF
    } → { $new ->
        [crlf] CRLF
        [lf] LF
       *[mixed] μείγμα CRLF και LF
    }

diff-preview = Προεπισκόπηση
diff-review-file-format = Αναθεώρηση μορφής αρχείου
diff-file-format-preview-unavailable = Προεπισκόπηση μορφής αρχείου μη διαθέσιμη

diff-file-format-summary =
    { $file }

    Δεκτορ αποθετηρίου · { $decoder }
    Νέες γραμμές επεξεργαστή · { $editor_endings }

    Στο δίσκο
    { $original_encoding } · { $original_lines } · { $original_bytes ->
        [one] { $original_bytes } byte
       *[other] { $original_bytes } bytes
    }

    Μετά την αποθήκευση
    { $output_encoding } · { $output_lines } · { $output_bytes ->
        [one] { $output_bytes } byte
       *[other] { $output_bytes } bytes
    }

diff-preview-file-format = Μορφή αρχείου προεπισκόπησης
diff-save-reviewed-format = Αποθήκευση αναθεωρημένης μορφής
diff-the-editor-changed-review-the-file = Το πρόγραμμα επεξεργασίας άλλαξε. Ελέγξτε ξανά τη μορφή αρχείου.
diff-saved = Αποθηκεύτηκε { $name } φορές
diff-save-this-file-as-utf-8 = Αποθήκευση αυτού του αρχείου ως UTF-8;
diff-the-current-encoding-cannot-represent-every = Η τρέχουσα κωδικοποίηση δεν μπορεί να αντιπροσωπεύσει κάθε χαρακτήρα. Το αρχείο αρχικά δεν έχει αλλάξει. Μετατρέψτε αυτό το αρχείο σε UTF-8 με ετικέτα σειράς βυ mềm για να διατηρήσετε το κείμενό σας;
diff-save-as-utf-8 = Αποθήκευση ως UTF-8
diff-some-bytes-could-not-be-decoded = Μερικά δεν μπόρεσαν να αποκωδικοποιηθούν. Επιλέξτε τη σωστή κωδικοποίηση αποθετηρίου πριν την επεξεργασία.
diff-back-to-commit-details-esc = Επιστροφή σε λεπτομέρειες Commit (Esc)
diff-back-to-comparison-esc = Επιστροφή σε σύγκριση (Esc)
diff-back-to-working-changes-esc = Επιστροφή στις εργασίες (Esc)
diff-unstage-file = Αναίρεση προετοιμασίας αρχείου
diff-stage-file = Προετοιμασία αρχείου
diff-binary = Δυαδικός
diff-previous-change = Προηγούμενη αλλαγή
diff-next-change = Επόμενη αλλαγή
diff-previous-change-shortcut = Προηγούμενη αλλαγή ({ $shortcut })
diff-next-change-shortcut = Επόμενη αλλαγή ({ $shortcut })
diff-diff-view = Προβολή Διαφοράς
diff-file-view = Προβολή αρχείου
diff-hunk-view = Προβολή Hunk
diff-inline-view = Προβολή Inline
diff-split-view = Διαχωρισμένη προβολή
diff-diff-display-settings = Ρυθμίσεις εμφάνισης διαφορών
diff-display = Εμφάνιση
diff-word-wrap = Αναδίπλωση λέξεων
diff-moved-to-line = Μετακινήθηκε στη γραμμή { $line }
diff-moved-from-line = Μετακινήθηκε από τη γραμμή { $line }
diff-collapse-unchanged-lines = Σύμπτυξη αμετάβλητων γραμμών

diff-show-hidden-unchanged-lines =
    { $count ->
        [one] Εμφάνιση 1 αμετάβλητης γραμμής
       *[other] Εμφάνιση { $count } αμετάβλητων γραμμών
    }

diff-diff-options = Επιλογές Διαφοράς
diff-whitespace = Χώρος
diff-show-all-whitespace-changes = Εμφάνιση όλων των αλλαγών κενών διαστημάτων
diff-ignore-whitespace-at-line-ends = Παράβλεψη κενών διαστημάτων στα τέλη γραμμών
diff-ignore-changes-in-indentation-and-spacing = Παράβλεψη αλλαγών στις εσοχές και τα διαστήματα
diff-ignore-all-whitespace = Παράβλεψη όλων των κενών
diff-line-matching = Ταίριασμα γραμμών
diff-algorithm-git-default = Προεπιλογή Git
diff-algorithm-myers = Μάιερς.
diff-algorithm-minimal = Ελάχιστο
diff-algorithm-patience = Υπομονή.
diff-algorithm-histogram = Ιστόγραμμα
diff-context-lines = Γραμμές περιβάλλοντος
diff-reset-diff-options = Επαναφορά επιλογών διαφοράς
diff-preview-the-markdown = Προεπισκόπηση Markdown
diff-show-the-markdown-code = Εμφάνιση του κώδικα
diff-find-in-file = Εύρεση σε αρχείο
diff-lfs-locked-by-you = Κλειδωμένο από εσάς μέσω LFS
diff-another-user = Σε άλλο χρήστη
diff-lfs-locked-by = Κλειδωμένο από { $owner } μέσω LFS
diff-could-not-verify-lfs-lock = Δεν ήταν δυνατή η επαλήθευση του κλειδώματος LFS
diff-checking-lfs-lock = Έλεγχος κλειδώματος LFS…
diff-lfs-read-only = LFS μόνο για ανάγνωση
diff-lock-file = Κλείδωμα αρχείου
diff-edit-in-working-directory = Επεξεργασία στον κατάλογο εργασίας
diff-edit-this-file = Επεξεργασία αυτού του αρχείου
diff-edit-the-working-folder-copy-of = Επεξεργασία του αντιγράφου του φακέλου εργασίας αυτού του αρχείου
diff-save-changes = Αποθήκευση των αλλαγών
diff-save-ctrl-s = Αποθήκευση (Ctrl+S)
diff-cancel = Ακύρωση
diff-review-format = Μορφή Ανασκόπησης…
diff-blame = Blame
diff-history = Ιστορικό
diff-open-the-current-file-in-your = Άνοιγμα του τρέχοντος αρχείου στον διαμορφωμένο επεξεργαστή σας
diff-open-working-copy = Άνοιγμα αντιγράφου εργασίας
diff-this-file-does-not-exist-in = Αυτό το αρχείο δεν υπάρχει στον κατάλογο εργασίας.
diff-loading = Φόρτωση…
diff-this-diff-exceeded-the-hunk-limit = Αυτή η σύγκριση ξεπέρασε το όριο Εμφάνιση της πλήρους σύγκρισης με ενέργειες επιπέδου αρχείου.
diff-find-in-modified = Εύρεση σε Τροποποιημένο
diff-find-in-original = Εύρεση στην Πηγή
diff-comparing = Σύγκριση…
diff-loading-diff = Φόρτωση διαφοράς…
diff-no-text-changes-to-show = Δεν εμφανίζονται αλλαγές κειμένου.

diff-show-unchanged-lines-above =
    { $count ->
        [one] Εμφάνιση 1 ακόμη αμετάβλητης γραμμής παραπάνω
       *[other] Εμφάνιση { $count } ακόμη αμετάβλητων γραμμών παραπάνω
    }

diff-show-unchanged-lines-below =
    { $count ->
        [one] Εμφάνιση 1 ακόμη αμετάβλητης γραμμής
       *[other] Εμφάνιση { $count } ακόμη αμετάβλητων γραμμών
    }

diff-stage-hunk = Προετοιμάστε Hunk

diff-stage-lines =
    { $count ->
        [one] Προετοιμάστε { $count } Γραμμή
       *[other] Προετοιμάστε { $count } Γραμμές
    }

diff-discard-hunk = Απόρριψη τμήματος αλλαγών

diff-discard-lines =
    { $count ->
        [one] Απόρριψη { $count } γραμμής
       *[other] Απορρίψτε { $count } γραμμές
    }

diff-stash-hunk = Προσωρινή αποθήκευση τμήματος
diff-stash-selected-lines = Stash Επιλεγμένες Γραμμές
diff-unstage-hunk = Αποπροετοιμάστε Hunk

diff-unstage-lines =
    { $count ->
        [one] Αποπροετοιμάστε { $count } Γραμμή
       *[other] Αποπροετοιμάστε { $count } Γραμμές
    }

diff-stash-lines =
    { $count ->
        [one] Stash { $count } Γραμμή
       *[other] Stash { $count } Γραμμές
    }

diff-select-all-changes-in-hunk = Επιλέξτε όλες τις αλλαγές στο κομμάτι
diff-clear-line-selection = Καθαρή επιλογή γραμμών

diff-copy-lines =
    { $count ->
        [one] Αντιγραφή { $count } γραμμής
       *[other] Αντιγραφή { $count } γραμμών
    }

diff-copy-hunk = Αντιγραφή Hunk
diff-revert-hunk-in-working-tree = Αναίρεση αλλαγών του τμήματος στο δέντρο εργασίας

diff-revert-lines-in-working-tree =
    { $count ->
        [one] Αναίρεση αλλαγών σε { $count } γραμμή στο δέντρο εργασίας
       *[other] Αναίρεση αλλαγών σε { $count } γραμμές στο δέντρο εργασίας
    }

diff-apply-the-inverse-of-this-hunk = Εφαρμόστε το αντίστροφο αυτού του κομματιού στον κατάλογο εργασίας σας

diff-discard-lines-confirm =
    { $count ->
        [one] Απόρριψη { $count } γραμμής;
       *[other] Απορρίψτε { $count } γραμμές;
    }

diff-discard-this-hunk = Να απορριφθεί αυτό το τμήμα αλλαγών;
diff-discard = Απόρριψη
diff-these-changes-are-removed-from-the = Αυτές οι αλλαγές καταργούνται από το φάκελο εργασίας και μπορείτε να τις επαναφέρετε με την Αναίρεση.

diff-fold-line =
    { $action ->
        [unfold] Ξεδιπλώστε τη γραμμή { $line }
       *[fold] Διπλώστε τη γραμμή { $line }
    }

diff-go-to-sticky-line = Μετάβαση στη γραμμή { $line }
diff-fold-all = Διπλώστε όλα
diff-unfold-all = Ανοίξε Όλα
diff-side-by-side = Δίπλα-δίπλα
# Σύγκριση εικόνων όπου η νέα εικόνα ολισθαίνει πάνω από την προηγούμενη πίσω από ένα διαχωριστικό.
diff-swipe = Ολίσθηση
# Σύγκριση εικόνων όπου η νέα εικόνα σιγά σιγά εμφανίζεται πάνω από την προηγούμενη.
diff-onion-skin = Επικάλυψη
# Σύγκριση εικόνων που επισημαίνει τα εικονοκύτταρα στα οποία οι δύο εκδόσεις διαφέρουν.
diff-difference = Διαφορά
# Η προβολή «Εικόνα» μιας αλλαγής εικόνας, δίπλα στην προβολή αρχείου και διαφοράς.
diff-image-view = Εικόνα
# Πώς το πρόγραμμα ανάγνωσης οθόνης ονομάζει το διαχωριστικό ολίσθησης και πώς να το μετακινείτε και να μετατοπίζετε την εικόνα.
diff-swipe-position = Θέση ολίσθησης
diff-swipe-how-to = Σύρετε για να μετακινήσετε το διαχωριστικό, κρατήστε πατημένο το Shift και σύρετε για μετατόπιση, ή εστιάστε σε αυτό και χρησιμοποιήστε τα βέλη.
# Γιατί οι λειτουργίες «Ολίσθηση», «Επικάλυψη» και «Διαφορά» είναι ανενεργές όταν λείπει μία από τις δύο εκδόσεις της εικόνας.
diff-needs-both-versions = Απαιτούνται και οι δύο εκδόσεις
diff-fit = Πίεση
diff-actual-size = Πραγματικός μέγεθος
diff-show-one-image-pixel-per-screen = Εμφάνιση ενός εικονοκυττάρου εικόνας ανά εικονοκύτταρο οθόνης
diff-linked-zoom = Σύνδεση zoom
diff-after-opacity = Μετά την αδιαφάνεια
diff-drag-to-pan-both-images = Σύρετε για μετατόπιση και των δύο εικόνων
diff-drag-to-pan = Σύρετε για μετατόπιση
# Πόσο μεγάλη διαφορά ανά κανάλι χρώματος εξακολουθεί να μετράει ως αμετάβλητη στη λειτουργία «Διαφορά».
diff-image-sensitivity = Ευαισθησία
diff-image-sensitivity-tip = Πόσο διαφορετικό πρέπει να είναι ένα εικονοκύτταρο για να θεωρηθεί αλλαγμένο. Χαμηλότερη τιμή σημαίνει αυστηρότερο κριτήριο.
# Εμφανίζεται ενώ οι δύο εκδόσεις της εικόνας συγκρίνονται εκτός του νήματος διεπαφής.
diff-comparing-images = Σύγκριση εικόνων…

# Πόσο άλλαξε η εικόνα: $count εικονοκύτταρα, $percent τοις εκατό.
diff-image-pixels-changed =
    { $count ->
        [one] Άλλαξε { $count } εικονοκύτταρο ({ $percent } %)
       *[other] Άλλαξαν { $count } εικονοκύτταρα ({ $percent } %)
    }

diff-images-identical = Οι εικόνες είναι πανομοιότυπες.
diff-image-different-sizes = Οι εικόνες έχουν διαφορετικά μεγέθη· ό,τι δεν επικαλύπτεται μετράει ως αλλαγμένο.
diff-image-compared-reduced = Η σύγκριση έγινε σε μειωμένο μέγεθος.
diff-could-not-compare-images = Δεν ήταν δυνατή η σύγκριση αυτών των εικόνων: { $error }
# Εμφανίζεται όταν τα εικονοκύτταρα της εικόνας είναι υπερβολικά πολλά για σύγκριση ένα προς ένα.
diff-image-too-large = { $width } × { $height } εικονοκύτταρα είναι υπερβολικά πολλά για εμφάνιση
diff-no-image = Δεν υπάρχει εικόνα
diff-loading-image = Φόρτωση εικόνας…
diff-could-not-preview-this-image = Δεν ήταν δυνατή η προεπισκόπηση αυτής της εικόνας
diff-json-syntax-error = Σφάλμα σύνταξης JSON. { $error }
diff-synchronize-scrolling = Συγχρονισμός Σκρολάτωσης
diff-resize-comparison-panes = Αλλαγή μεγέθους παραθύρων σύγκρισης
diff-original = Πρωτότυπο
diff-modified = Τροποποιήθηκε
diff-cursor-undo = Αναίρεση δρομέα
diff-cursor-redo = Επαναφορά Σ️⃣
diff-copy-with-syntax-highlighting = Αντιγραφή με επισήμανση σύνταξης
diff-previous = Προηγούμενο
diff-previous-match-shift-enter = Προηγούμενος αγώνας (Shift+Enter)
diff-next = Επόμενο
diff-next-match-enter = Επόμενο αντιστοίχισμα (Enter)
diff-match-case = Περίπτωση αγώνων
diff-word = Λέξη
diff-match-whole-word = Ταιριάζει με ολόκληρη τη λέξη
diff-use-regular-expression = Χρήση κανονικής έκφρασης
diff-invalid-regular-expression = Μη έγκυρη κανονική έκφραση
diff-no-matches = Δεν υπάρχουν αγώνες
diff-close-find = Κλείσιμο της αναζήτησης
diff-go-to-line-hint = Γραμμή (1-{ $lines }) ή γραμμή:στήλη
diff-enter-a-line-from-1-to = Εισάγετε μια γραμμή από 1 έως { $lines }
diff-close-go-to-line = Κλείσιμο Πηγαίνετε στο κατάστημα
diff-open-a-text-file-to-go-to = Άνοιγμα αρχείου κειμένου για μετάβαση σε μια γραμμή
diff-replace = Αντικατάσταση
diff-show-replacement-controls = Εμφάνιση στοιχείων ελέγχου αντικατάστασης
diff-replace-with = Αντικατάσταση με
diff-replace-match = Αντικατάσταση αντιστοίχισμα
diff-replace-all = Αντικατάσταση όλων
diff-the-result-would-be-larger-than = Το αποτέλεσμα θα ήταν μεγαλύτερο από 8 οπότε δεν αντικαταστάθηκε τίποτα.
diff-copy = Αντιγραφή
diff-select-all = Επιλογή όλων των
diff-diff-overview = Περίληψη Diff
diff-minimap = Μικρογραφία
diff-minimap-status = Αριστερά, πράσινα ση mark τις προσθήκες, μπλε ση mark τις αλλαγές και κόκκινα ση mark τις διαγραφές. Οι δύο λωρίδες δεξιά δείχνουν πρώτα τα ετοιμασμένα αλλαγές και μετά τα μη προετοιμασμένα αλλαγές.
diff-gutter-staged = Ετοιμασμένη αλλαγή. Κάντε δεξί κλικ για να μη το ετοιμάσετε.
diff-gutter-unstaged = Μη προετοιμασμένη αλλαγή. Κάντε δεξί κλικ για ενέργειες στοιχείου.
diff-gutter-hunk = Τμήμα { $number }
diff-more-unicode-characters-in-this-file = Περισσότεροι χαρακτήρες σε αυτό το αρχείο. Εμφάνιση των πρώτων 1.000 αντιστοιχιών.
diff-invisible-unicode-character-u = Αόρατος χαρακτήρας Unicode U+{ $code }
diff-unicode-character-u-resembles = Ο χαρακτήρας Unicode U+{ $code } μοιάζει με το { $other }
diff-unicode-character-u-resembles-u = Το χαρακτήρα Unicode U+{ $code } μοιάζει με U+{ $other }
diff-outline = Περίγραμμα
diff-filter-symbols = Φιλτράρισμα δηλώσεων και επικεφαλίδων
diff-outline-empty = Δεν υπάρχουν ταιριαστά δηλώσεις ή επικεφαλίδες.
diff-outline-limit = Εμφάνιση αποτελεσμάτων από τις πρώτες { $count } καταχωρήσεις.
diff-outline-entry = { $line }  { $label }
diff-search-every-line = Όλες οι γραμμές
diff-search-deletions = Γραμμές που έχουν αφαιρεθεί
diff-search-additions = Προστέθηκαν γραμμές
diff-search-context = Αμετάβλητες γραμμές
diff-inline-blame = Εμφάνιση συντάκτη ανά γραμμή
diff-inline-blame-paused = Η inline blame σταματά ενώ αυτός ο αρχείο έχει αλλαγές που δεν έχουν αποθηκευτεί.
diff-inline-blame-stale = Το blame δεν ταιριάζει πλέον με αυτόν τον αρχείο. Επεξεργαστείτε τη diff για να δοκιμάσετε ξανά.
diff-json-compare = Σύγκριση τιμών JSON
diff-json-invalid = Και οι δύο εκδόσεις πρέπει να περιέχουν έγκυρο JSON. Χρησιμοποιήστε τη διαφορά κειμένου για να ελέγξετε αυτές τις αλλαγές.
diff-json-same = Τα παρεχόμενα τιμές JSON ταιριάζουν. Ελέγξτε τη διαφορά κειμένου για διπλότυπα κλειδιών και διαφορές στην ακρίβεια των αριθμών.
diff-json-shortened = ... Ανοίξτε τη διαφορά κειμένου για να ελέγξετε τις υπόλοιπες αλλαγές.

diff-json-result =
    Κάθε διαδρομή εμφανίζει την προηγούμενη τιμή (-) και τη νέα τιμή (+). Οι πίνακες χρησιμοποιούν τη θέση. Τα διπλά κλειδιά χρησιμοποιούν την τελευταία τιμή.

    { $changes }

diff-external-update = Το αρχείο άλλαξε εκτός του GitCraft ή δεν μπορούσε να επαληθευτεί. Ελέγξτε την έκδοση του δίσκου πριν την αποθήκευση.
diff-copy-unsaved = Αντιγραφή μη αποθηκευμένου κειμένου
diff-reload-working = Φόρτωση από Δίσκο
diff-format-buffer = Μορφοποίηση με εξωτερικό εργαλείο
diff-formatter-error = Η μορφοποίηση απέτυχε
diff-formatter-unchanged = Το πρόγραμμα μορφοποίησης επέστρεψε το ίδιο κείμενο.
diff-formatter-title = Προεπισκόπηση μορφοποιημένου κειμένου
diff-formatter-review = Ελέγξτε το μορφοποιημένο κείμενο. Η εφαρμογή του αλλάζει το πρόχειρο. Αποθηκεύστε ξεχωριστά για να εγγράψετε το αρχείο.
diff-formatter-apply = Εφαρμογή στο Προσχέδιο
diff-formatter-final-newline = Τελική νέα γραμμή παρούσα
diff-formatter-no-final-newline = κανένα τελικό νέο γραμμή
diff-formatter-endings = LF × { $lf }, CRLF × { $crlf }, { $final_break }
diff-formatter-endings-before = Τρέχουσες καταλήξεις γραμμών: { $details }
diff-formatter-endings-after = Μορφοποιημένες καταλήξεις γραμμών: { $details }
diff-ignore-blank-lines = Παράβλεψη αλλαγών σε κενές γραμμές
diff-character-marks = Επισήμανση αλλαγμένων χαρακτήρων μέσα σε λέξεις
diff-recovery-found = Το GitCraft βρήκε ένα μη αποθηκευμένο προσχέδιο για αυτό το αρχείο. Η επαναφορά του αφήνει το αρχείο στον δίσκο αμετάβλητο.
diff-recovery-restore = Επαναφορά Προσχεδίου
diff-recovery-remove = Διαγραφή αποθηκευμένου πρόχειρου
diff-recovery-unavailable = Το αντίγραφο ασφαλείας του προσχεδίου δεν είναι διαθέσιμο. Ίσως γίνεται επεξεργασία του αρχείου σε άλλο παράθυρο ή η εγγραφή του αντιγράφου απέτυχε.
diff-recovery-conflict = Το αρχείο στον δίσκο έχει αλλάξει. Αντιγράψτε το παρακάτω κείμενο πριν κλείσετε αυτό το προσχέδιο. Το GitCraft θα διατηρήσει την έκδοση του δίσκου.
diff-recovery-loading = Έλεγχος για μη αποθηκευμένο προσχέδιο…
diff-recovery-cleanup = Το GitCraft δεν μπόρεσε να διαγράψει το αντίγραφο ασφαλείας. Ανοίξτε ξανά το αρχείο για να ελέγξετε το αποθηκευμένο προσχέδιο ή δοκιμάστε ξανά τη διαγραφή.
diff-recovery-retry = Επανάληψη δοκιμής πρόχειρου αντιγράφου ασφαλείας
diff-structure-title = Δομικές αλλαγές το { $file }
diff-structure-limit = Συγκρίνετε αρχεία έως 1 ανά έκδοση.
diff-compare-toml = Σύγκριση τιμών TOML
diff-compare-json-lines = Σύγκριση JSON Lines
diff-compare-blocks = Σύγκριση Δήλωσεων
diff-json-lines-invalid = Κάθε γραμμή και στα δύο αρχεία πρέπει να περιέχει μία τιμή JSON.

diff-json-lines-result =
    Ο πρώτος αριθμός διαδρομής είναι το ευρετήριο εγγραφής, ξεκινώντας από το μηδέν. Οι προηγούμενες τιμές χρησιμοποιούν - και οι νέες τιμές +. Τα διπλότυπα κλειδιά χρησιμοποιούν την τελευταία τιμή.

    { $changes }

diff-toml-limit = Υπάρχουν πάρα πολλές καταχωρήσεις ή οι διαδρομές τους είναι πολύ μεγάλες. Χρησιμοποιήστε την διαφορά κειμένου αντί αυτού.
diff-toml-invalid = Και οι δύο εκδόσεις πρέπει να περιέχουν έγκυρο TOML.
diff-toml-same = Οι αναλυθείσες τιμές ταιριάζουν. Τα σχόλια και η σειρά κλειδιών αγνοούνται.

diff-toml-result =
    Κάθε διαδρομή εμφανίζει την προηγούμενη τιμή (-) και τη νέα τιμή (+). Οι δείκτες πίνακα ξεκινούν από το μηδέν.

    { $changes }

diff-structure-source-limit = Σύγκριση έως 20000 γραμμών ανά έκδοση με έως 2000 bytes ανά γραμμή.
diff-structure-no-blocks = Δεν αναγνωρίστηκαν ονομαζόμενα μπλοκ. Ελέγξτε τη διαφορά κειμένου.
diff-structure-order = Η σειρά των δηλώσεων άλλαξε.
diff-structure-other = Το κείμενο ή η διάταξη έξω από τα αναγνωρισμένα μπλοκ άλλαξε.
diff-structure-same-blocks = Οι αναγνωρισμένες δηλώσεις ταιριάζουν. Ελέγξτε το κείμενο για λεπτομέρειες.

diff-structure-blocks =
    Προηγούμενη (-) και νέα (+) γραμμή για αλλαγές στη δήλωση. Αυτή η περίληψη αναγνωρίζει τα ονόματα των μπλοκ με μια αγκύλη που ανοίγει στη γραμμή δήλωσης. Συγκρίνει το κείμενό τους, συμπεριλαμβανομένης της μορφοποίησης.

    { $changes }

diff-hunk-only-line-endings =
    Άλλαξαν μόνο οι καταλήξεις γραμμών.
    { $old ->
        [crlf] CRLF
        [lf] LF
       *[mixed] μείγμα CRLF και LF
    } → { $new ->
        [crlf] CRLF
        [lf] LF
       *[mixed] μείγμα CRLF και LF
    }
