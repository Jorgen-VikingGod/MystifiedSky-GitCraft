diff-unstaged = Nepregătite
diff-staged = Pregătite
diff-working-folder = Folder de lucru
diff-copy-previous-path = Copierea traseului anterior
diff-previous-path = Calea anterioară
diff-copy-current-path = Copiază calea curentă
diff-current-path = Calea curentă
diff-size-gib = { $size } GiB
diff-size-mib = { $size } MiB
diff-size-kib = { $size } KiB

diff-size-bytes =
    { $count ->
        [one] { $count } octet
        [few] { $count } octeți
       *[other] { $count } octeți
    }

diff-cached-locally = Cached local
diff-download-required = Descărcare necesară
diff-git-lfs-status-unavailable = Starea Git LFS indisponibilă
diff-git-lfs-object = Obiect Git LFS
diff-object = Obiectul { $oid }
diff-object-2 = Obiectul { $old } → { $oid }
diff-install-or-enable-git-lfs-to = Instalați sau activați Git LFS pentru a recupera obiectul stocat.
diff-the-working-file-contains-a-pointer = Fișierul de lucru conține un indicator. Descărcați obiectul înainte de a-l restaura.
diff-gitcraft-could-not-verify-this-pointer = GitCraft nu a putut verifica acest pointer împotriva fișierului pregătit și commitat. Verifică acele versiuni și orice extensii Git LFS.
diff-restore-the-working-file-to-replace = Restaurați fișierul de lucru pentru a înlocui indicatorul său cu conținutul din cache.
diff-download-this-revisions-object-to-the = Descărcați obiectul acestei revizii în cache-ul local.
diff-the-object-is-available-in-the = Obiectul este disponibil în cache pentru această revizuire.
diff-download-object = Descarcă obiectul
diff-restore-working-file = Restaurarea fișierului de lucru
diff-reveal-working-file = Afișează fișierul de lucru
diff-file-exceeds-the-preview-limit = Fișierul depășește limita de previzualizare de { $limit }
diff-binary-file = Fișier binar
diff-after = După
diff-before = Înainte
diff-load-preview-up-to-20-mib = Previzualizare încărcare (până la 20 MiB)
diff-the-file-no-longer-matches-the = Fișierul nu mai corespunde previzualizării codificării. Revizuiți formatul din nou înainte de salvare.
diff-encoding = Codare
diff-keep-current-encoding = Păstrează codificarea curentă
diff-utf-8-with-bom = UTF-8 cu BOM
diff-line-endings = Finaluri de linie
diff-keep-normal-save-behavior = Păstrați comportamentul normal de salvare
diff-convert-all-to-lf = Convertește tot în LF
diff-convert-all-to-crlf = Convertește tot în CRLF

diff-only-the-line-endings-changed =
    Doar sfârșitul liniei a fost schimbat. Fiecare linie este afișată nemodificată.
    { $old ->
        [crlf] CRLF
        [lf] LF
       *[mixed] CRLF și LF amestecate
    } → { $new ->
        [crlf] CRLF
        [lf] LF
       *[mixed] CRLF și LF amestecate
    }

diff-preview = Previzualizare
diff-review-file-format = Formatul de fișier de revizuire
diff-file-format-preview-unavailable = Previzualizarea formatului fișierului indisponibilă

diff-file-format-summary =
    { $file }

    Decodificator depozit · { $decoder }
    Rânduri editor nou · { $editor_endings }

    Pe disc
    { $original_encoding } · { $original_lines } · { $original_bytes ->
        [one] { $original_bytes } octet
        [few] { $original_bytes } octeți
       *[other] { $original_bytes } de octeți
    }

    După salvare
    { $output_encoding } · { $output_lines } · { $output_bytes ->
        [one] { $output_bytes } octet
        [few] { $output_bytes } octeți
       *[other] { $output_bytes } de octeți
    }

