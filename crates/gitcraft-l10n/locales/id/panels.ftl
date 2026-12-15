panels-ai-notes = Catatan AI ({ $count })
panels-local-branches = Cabang lokal
panels-remotes = Repositori jarak jauh
panels-worktrees = Pohon kerja
panels-stashes = Stash
panels-patches = Patch
panels-pull-requests = Pull request
panels-issues = Isu
panels-teams-and-conflict-prevention = Tim dan pencegahan konflik
panels-tags = Tag
panels-submodules = Submodul
panels-sidebar-sections = Bagian sidebar
panels-choose-which-sections-appear-and-set = Pilih bagian mana yang akan muncul dan atur urutannya. Peringatan aktif dapat membawa kembali sebuah bagian.

panels-move-section =
    { $direction ->
        [up] Pindah { $section } ke atas
       *[down] Pindah { $section } ke bawah
    }

panels-reset-to-default = Ulangi ke Default
panels-done = Selesai
panels-collapse-panel-ctrl-j = Lipat Panel (Ctrl+J)
panels-agents = Agen
panels-list = Daftar
panels-loading = Memuat…
panels-viewing = Melihat
panels-customize-sidebar-sections = Sesuaikan bagian sidebar
panels-filter-ctrl-alt-f = Filter (Ctrl + Alt + f)
panels-clean-up-local-branches = Bersihkan cabang lokal
panels-local-heading = Lokal
panels-add-a-remote = Tambahkan remote
panels-remote-heading = Jarak jauh
panels-fetch = Fetch { $remote }
panels-remote-details-for = Rincian jarak jauh untuk { $remote }
panels-open-remote = Buka Jauh: { $remote }
panels-hide-all-remote-branches = Sembunyikan semua cabang { $remote }
panels-show-all-remote-branches = Tampilkan semua { $remote } cabang
panels-remove = Buang { $remote }
panels-add-a-new-worktree = Tambah worktree baru
panels-worktrees-heading = Pohon kerja
panels-main-worktree = Pohon kerja main
panels-open-worktree = Buka pohon kerja
panels-lock-worktree = Kunci pohon kerja
panels-unlock-worktree = Buka kunci pohon kerja
panels-remove-worktree = Hapus pohon kerja
panels-remove-worktree-and-delete-branch = Buang worktree dan hapus cabang…
panels-gitflow-settings = Pengaturan Gitflow
panels-start-feature = Mulai Fitur
panels-start-hotfix = Mulai Hotfix
panels-start-release = Mulai Rilis

panels-right-click-to-finish-gitflow =
    { $kind ->
        [feature] Klik kanan untuk mengakhiri fitur ini
        [release] Klik kanan untuk menyelesaikan rilis ini
       *[hotfix] Klik kanan untuk menyelesaikan hotfix ini
    }

