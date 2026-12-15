ai-your-draft-changed-while-this-was =
    { "" }

    Η πρότασή σας άλλαξε ενώ αυτό δημιουργούνταν.

ai-generated-commit-message = Δημιουργημένο μήνυμα Commit
ai-use-generated-message = Χρήση παραγόμενου μηνύματος
ai-the-ai-size-limit-was-reached = Έγινε η μέγιστη ικανότητα μεγέθους της AI. Το GitCraft έτοιμο έκανε σύνοψη από τα άλλαγμένα αρχεία.

ai-your-stash-title-changed-while-this =
    { $text }

    Ο τίτλος του stash σας άλλαξε ενώ αυτό δημιουργήθηκε.

ai-generated-stash-title = Δημιουργημένο τίτλος Stash
ai-use-generated-title = Χρήση παραγόμενου τίτλου

ai-generated-using-your-selected-ai-connection =
    { $text }

    Δημιουργείται χρησιμοποιώντας την επιλεγμένη σύνδεση Ελέγξτε το αποτέλεσμα πριν το χρησιμοποιήσετε.

ai-create-commits-button =
    { $count ->
        [one] Δημιουργία { $count } Commit
       *[other] Δημιουργία { $count } Commits
    }

ai-create-commits-list =
    { $list }

    Μπορείτε να το αναιρέσετε αυτό με Αναίρεση.

ai-create-commits-title =
    { $count ->
        [one] Δημιουργία { $count } commit;
       *[other] Δημιουργία { $count } commits;
    }

ai-the-request-returned-no-error-details = Η αίτηση δεν επέστρεψε λεπτομέρειες σφάλματος. Δοκιμάστε ξανά ή δοκιμάστε τη σύνδεση στο { core-ai-settings }.
ai-could-not-generate-a-commit-message = Δεν ήταν δυνατή η δημιουργία μηνύματος υποβολής. { $error }
ai-checking-which-files-to-share = Έλεγχος των αρχείων που θέλετε να μοιραστείτε…
ai-send-and-continue = Αποστολή και συνέχιση
ai-send-these-untracked-files-to-ai = Αποστολή αυτών των μη παρακολουθέντων αρχείων στο AI;
ai-writing-a-commit-message = Γράφοντας ένα μήνυμα υποβολής…
ai-naming-the-stash = Ονοματοδοσία Stash…
ai-grouping-your-changes-into-commits = Ομαδοποίηση των αλλαγών σας σε υποβολές…
ai-review-commit-ai-context = Εξέταση περιεχομένου AI του commit
ai-close = Κλείσιμο
ai-preset-name = Όνομα προρύθμισης
ai-instructions = Οδηγίες
ai-ai-instruction-preset = Προεπιλογή οδηγίας ΑΙ
ai-save-preset = Αποθήκευση προκαθορισμένου
ai-an-instruction-preset-already-has-that = Μια προκαθορισμένη εντολή έχει ήδη αυτό το όνομα για αυτήν τη δυνατότητα.
ai-delete-preset = Διαγραφή Προεπιλογής
ai-explain-again = Εξηγήστε ξανά
ai-explain = Εξηγήστε: { $summary }
ai-explaining-the-commit = Επεξήγηση του commit…
ai-what-changes = Τι αλλάζει το { $branch }
ai-explaining = Εξηγώντας { $branch }…
ai-no-branch-to-compare-with = Δεν υπάρχει κλάδος για σύγκριση
ai-commit-or-stash-your-working-changes = Commit ή stash κάντε πρώτα τις εργασίες σας, ώστε μόνο αυτά τα commits να ανασυγκροτηθούν.

ai-recompose-commits-text =
    { $count ->
        [one] Η πιο πρόσφατη υποβολή σε αυτόν τον κλάδο αναιρείται (οι αλλαγές της παραμένουν στον φάκελο εργασίας) και συντίθεται ξανά σε νέες υποβολές με τη Μπορούμε να ελέγξουμε το αποτέλεσμα πριν την υποβολή, και η Αναίρεση επαναφέρει την αρχική υποβολή.
       *[other] Οι { $count } νεότερες υποβολές σε αυτόν τον κλάδο αναιρούνται (οι αλλαγές τους παραμένουν στον φάκελο εργασίας) και συντίθενται ξανά σε νέες υποβολές με την τεχνητή νοημοσύνη Μπορούμε να ελέγξουμε το αποτέλεσμα πριν την υποβολή και η Αναίρεση επαναφέρει τις αρχικές υποβολές.
    }

ai-recompose = Ανασυναρμολόγηση

ai-recompose-commits-title =
    { $count ->
        [one] Ανασυνδυασμός { $count } commit με AI;
       *[other] Ανασυνδυασμός { $count } commits με AI;
    }

ai-explain-working-changes = Εξηγήστε τις αλλαγές εργασίας
ai-explaining-the-working-changes = Εξηγώντας τις αλλαγές εργασίας…
ai-merging-both-sides = Συγχώνευση και των δύο πλευρών…
ai-writing-the-pull-request = Γράφοντας το αίτημα έλξης…