diff-preview-file-format = Formatul fișierului de previzualizare
diff-save-reviewed-format = Salvați formatul revizuit
diff-the-editor-changed-review-the-file = Editorul s-a schimbat. Revizuiți din nou formatul fișierului.
diff-saved = Salvat { $name } ori
diff-save-this-file-as-utf-8 = Salvează acest fișier ca UTF-8?
diff-the-current-encoding-cannot-represent-every = Codarea curentă nu poate reprezenta fiecare caracter. Fișierul original nu este modificat. Veți dori să convertiți acest fișier în UTF-8 cu o marcă de ordinul octetului pentru a păstra textul?
diff-save-as-utf-8 = Salvare ca UTF-8
diff-some-bytes-could-not-be-decoded = Unii octeți nu au putut fi decodați. Alegeți codificarea corectă a depozitului înainte de editare.
diff-back-to-commit-details-esc = Înapoi la detaliile de commit (Esc)
diff-back-to-comparison-esc = Înapoi la comparare (Esc)
diff-back-to-working-changes-esc = Înapoi la modificările de lucru (Esc)
diff-unstage-file = Anulează pregătirea fișierului
diff-stage-file = Pregătește fișierul
diff-binary = Binar
diff-previous-change = Modificare anterioară
diff-next-change = Următoarea modificare
diff-previous-change-shortcut = Modificare anterioară ({ $shortcut })
diff-next-change-shortcut = Următoarea modificare ({ $shortcut })
diff-diff-view = Vizualizare Diff
diff-file-view = Vizualizare fișier
diff-hunk-view = Vedere de Hunk
diff-inline-view = Vizualizare în linie
diff-split-view = Vizualizare divizată
diff-diff-display-settings = Setări de afișare Diff
diff-display = Afișare
diff-word-wrap = Încetare cuvinte
diff-moved-to-line = Mutat la linia { $line }
diff-moved-from-line = Mutat de la linia { $line }
diff-collapse-unchanged-lines = Restrânge liniile neschimbate

diff-show-hidden-unchanged-lines =
    { $count ->
        [one] Afișează 1 linie neschimbată
        [few] Afișează { $count } linii neschimbate
       *[other] Afișează { $count } de linii neschimbate
    }

diff-diff-options = Opțiuni Diff
diff-whitespace = Spațiere
diff-show-all-whitespace-changes = Arată toate modificările de spațiu alb
diff-ignore-whitespace-at-line-ends = Ignoră spațiile albe la sfârșitul liniei
diff-ignore-changes-in-indentation-and-spacing = Ignorarea modificărilor de indentare și spațiere
diff-ignore-all-whitespace = Ignoră toate spațiile albe
diff-line-matching = Potrivirea liniilor
diff-algorithm-git-default = Default Git
diff-algorithm-myers = Myers.
diff-algorithm-minimal = Minimal
diff-algorithm-patience = Răbdare.
diff-algorithm-histogram = Histogramă
diff-context-lines = Linii de context
diff-reset-diff-options = Resetează opțiunile de diferențiere
diff-preview-the-markdown = Previzualizați Markdown
diff-show-the-markdown-code = Afișează codul Markdown
diff-find-in-file = Găsește în fișier
diff-lfs-locked-by-you = LFS blocat de dvs.
diff-another-user = alt utilizator
diff-lfs-locked-by = LFS blocat de { $owner }
diff-could-not-verify-lfs-lock = Nu s-a putut verifica blocarea LFS
diff-checking-lfs-lock = Verificarea blocării LFS…
diff-lfs-read-only = LFS doar în citire
diff-lock-file = Blochează fișierul
diff-edit-in-working-directory = Editează în directorul de lucru
diff-edit-this-file = Editează acest fișier
diff-edit-the-working-folder-copy-of = Editează copia folderului de lucru a acestui fișier
diff-save-changes = Salvează modificările
diff-save-ctrl-s = Salvează (Ctrl+S)
diff-cancel = Anulează
diff-review-format = Formatul de revizuire…
diff-blame = Blame
diff-history = Istoric
diff-open-the-current-file-in-your = Deschide fișierul curent în editorul configurat
diff-open-working-copy = Deschide copia de lucru
diff-this-file-does-not-exist-in = Acest fișier nu există în directorul de lucru.
diff-loading = Se încarcă…
diff-this-diff-exceeded-the-hunk-limit = Acest diff a depășit limita de fragmente. Arată comparația completă cu acțiunile la nivel de fișier.
diff-find-in-modified = Găsește în Modified
diff-find-in-original = Găsiți în Original
diff-comparing = Comparare…
diff-loading-diff = Se încarcă diff…
diff-no-text-changes-to-show = Nu se afișează modificări de text.

diff-show-unchanged-lines-above =
    { $count ->
        [one] Arată încă 1 linie neschimbată de mai sus
        [few] Arată încă { $count } linii neschimbate de mai sus
       *[other] Arată încă { $count } de linii neschimbate de mai sus
    }