panels-finish = Selesaikan { $branch }
panels-stop-tracking = Berhenti melacak { $pattern }
panels-another-user = Pengguna lain
panels-you = Kau
panels-locked-by = Terkunci oleh { $owner }
panels-unlock = Buka kunci { $file }
panels-force-unlock = Buka kunci paksa
panels-force-unlock-2 = Buka kunci paksa
panels-force-unlock-this-file = Buka kunci file ini secara paksa?
panels-remove-the-git-lfs-lock-on = Buang kunci Git LFS pada { $file }?
panels-could-not-verify-git-lfs-locks = Tak dapat memverifikasi kunci Git LFS.
panels-no-patterns-tracked-yet-right-click = Belum ada pola yang dilacak. Klik kanan pada sebuah berkas untuk melacak jenisnya dengan LFS.
panels-stashes-heading = Stash
panels-patches-heading = PATCH
panels-save-uncommitted-changes-as-a-patch = Simpan perubahan yang belum di-commit sebagai patch…
panels-apply-a-patch-file = Terapkan berkas patch…
panels-share-a-private-patch = Bagikan patch pribadi…
panels-teams-heading = TIM
panels-checking-for-conflicts = Memeriksa konflik…
panels-conflict-prevention-is-off-for-this = Pencegahan konflik dimatikan untuk repositori ini.
panels-merge-target = Merge target { $target }
panels-last-checked = Terakhir diperiksa { $time }
panels-no-conflicts-in-the-committed-changes = Tidak ada konflik dalam perubahan yang sudah di-commit.
panels-potential-conflicts-in-committed-changes-pick = Potensi konflik dalam perubahan yang dimasukkan. Pilih berkas untuk membandingkan kedua tip.
panels-compare = Bandingkan
panels-compare-with = Bandingkan { $file } dengan { $target }
panels-compare-2 = Bandingkan { $file }
panels-tags-heading = Tag
panels-add-submodule = Tambah Submodul
panels-submodules-heading = Submodul
panels-this-submodule-is-in-sync-with = Submodul ini sinkron dengan repositori Anda.
panels-this-submodule-is-out-of-sync = Submodul ini tidak sinkron dengan repositori Anda.
panels-your-submodule-directory-has-not-been = Direktori submodul Anda belum diinisialisasi.
panels-this-submodule-has-a-conflict = Submodul ini memiliki konflik.
panels-inspect-submodule = Periksa submodule
panels-open-submodule = Buka submodul: { $path }
panels-initialize = Inisialisasi { $path }
panels-update = Perbarui { $path }
panels-delete-this-submodule = Hapus submodul ini
panels-remove-2 = Keluarkan
panels-remove-local-changes-must-be-committed = Hapus { $path }? Perubahan lokal harus di-commit, di-stash, atau dicadangkan terlebih dahulu.
panels-remove-this-submodule = Buang submodul ini?
panels-upstream-gone = upstream hilang
panels-hide-in-the-graph = Sembunyikan di dalam grafik
panels-show-in-the-graph = Tampilkan dalam grafik
panels-the-upstream-branch-no-longer-exists = Cabang upstream { $upstream } tidak ada lagi secara lokal. Fetch dengan pruning atau atur upstream baru.
panels-checked-out = Sudah di-checkout
panels-double-click-to-open-its-worktree = Klik dua kali untuk membuka pohon kerjanya
panels-double-click-to-check-out-and = Klik dua kali untuk memeriksa dan maju cepat cabang lokal jika terlewat
panels-double-click-to-checkout = Klik dua kali untuk checkout

panels-hide-all =
    { $what ->
        [local] Sembunyikan semua cabang lokal
        [remote] Sembunyikan semua remote
       *[tag] Sembunyikan semua tag
    }

panels-show-all =
    { $what ->
        [local] Tampilkan semua cabang lokal
        [remote] Tampilkan semua remote
       *[tag] Tampilkan semua tag
    }

panels-local = Lokal
panels-remote = Jarak jauh
panels-pull-requests-2 = Pull request
panels-teams = Tim
panels-expand-panel-ctrl-j = Kembangkan Panel (Ctrl+J)
panels-focus-section = Fokus { $section } bagian
panels-restore-sidebar-sections = Pulihkan bagian sidebar
panels-no-matching-files = Tidak ada berkas yang cocok.
panels-this-folder-is-empty = Folder ini kosong.
panels-loading-files = Memuat berkas…
panels-all-changes = Semua perubahan
panels-tracked-changes-only = Hanya perubahan yang dilacak
panels-keep-staged-changes = Pertahankan perubahan yang disiapkan
panels-untracked-files-only = Hanya berkas yang tidak dilacak
panels-include-staged-unstaged-and-untracked-files = Sertakan berkas yang di-stage, yang belum di-stage, dan yang tidak dilacak.
panels-new-untracked-files-stay-in-the = Berkas baru yang tidak dilacak tetap berada di folder kerja.
panels-stash-changes-and-new-files-while = Stash perubahan dan file baru sambil mempertahankan perubahan yang siap di-commit.
panels-leave-tracked-edits-and-the-index = Tinggalkan pengubahsuaian yang dilacak dan indeks di tempatnya.

panels-a-file-with-staged-and-unstaged =
    { "" }
    File dengan perubahan siap di-commit dan belum disiapkan muncul di kedua hitungan.

panels-discard-summary =
    { $count ->
       *[other] { $count } berkas terpengaruh
    }

    Disiapkan  { $staged }
    Belum disiapkan  { $unstaged }
    Tidak dilacak  { $untracked }{ $overlap }

    Gunakan Undo atau discard backup di Actions untuk memulihkan file.

panels-resolve-the-files-to-keep-the = Selesaikan berkas untuk menyimpan perubahan yang diterapkan kembali.
panels-stash-pop-stopped-on-conflicts = Stash pop berhenti pada konflik
panels-stash-apply-stopped-on-conflicts = Stash apply berhenti karena konflik
panels-resolve-the-files-on-the-new = Selesaikan berkas pada cabang baru.
panels-stash-branch-stopped-on-conflicts = Stash branch berhenti karena konflik
panels-pull-completed-with-autostash-conflicts = Pull selesai dengan konflik autostash
panels-the-upstream-changes-are-on-the = Perubahan upstream ada pada cabang. Selesaikan perubahan lokal yang diterapkan kembali oleh Git.
panels-other-conflicts-remain = Konflik lain tetap ada
panels-stash-conflicts-resolved = Konflik Stash diselesaikan