diff-show-unchanged-lines-below =
    { $count ->
        [one] Arată încă 1 linie neschimbată
        [few] Arată încă { $count } linii neschimbate
       *[other] Arată încă { $count } de linii neschimbate
    }

diff-stage-hunk = Pregătește blocul

diff-stage-lines =
    { $count ->
        [one] Stage { $count } Linia
        [few] Stage { $count } Linii
       *[other] Stage { $count } Linii
    }

diff-discard-hunk = Aruncă Hunk

diff-discard-lines =
    { $count ->
        [one] Discard { $count } Linia
        [few] Discard { $count } Linii
       *[other] Discard { $count } Linii
    }

diff-stash-hunk = Pune blocul de modificări în stash
diff-stash-selected-lines = Stash Linii Selectate
diff-unstage-hunk = Scoate blocul de modificări din index

diff-unstage-lines =
    { $count ->
        [one] Unstage { $count } Linia
        [few] Unstage { $count } Linii
       *[other] Unstage { $count } Linii
    }

diff-stash-lines =
    { $count ->
        [one] Stash { $count } linie
        [few] Stash { $count } linii
       *[other] Stash { $count } de linii
    }

diff-select-all-changes-in-hunk = Selectează toate modificările din Hunk
diff-clear-line-selection = Curăță Selecția de Linie

diff-copy-lines =
    { $count ->
        [one] Copiere { $count } linie
        [few] Copiază { $count } linii
       *[other] Copiază { $count } de linii
    }

diff-copy-hunk = Copiază-l pe Hunk
diff-revert-hunk-in-working-tree = Revertează Hunk în Arborele de lucru

diff-revert-lines-in-working-tree =
    { $count ->
        [one] Revert { $count } Linia în Arbor
        [few] Revert { $count } Linii în Arbor
       *[other] Revert { $count } Linii în Arbor
    }

diff-apply-the-inverse-of-this-hunk = Aplicați inversul acestei bucăți în directorul de lucru

diff-discard-lines-confirm =
    { $count ->
        [one] Discard { $count } linie?
        [few] Discard { $count } linii?
       *[other] Discard { $count } linii?
    }

diff-discard-this-hunk = Discard acest hunk?
diff-discard = Renunță la modificări
diff-these-changes-are-removed-from-the = Aceste modificări sunt eliminate din folderul de lucru, dar le puteți aduce înapoi cu Anulare.

diff-fold-line =
    { $action ->
        [unfold] Deschide linia { $line }
       *[fold] Linia de pliere { $line }
    }

diff-go-to-sticky-line = Mergi la linia { $line }
diff-fold-all = Pliază tot
diff-unfold-all = Dezfășură Tot
diff-side-by-side = Lângă Lângă
diff-swipe = Glisare
diff-onion-skin = Piele de ceapă
diff-difference = Diferență
diff-image-view = Imagine
diff-swipe-position = Poziția glisării
diff-swipe-how-to = Glisați pentru a muta separatorul, țineți apăsat Shift și trageți pentru a panorama, sau focusați-l și folosiți tastele cu săgeți.
diff-needs-both-versions = Necesită ambele versiuni
diff-fit = Ajustează
diff-actual-size = Dimensiunea reală
diff-show-one-image-pixel-per-screen = Afișează un pixel de imagine pe pixel de ecran
diff-linked-zoom = Zoom Legat
diff-after-opacity = După Opacitate
diff-drag-to-pan-both-images = Trageți pentru a panorama ambele imagini
diff-drag-to-pan = Trageți pentru a panorama
diff-image-sensitivity = Sensibilitate
diff-image-sensitivity-tip = Cât de diferit trebuie să fie un pixel pentru a fi considerat modificat. O valoare mai mică este mai strictă.
diff-comparing-images = Comparare imagini…
diff-image-pixels-changed =
    { $count ->
        [one] { $count } pixel modificat ({ $percent }%)
        [few] { $count } pixeli modificați ({ $percent }%)
       *[other] { $count } de pixeli modificați ({ $percent }%)
    }
diff-images-identical = Imaginile sunt identice.
diff-image-different-sizes = Imaginile au dimensiuni diferite; zonele din afara suprapunerii se consideră modificate.
diff-image-compared-reduced = Comparate la o dimensiune redusă.
diff-could-not-compare-images = Nu am putut compara aceste imagini: { $error }
diff-image-too-large = { $width } × { $height } pixeli sunt prea mulți pentru a fi randați
diff-no-image = Nici o imagine
diff-loading-image = Se încarcă imaginea…
diff-could-not-preview-this-image = Nu am putut previzualiza această imagine
diff-json-syntax-error = Eroare de sintaxă JSON. { $error }
diff-synchronize-scrolling = Sinchronează Derularea
diff-resize-comparison-panes = Redimensionarea panourilor de comparare
diff-original = Original
diff-modified = Modificat
diff-cursor-undo = Anulează Cursor
diff-cursor-redo = Reîntoarce Cursor
diff-copy-with-syntax-highlighting = Copiere cu evidențierea sintaxei
diff-previous = Anterior
diff-previous-match-shift-enter = Meciul anterior (Shift+Enter)
diff-next = Următorul
diff-next-match-enter = Următorul meci (Enter)
diff-match-case = Caz de meci
diff-word = Cuvânt
diff-match-whole-word = Potrivește cuvântul întreg
diff-use-regular-expression = Utilizarea expresiilor regulate
diff-invalid-regular-expression = Expresie regulată nevalidă
diff-no-matches = Nu există meciuri
diff-close-find = Închideți căutarea
diff-go-to-line-hint = Linie (1-{ $lines }) sau linie:coloană
diff-enter-a-line-from-1-to = Introduceți o linie de la 1 la { $lines }
diff-close-go-to-line = Închide Mergi la Line
diff-open-a-text-file-to-go-to = Deschiderea unui fișier text pentru a merge la o linie
diff-replace = Înlocuiește
diff-show-replacement-controls = Afișarea comenzilor de înlocuire
diff-replace-with = Înlocuiește cu
diff-replace-match = Înlocuiește meciul
diff-replace-all = Înlocuiește tot
diff-the-result-would-be-larger-than = Rezultatul ar fi mai mare de 8 MiB, deci nimic nu a fost înlocuit.
diff-copy = Copiază
diff-select-all = Selectează tot
diff-diff-overview = Prezentare generală Diff
diff-minimap = Minihartă
diff-minimap-status = Pe stânga, semne verzi indică adăugări, semne albastre indică modificări și semne roșii indică ștergeri. Cele două coloane din dreapta arată modificările pregătite întâi și modificările nepregătite ulterior.
diff-gutter-staged = Modificare pregătită. Click dreapta pentru a dezstaja hunk-ul.
diff-gutter-unstaged = Modificare nepregătită. Click dreapta pentru acțiuni pe hunk.
diff-gutter-hunk = Bloc { $number }
diff-more-unicode-characters-in-this-file = Mai multe caractere Unicode în acest fișier. Afișează primele 1.000 de rezultate.
diff-invisible-unicode-character-u = Caracter Unicode invizibil U+{ $code }
diff-unicode-character-u-resembles = Caracterul Unicode U+{ $code } seamănă cu { $other }
diff-unicode-character-u-resembles-u = Caracterele Unicode U+{ $code } se aseamănă cu U+{ $other }
diff-outline = Contur
diff-filter-symbols = Filtrează declarațiile și titlurile
diff-outline-empty = Nu se potrivesc declarații sau titluri.
diff-outline-limit = Se afișează rezultatele din primele { $count } intrări.
diff-outline-entry = { $line }  { $label }
diff-search-every-line = Toate liniile
diff-search-deletions = Linii eliminate
diff-search-additions = Linii adăugate
diff-search-context = Linii neschimbate
diff-inline-blame = Blame în linie
diff-inline-blame-paused = Blame inline este suspendat în timp ce acest fișier are modificări nesalvate.
diff-inline-blame-stale = Blame nu mai corespunde acestui fișier. Reîmprospătați diff pentru a încerca din nou.
diff-json-compare = Compară valorile JSON
diff-json-invalid = Ambele versiuni trebuie să conțină JSON valid. Folosiți text diff pentru a revizui aceste modificări.
diff-json-same = Valorile JSON parseate se potrivesc. Verifică diferența textului pentru chei duplicate și diferențe de precizie a numărului.
diff-json-shortened = ... Deschide diferența textului pentru a revizui modificările rămase.

diff-json-result =
    Fiecare cale arată valoarea anterioară (-) și noua valoare (+). Matricele folosesc poziția, iar cheile duplicate folosesc ultima valoare.

    { $changes }