panels-recovery-summary =
    { $scope ->
        [stash] Jalur stash · { $unresolved } belum terselesaikan · { $staged } siap di-commit · { $unstaged } belum disiapkan
       *[conflict] Jalur konflik · { $unresolved } belum terselesaikan · { $staged } siap di-commit · { $unstaged } belum disiapkan
    }

panels-retained-stash = Stash yang disimpan · { $sha }· { $message }
panels-check-stashes-for-the-copy-git = Periksa Stashes untuk salinan Git yang disimpan setelah konflik.
panels-the-original-stash-is-absent-from = Stash asli tidak ada dalam daftar stash saat ini.
panels-review-resolved-stash-paths = Tinjau { $count } jalur yang terpecahkan dan perubahan lain yang diterapkan kembali sebelum melakukan commit atau menghapus stash.
panels-review-stash = Tinjau Stash
panels-dismiss = Tolak
panels-partially-staged = Disiapkan sebagian
panels-partially-staged-2 = { $path } (Disiapkan sebagian)

panels-partially-staged-this-file-has-staged =
    { "" }
    Sebagian siap di-commit · File ini memiliki perubahan siap di-commit dan belum disiapkan.

panels-collapse-all = Lipat Semua
panels-expand-all = Kembangkan Semua
panels-file-changes-in-working-directory = { $count } perubahan berkas dalam direktori kerja
panels-view-changes = Lihat Perubahan
panels-back-to-history = Kembali ke Sejarah
panels-move-to-bottom = Pindah ke bawah
panels-move-to-right = Pindah ke kanan
panels-recompose-with-ai = Recompose dengan AI
panels-sorted-by-path-click-to-sort = Diurutkan berdasarkan path (klik untuk mengurutkan berdasarkan status)
panels-sorted-by-status-click-to-sort = Diurutkan berdasarkan status (klik untuk mengurutkan berdasarkan path)
panels-path = Jalur
panels-tree = Pohon
panels-resolve-the-conflicts-or-abort-the = Selesaikan konflik atau batalkan operasi sebelum mengabaikan perubahan.
panels-checking-discard = Memeriksa perubahan untuk dibuang…
panels-review-discard = Tinjau buang
panels-discard-all = Buang Semua
panels-discard-all-changes = Buang semua perubahan?
panels-cannot-preview-discard = Tak bisa membuang pratinjau
panels-check-again = Periksa Lagi
panels-close = Tutup
panels-pulled-branch = Cabang yang di-pull
panels-stashed-local-changes = Perubahan lokal di-stash
panels-current-changes = Perubahan saat ini
panels-stashed-changes = Perubahan dalam stash
panels-discard-all-changes-2 = Buang semua perubahan
panels-file-changes-on-branch = { $count } perubahan berkas pada
panels-compose-commits-with-ai = Komposisi commit dengan AI
panels-conflicts-in-progress = Konflik sedang berlangsung
panels-file-conflicts-were-found = { $count } konflik berkas ditemukan
panels-conflicted-files = Berkas yang Berkonflik ({ $count })
panels-mark-all-resolved = Tandai Semua Selesai
panels-current = Saat ini
panels-incoming = Masuk
panels-take-current = Gunakan versi saat ini ({ $branch })
panels-take-incoming = Gunakan versi masuk ({ $branch })
panels-open-in-the-merge-tool = Buka dalam alat penggabungan
panels-mark-resolved = Tandai selesai
panels-filter-changed-files = Filter berkas yang berubah
panels-clear = Bersihkan
panels-files-shown-of-total = { $label } ({ $shown } dari { $total })
panels-unstaged-files = Berkas belum disiapkan
panels-stage-all-including-hidden = Siapkan semua perubahan, termasuk file yang disembunyikan oleh filter
panels-stage-all = Siapkan semua
panels-stage-all-changes = Siapkan semua
panels-no-unstaged-changes = Tidak ada perubahan yang belum disiapkan
panels-no-unstaged-files-match-the-filter = Tidak ada berkas yang belum disiapkan yang cocok dengan filter
panels-working-directory-clean = Direktori kerja bersih
panels-stage-file = Siapkan berkas
panels-staged-files = Berkas siap di-commit
panels-unstage-all-including-hidden = Batalkan penyiapan semua perubahan, termasuk file yang disembunyikan oleh filter
panels-unstage-all = Batalkan semua persiapan
panels-unstage-all-changes = Batalkan semua persiapan
panels-unstage-file = Batalkan persiapan berkas
panels-no-staged-files-match-the-filter = Tidak ada berkas staged yang cocok dengan filter
panels-commit = Commit
panels-patch = Patch
panels-stash = Stash
panels-amend-previous-commit-option = Ubah commit sebelumnya
panels-generate-a-commit-message-with-ai = Menciptakan pesan commit dengan AI
panels-review-ai-context = Tinjau Konteks AI…
panels-could-not-generate-a-commit-message = Tidak dapat menghasilkan pesan commit. { $error }
panels-copy-error = Galat menyalin
panels-ai-settings = Pengaturan AI
panels-share-your-uncommitted-changes-as-a = Bagikan perubahan yang belum di-commit Anda sebagai file .patch, tanpa mendorong cabang. File yang tidak dilacak harus disiapkan terlebih dahulu. Siapa pun dapat menerapkannya dengan GitCraft atau git apply.
panels-stash-title = Judul stash
panels-name-the-stash-with-ai = Beri nama stash dengan AI
panels-commit-options = Opsi commit
panels-compose-with-ai = Komposisikan dengan AI
panels-split-your-changes-into-focused-commits = Pisahkan perubahan Anda menjadi commit yang terfokus dengan AI
panels-explain-the-working-changes-with-ai = Jelaskan perubahan kerja dengan AI
panels-unavailable = Tidak tersedia
panels-git-default-key = Kunci default Git
panels-off = Mati
panels-author = Pengarang · { $author }
panels-this-amend-keeps-as-the-author = Amend ini mempertahankan { $author } sebagai penulis.
panels-signing = Menandatangani · { $signing }