diff-external-update = Fișierul s-a modificat în afara GitCraft sau nu a putut fi verificat. Verificați versiunea de disc înainte de salvare.
diff-copy-unsaved = Copierea textului nesalvat
diff-reload-working = Reîncărcare din Disk
diff-format-buffer = Formatare cu instrument extern
diff-formatter-error = Formatarea a eșuat
diff-formatter-unchanged = Formatorul a returnat același text.
diff-formatter-title = Previzualizarea textului formatat
diff-formatter-review = Revizuiți textul formatat. Aplicarea acestuia modifică schița. Salvați separat pentru a scrie fișierul.
diff-formatter-apply = Aplică la Draft
diff-formatter-final-newline = Prezentul liniei noi finale
diff-formatter-no-final-newline = fără noua linie finală
diff-formatter-endings = LF × { $lf }, CRLF × { $crlf }, { $final_break }
diff-formatter-endings-before = Finaluri de linie curente: { $details }
diff-formatter-endings-after = Sfârșituri de linie formatate: { $details }
diff-ignore-blank-lines = Ignoră modificările liniilor goale
diff-character-marks = Evidențiați caracterele modificate în cuvinte
diff-recovery-found = GitCraft a găsit o ciornă nesalvată pentru acest fișier. Restaurarea acesteia lasă fișierul pe disc neschimbat.
diff-recovery-restore = Restabilește Draft
diff-recovery-remove = Ștergeți schița salvată
diff-recovery-unavailable = Backup-ul draft-ului nu este disponibil. O altă fereastră poate edita acest fișier, sau backup-ul nu a putut fi scris.
diff-recovery-conflict = Fișierul de pe disc s-a schimbat. Copiați textul de mai jos înainte de a închide această schiță. GitCraft va păstra versiunea de pe disc.
diff-recovery-loading = Verificare draft nesalvat…
diff-recovery-cleanup = GitCraft nu a putut elimina copia de rezervă. Redeschideți fișierul pentru a revizui schița salvată sau încercați să o ștergeți din nou.
diff-recovery-retry = Reîncercare Backup Draft
diff-structure-title = Modificări structurale în { $file }
diff-structure-limit = Comparați fișiere de până la 1 MiB pe versiune.
diff-compare-toml = Compară valorile TOML
diff-compare-json-lines = Compară linii JSON
diff-compare-blocks = Compară Declarațiile
diff-json-lines-invalid = Fiecare linie din ambele fișiere trebuie să conțină o valoare JSON.

diff-json-lines-result =
    Primul număr de cale este indexul înregistrării, începând de la zero. Valorile anterioare folosesc - și valorile noi folosesc +. Cheile duplicate folosesc ultima valoare.

    { $changes }

diff-toml-limit = Există prea multe intrări TOML sau căile lor sunt prea lungi. Folosiți în schimb text diff.
diff-toml-invalid = Ambele versiuni trebuie să conțină TOML valid.
diff-toml-same = Valorile TOML analizate se potrivesc. Comentariile și ordinea cheilor sunt ignorate.

diff-toml-result =
    Fiecare cale afișează valoarea anterioară (-) și noua valoare (+). Indicii matricei încep de la zero.

    { $changes }

diff-structure-source-limit = Compară până la 20000 de linii pe versiune cu maximum 2000 de byte pe linie.
diff-structure-no-blocks = Nu au fost recunoscute blocuri numite. Verificați diff-ul textului.
diff-structure-order = Ordinea declarațiilor s-a schimbat.
diff-structure-other = Textul sau aspectul din afara blocurilor recunoscute s-au schimbat.
diff-structure-same-blocks = Declarațiile recunoscute se potrivesc. Verificați textul diff pentru detalii.

diff-structure-blocks =
    Intervalele de linii anterioare (-) și noi (+) pentru declarațiile modificate. Acest rezumat recunoaște blocuri numite cu o brace deschisă pe linia declarației. Comparează textul lor, inclusiv formatarea.

    { $changes }

diff-hunk-only-line-endings =
    S-au schimbat doar sfârșiturile de linie.
    { $old ->
        [crlf] CRLF
        [lf] LF
       *[mixed] CRLF și LF amestecate
    } → { $new ->
        [crlf] CRLF
        [lf] LF
       *[mixed] CRLF și LF amestecate
    }