panels-effective-git-signing-configuration-for-this =
    Konfigurasi tanda tangan Git yang efektif untuk worktree ini
    { $signing }

panels-reading-git-identity = Membaca identitas Git…
panels-push-after-committing = Push setelah commit
panels-co-authors = Ko-penulis:
panels-adds-a-co-authored-by-line = Menambahkan baris Co-authored-by untuk setiap orang (pisahkan beberapa nama dengan koma)
panels-name-email = Nama <email>, …
panels-skip-git-hooks = Lewati Git hooks
panels-add-a-signed-off-by-trailer = Tambahkan trailer Signed-off-by menggunakan identitas Git Anda
panels-sign-off-dco = Tambahkan pernyataan asal (DCO, Signed-off-by)
panels-amend-message-only = Hanya mengubah pesan
panels-staged-unstaged-stay = { $staged } siap di-commit · { $unstaged } belum disiapkan tetap
panels-commit-includes-the-staged-changes-unstaged = Commit mencakup perubahan yang siap di-commit. Edit yang belum disiapkan dan berkas yang tidak dilacak tetap di folder kerja.
panels-scope = Skop
panels-waiting-for-git = Menunggu Git
panels-no-tracked-changes-for-a-patch = Tidak ada perubahan yang dilacak untuk patch
panels-save-patch = Simpan Patch
panels-no-changes-in-this-scope = Tidak ada perubahan pada skop ini
panels-stash-changes-to-files = Perubahan Stash ke { $count } Berkas
panels-resolve-conflicts-to-commit = Selesaikan { $count } Konflik untuk Dikomit
panels-commit-and-merge = Commit dan Gabungkan
panels-no-changes-to-commit = Tidak ada Perubahan pada Commit
panels-stage-files-to-commit = Siapkan Berkas untuk di-commit
panels-type-a-message-to-commit = Ketik Pesan untuk Commit
panels-amend-previous-commit = Ubah Kommit Sebelumnya
panels-amend-previous-commit-and-push = Ubah Kommit dan Push Sebelumnya
panels-commit-changes-to-files = Kommit Perubahan ke { $count } Berkas
panels-commit-changes-to-files-and-push = Kommit Perubahan ke { $count } Berkas dan Push
panels-wait-for-the-running-commit-to = Tunggu sampai commit yang berjalan selesai sebelum commit lagi.
panels-resolve-and-stage-every-conflicted-file = Selesaikan dan siapkan setiap berkas yang berkonflik sebelum melakukan commit.
panels-amend-a-published-commit = Mengubah commit yang dipublikasikan?
panels-this-commit-is-already-on-its = Commit ini sudah ada di cabang upstream-nya. Mengubahnya akan mengubah ID-nya dan mungkin memerlukan force push.
panels-amend-commit = Ubah commit
panels-filter-visible-files = Saring berkas yang terlihat
panels-retry-folder-load = Coba muat folder lagi
panels-submodule-at = Submodule pada { $commit }
panels-this-path-contains-bytes-outside-utf = Path ini berisi byte di luar UTF-8 dan tidak dapat dibuka.
panels-loading-commit = Memuat commit…
panels-commit-label = Commit:
panels-copy-commit-sha = Salin commit sha
panels-close-esc = Tutup (Esc)
panels-explain-this-commit-with-ai = Jelaskan commit ini dengan AI
panels-verified-signature = Tandatangan yang diverifikasi
panels-bad-signature = Tandatangan yang buruk
panels-valid-signature-unknown-trust = Tandatangan yang valid, kepercayaan tidak diketahui
panels-expired-signature = Tandatangan telah habis masa berlakunya
panels-signature-key-expired = Kunci tanda tangan telah habis masa berlakunya
panels-signature-key-revoked = Kunci tanda tangan dicabut
panels-signature-could-not-be-checked = Tanda tangan tidak dapat diperiksa
panels-authored-date = dibuat oleh { $date }
panels-based-on = Berdasarkan
panels-parent = Induk
panels-more-parents = +{ $count } lagi
panels-compare-with-2 = Bandingkan dengan
panels-parent-2 = Orangtua { $number } · { $sha }
panels-delete-reviewed-stash = Hapus Stash yang Diperiksa
panels-delete-the-saved-copy-after-reviewing = Hapus salinan yang disimpan setelah meninjau berkasnya
panels-resolve-the-conflicts-first = Selesaikan konflik terlebih dahulu
panels-modified-count = { $count } diubah
panels-added-count = + { $count } ditambahkan
panels-deleted-count = − { $count } dihapus
panels-files = Berkas
panels-include-unchanged-files = Tampilkan berkas yang tidak berubah
panels-browse-every-file-in-this-commit = Telusuri setiap berkas dalam commit ini, termasuk berkas yang tidak diubahnya
panels-loading-files-2 = Memuat berkas…
panels-no-file-changes-to-show = Tidak ada perubahan berkas yang akan ditampilkan.
panels-the-stash-or-conflict-state-changed = Status stash atau konflik berubah. Periksa lagi sebelum menghapus.
panels-delete-the-saved-stash-after-reviewing = Hapus stash { $sha } ({ $message }) yang disimpan setelah meninjau berkas yang diterapkan kembali?
panels-delete-reviewed-stash-2 = Hapus stash yang telah ditinjau?
panels-delete-stash = Hapus Stash
panels-resolve-the-current-conflicts-before-deleting = Selesaikan konflik saat ini sebelum menghapus stash yang disimpan.
panels-compare-with-upstream = Bandingkan dengan upstream
panels-viewing-diff-between-a-commit-and = Melihat diff antara commit dan WIP
panels-combined-changes = Perubahan gabungan
panels-viewing-diff-between-2-commits = Melihat diff antara 2 commit
panels-close-comparison-esc = Tutup perbandingan (Esc)
panels-from = Dari
panels-to = Ke
panels-working-directory = Direktori kerja
panels-copy = Salinan { $sha }
panels-the-upstream-is-a-local-branch = Upstream adalah cabang lokal.
panels-comparison-uses-a-snapshot-of-fetch = Perbandingan menggunakan snapshot dari { $remote }. Status Fetch saat diminta: { $status }
panels-swap-endpoints = Swap titik akhir
panels-files-changed = { $count } berkas diubah
panels-clear-selection-esc = Pilih jelas (Esc)
panels-selected-commit-actions = Aksi commit yang dipilih
panels-interactive-rebase = Rebase Interaktif
panels-drop-commits = Buang { $count } commit
panels-commits-selected = { $count } commits dipilih
panels-select-consecutive-commits-to-see-their = Pilih commit berturut-turut untuk melihat perubahan gabungan mereka.
panels-commit-summary = Ringkasan commit
panels-description = Deskripsi
panels-no-spelling-suggestions = Tidak ada saran ejaan
