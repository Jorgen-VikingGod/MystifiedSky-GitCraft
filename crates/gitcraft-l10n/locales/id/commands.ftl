commands-select-a-commit-before-creating-a = Pilih commit sebelum membuat tag.
commands-git-signs-all-tags = Git menandatangani semua tag
commands-git-signs-annotated-tags = Tag tanda tangan Git yang dianotasi
commands-git-tag-signing-is-off = Tanda tangan tag Git dimatikan
commands-gits-default-key = Kunci default Git

commands-commit-signing-on-open =
    Commit { $sha }
    { $summary }

    Menandatangani saat terbuka · { $signing }

commands-the-local-branch-is-no-longer = Kantor cabang lokal { $name } tidak lagi tersedia.
commands-has-no-upstream-branch-configured = { $name } tidak memiliki cabang upstream yang dikonfigurasi.
commands-the-upstream-is-missing-locally-fetch = { $upstream } upstream tidak ditemukan secara lokal. Fetch dari remote-nya atau perbarui upstream cabang.
commands-unresolved-gitlink-conflict = Konflik gitlink yang belum terpecahkan
commands-no-checkout = Tidak ada checkout
commands-checkout-has-local-changes = Checkout memiliki perubahan lokal
commands-checkout-is-clean = Checkout bersih
commands-checkout-status-unavailable = Status Checkout tidak tersedia

commands-path-configured-url-recorded-in-parent =
    Jalur { $file }
    URL Terkonfigurasi { $url }

    Tercatat di HEAD induk { $recorded }
    Disiapkan di indeks induk { $staged }
    Checkout { $checked_out }
    { $status }

commands-submodule-details = Rincian Submodul
commands-leave-empty-to-inspect-only = Biarkan kosong untuk inspeksi saja
commands-new-remote-url = URL jauh baru
commands-close = Tutup
commands-review-url-change = Periksa Perubahan URL
commands-git-will-also-synchronize-the-remote = Git juga akan menyensor URL jauh untuk submodul yang terdaftar ini.
commands-git-will-use-the-new-url = Git akan menggunakan URL baru berikutnya submodul ini diinisial.

commands-gitmodules-submodule-url-current-new-the =
    { "." }gitmodules · submodule.{ $name }.url

    Saat ini
    { $url }

    Baru
    { $new_url }

    { $sync }
    Revisi yang tercatat dan berkas kerja tetap seperti adanya.

commands-review-submodule-url-change = Tinjau perubahan URL submodul
commands-update-url = Perbarui URL
commands-copied-to-clipboard = Disalin ke clipboard

commands-name-already-exists =
    { $kind ->
        [branch] Kantor cabang { $name } sudah ada.
       *[tag] Tag { $name } sudah ada.
    }

commands-create-branch-2 = Buat cabang
commands-create-branch-here = Buat cabang di sini
commands-branch-name = Nama cabang
commands-create-annotated-tag = Buat tag beranotasi
commands-create-tag-2 = Buat tag
commands-reading-the-target-commit-and-tag = Membaca pengaturan commit dan tag tanda tangan target…
commands-annotation-message = Pesan anotasi
commands-annotation-message-optional = Pesan anotasi (opsional)
commands-tag-name = Nama tag
commands-enter-an-annotation-message = Masukkan pesan anotasi.
commands-new-branch-name = Nama cabang baru
commands-rename = Namakan Semula { $name }
commands-rename-2 = Ganti nama
commands-create-branch-from-stash = Buat cabang dari stash
commands-stash-changes-and-keep-staged = Buat stash dan pertahankan perubahan yang disiapkan
commands-stash-untracked-files-only-2 = Simpan hanya berkas yang tidak dilacak ke stash
commands-stash-changes = Stash perubahan
commands-stash-title-optional = Judul stash (opsional)
commands-set-an-upstream-branch-before-pulling = Tetapkan cabang upstream sebelum menarik.
commands-choose-the-remote-branch-this-local = Pilih cabang remote dari mana cabang lokal ini harus pull.
commands-choose-upstream = Pilih upstream
commands-set-an-upstream-branch = Tetapkan cabang upstream?
commands-compare-with-upstream = Bandingkan dengan upstream
commands-reading-the-local-and-upstream-branch = Membaca tip cabang lokal dan upstream…
commands-fetch-a-remote-to-list-its = Fetch remote untuk mencantumkan cabangnya.
commands-stop-tracking = Hentikan pelacakan
commands-remote-branch-2 = Branch jauh
commands-choose-an-upstream-for = Pilih upstream untuk { $branch }.
commands-authors = Pengarang
commands-name-or-email-one-per-line = Nama atau alamat email, satu per baris
commands-committer-date-from-utc = Tanggal committer dari (UTC)
commands-committer-date-through-utc = Tanggal committer hingga (UTC)
commands-file-or-folder-path = Path berkas atau folder
commands-changes-containing = Perubahan yang berisi
commands-added-or-removed-lines-matching-a = Baris ditambahkan atau dihilangkan yang cocok dengan ekspresi reguler
commands-added-or-removed-text = Teks ditambahkan atau dihapus
commands-content-search = Cari isi
commands-filter-commit-history = Sejarah commit filter
commands-search-the-selected-branches-across-their = Cari cabang yang dipilih melalui sejarah penuhnya. Masukkan satu penulis per baris untuk cocok dengan salah satunya.
commands-save-filter = Simpan filter…
commands-enter-at-least-one-history-filter = Masukkan setidaknya satu penapis sejarah sebelum menyimpan.
commands-saved-filters = Filter yang disimpan…
commands-apply-filters = Terapkan filter
commands-filter-name = Nama filter
commands-save-and-apply = Simpan dan terapkan
commands-save-history-filter = Simpan penapis sejarah
commands-enter-a-filter-name-of-1 = Masukkan nama filter dari 1 sampai 80 karakter.
commands-that-name-already-exists-choose-another = Nama itu sudah ada. Pilih nama lain atau buang filter yang disimpan.
commands-saved-filter = Filter yang disimpan
commands-filters-are-saved-for-this-repository = Filter disimpan untuk repositori ini.
commands-saved-history-filters = Filter sejarah yang disimpan
commands-delete-saved-filter = Hapus filter yang disimpan
commands-apply-filter = Terapkan filter
commands-remote-details = Rincian Jauh· { $name }
commands-reading-remote-destinations = Membaca tujuan jauh…
commands-fetch = Fetch
commands-tracking-branches = Cabang yang dilacak
commands-no-local-branches-track-this-remote = Tak ada cabang lokal yang melacak remote ini.
commands-current = Saat ini
commands-tracks = melacak
commands-missing-locally = Hilang secara lokal
commands-edit-remote = Edit Jauh
commands-fetch-url = URL Fetch
commands-name = Nama
commands-push-url = URL Push
commands-use-gits-configured-default = Gunakan default yang dikonfigurasi Git
commands-save = Simpan
commands-enter-a-fetch-url = Masukkan URL fetch.
commands-remove = Hapus { $name }?
commands-remove-2 = Keluarkan
commands-the-remote-and-its-remote-tracking = Remote dan cabang remote-trackingnya dihapus dari repositori ini. Tidak ada yang berubah pada server.
commands-create-a-new-branch-from = Buat cabang baru dari { $start }
commands-create-this-as-a-new-branch = Buat ini sebagai cabang baru dari commit yang dicheckout
commands-folder-for-the-worktree = Folder untuk worktree
commands-branch = Cabang
commands-existing-branch-or-a-new-branch = cabang yang ada, atau nama cabang baru
commands-a-worktree-is-a-second-working = Sebuah worktree adalah folder kerja kedua untuk repositori yang sama, dengan cabangnya sendiri yang dicheckout.
commands-create-worktree = Buat Worktree
commands-checking-the-folder-and-branch = Memastikan folder dan cabang…
commands-worktree-already-exists = Worktree sudah ada
commands-edit-details = Sunting Rincian
commands-open-worktree = Buka Worktree
commands-lock = Kunci
commands-lock-worktree = Kunci pohon kerja
commands-message-optional = Pesan (opsional):
commands-checking-the-folder-and-its-git = Memastikan folder dan status Gitnya…
commands-review-worktree-removal = Tinjau penghapusan worktree
commands-could-not-check-worktree = Gagal memeriksa worktree

commands-this-worktree-is-locked-unlock-it =
    Pohon kerja ini terkunci. Lepaskan kunci dari menu Worktrees sebelum menghapusnya.

    { $path }

commands-worktree-is-locked = Worktree terkunci

commands-the-worktree-folder-is-missing-only =
    Folder pohon kerja hilang. Hanya pendaftaran usangnya yang akan dihapus.

    { $path }

commands-the-git-link-is-missing-the =
    Pautan Git hilang. Folder dan berkasnya akan dipertahankan.

    { $path }

commands-unresolved-conflicts = { " " }· Konflik yang belum terselesaikan

commands-staged-unstaged-untracked-deleting-these-changes =
    Disiapkan { $staged } · Belum disiapkan { $unstaged } · Tidak dilacak { $untracked }{ $conflicts }

    Menghapus perubahan ini memerlukan konfirmasi Force Remove terpisah.

commands-no-staged-unstaged-or-untracked-changes = Tidak ada perubahan yang siap di-commit, belum disiapkan, atau belum dilacak. Folder dan filenya, termasuk file yang diabaikan, akan dihapus.
commands-remove-registration = Buang Pendaftaran
commands-remove-worktree = Hapus Worktree
commands-remove-worktree-2 = Buang worktree?

commands-the-branch-will-be-kept =
    { $intro }

    Cabang akan dipertahankan.

commands-also-delete-the-branch = Juga menghapus cabang { $branch }
commands-also-delete-from-the-remote = Juga menghapus { $upstream } dari remote
commands-save-or-discard-open-editor-changes = Simpan atau buang perubahan penyunting terbuka pada worktree sebelum menghapusnya.

commands-local-branch-will-also-be-deleted =
    { "" }

    Cabang lokal { $branch } juga akan dihapus.

commands-remote-branch-will-also-be-deleted = { " " }Remote branch { $remote_branch } juga akan dihapus.

commands-this-worktree-has-local-changes-force =
    Pohon kerja ini memiliki perubahan lokal. Penghapusan paksa akan menghapus folder dan semua file di:

    { $path }

    Perubahan yang siap di-commit, perubahan yang belum disiapkan, file yang belum dilacak, dan file yang diabaikan di folder ini akan hilang. Commit atau cadangkan apa pun yang ingin Anda simpan sebelum melanjutkan.{ $branches }

commands-force-remove = Hapus Paksa
commands-force-remove-worktree = Paksa menghapus worktree?
commands-path = Jalur
commands-remote-url = URL Jauh
commands-reading-revisions-and-working-tree = Membaca revisi dan pohon kerja…
commands-initialize-gitflow = Inisialisa Gitflow
commands-update-gitflow-config = Perbarui Konfigurasi Gitflow
commands-main-master = Main/Master
commands-develop = Kembangkan
commands-feature-prefix = Prefiks fitur
commands-release-prefix = Prefiks rilis
commands-hotfix-prefix = Prefiks hotfix
commands-version-tag-prefix = Versi Tag prefix
commands-changing-these-prefixes-will-cause-any = Mengubah awalan ini akan menyebabkan cabang yang ada dengan awalan yang berbeda diabaikan oleh Gitflow.

commands-gitflow-name =
    { $kind ->
        [feature] Nama fitur
        [release] Versi rilis
       *[hotfix] Versi hotfix
    }

commands-gitflow-start =
    { $kind ->
        [feature] Mulai Fitur
        [release] Mulai Rilis
       *[hotfix] Mulai Hotfix
    }

commands-gitflow-finish-named =
    { $kind ->
        [feature] Selesaikan Fitur· { $name }
        [release] Selesaikan Rilis· { $name }
       *[hotfix] Selesaikan Hotfix· { $name }
    }

commands-delete-branch = Hapus cabang
commands-tag-message = Tag pesan
commands-tag-message-2 = pesan tag
commands-review-finish = Selesaikan Tinjauan
commands-gitflow-finish-unavailable = Gitflow finish tidak tersedia
commands-review-gitflow-finish = Selesaikan Tinjauan Gitflow· { $name }

commands-source =
    Sumber· { $branch }
    { $sha }

commands-previously-merged-into =
    { "" }

    Sebelumnya digabungkan ke { $branch }

commands-merge-into =
    { "" }

    Merger ke { $branch }
    { $sha }

commands-gitflow-finish =
    { $kind ->
        [feature] Selesaikan Fitur
        [release] Selesaikan Rilis
       *[hotfix] Selesaikan Hotfix
    }

commands-reuse-tag-at =
    { "" }
    Gunakan ulang tag { $tag } pada { $existing }

commands-create-annotated-tag-on-the-merge =
    { "" }
    Buat tag anotasi { $tag } pada hasil merge.

commands-delete-the-source-branch-after-the =
    { "" }

    Hapus cabang sumber setelah penggabungan berhasil.

commands-keep-the-source-branch =
    { "" }

    Simpan cabang sumber.

commands-optimize-local-git-data-rebuild-the = Optimalkan data Git lokal, bangun ulang grafik commit, atau bersihkan cabang pelacakan jarak jauh yang usang.
commands-run-garbage-collection = Jalankan pengumpulan sampah
commands-run-git-garbage-collection = Jalankan pengumpulan sampah Git?
commands-git-may-remove-unreachable-objects-according = Git dapat menghapus objek yang tidak dapat dijangkau sesuai dengan batas waktunya yang dikonfigurasi. Branch, tag, dan entri stash tetap tersedia.
commands-run-maintenance = Jalankan pemeliharaan
commands-write-commit-graph = Tulis grafik commit
commands-fetch-and-prune-remotes = Fetch dan bersihkan remote
commands-add-a-remote-before-fetching-history = Tambahkan remote sebelum mengambil sejarah.
commands-fetch-500-more-commits = Fetch 500 commit lagi
commands-fetch-all-history = Fetch seluruh riwayat
commands-download-filtered-objects = Unduh objek yang disaring
commands-this-repository-already-has-complete-history = Repositori ini sudah memiliki sejarah lengkap.
commands-choose-how-much-to-download-full = Pilih berapa banyak yang akan diunduh. Sejarah penuh atau objek yang disaring bisa besar.
commands-no-discarded-changes-to-recover = Tidak ada perubahan yang dibuang untuk dipulihkan.
commands-backup = _Backup
commands-recover-discarded-changes = Pulihkan perubahan yang diabaikan
commands-restores-the-files-and-staging-from = Memulihkan berkas dan staging dari salinan cadangan ini. Jika perubahan saat ini tumpang tindih, Git mungkin menolak pemulihan atau melaporkan konflik.
commands-restore = Pulihkan
commands-after = Setelah
commands-before = Sebelum
commands-compare = Bandingkan
commands-compare-two-versions-of-a-series = Bandingkan dua versi dari serangkaian commit, seperti sebelum dan setelah rebase.
commands-no-commits-to-compare = Tidak ada commit untuk dibandingkan.
commands-compare-commit-ranges-2 = Bandingkan rentang commit: { $before } → { $after }
commands-search-the-last-200-entries = Cari 200 entri terakhir
commands-pattern-for-example-psd-or-assets = Pola (misalnya *.psd atau assets/**)
commands-track = Trek
commands-track-with-git-lfs = Track dengan Git LFS
commands-checking-the-local-cache = Memeriksa cache lokal…
commands-git-lfs-cache = Cache Git LFS
commands-git-lfs-found-no-cached-objects = Git LFS tidak menemukan objek yang di-cache untuk dibersihkan.

commands-git-lfs-found-cached-totaling-older =
    { $path }

    { $count ->
       *[other] Git LFS menemukan { $count } objek yang di-cache dengan total { $size }.
    }
    Revisi yang lebih lama mungkin perlu mengunduh file ini lagi.

commands-has-no-git-lfs-batch-endpoint =
    { $estimate }

    { $remote } tidak memiliki endpoint batch Git LFS untuk memverifikasi cadangan ini. Cache dapat ditinjau di sini.

commands-before-clearing-the-cache-git-lfs =
    { $estimate }

    Sebelum mengosongkan cache, Git LFS memeriksa bahwa setiap kandidat telah dibackup pada { $remote }. Jika verifikasi gagal, pembersihan berhenti.

commands-review-git-lfs-cache-cleanup-2 = Tinjau pembersihan cache Git LFS
commands-verify-and-prune = Verifikasi dan Prune
commands-more-actions = Lebih banyak aksi
commands-reset-to-this-commit = Reset { $branch } ke commit ini
commands-soft-keep-all-changes = Soft - simpan semua perubahan
commands-mixed-keep-working-copy-but-reset = Campuran - pertahankan salinan kerja tetapi reset indeks
commands-hard-discard-all-changes = Sulit - buang semua perubahan
commands-reset-to-this-commit-2 = Reset { $branch } ke commit ini?
commands-hard-reset-throws-away-all-uncommitted = Reset hard membuang semua perubahan yang belum di-commit. Urungkan dapat mengembalikan posisi cabang, tetapi tidak dapat memulihkan perubahan yang dibuang.
commands-reset-hard = Atur ulang Hard
commands-fast-forward-to = Maju cepat { $branch } ke { $to }
commands-merge-into-2 = Gabungkan { $branch } ke { $into }
commands-rebase-onto = Rebase { $branch } ke { $onto }
commands-push-2 = Push { $branch }
commands-move-to-without-a-merge-commit = Pindahkan { $branch } ke { $to } tanpa commit merge.
commands-merge-into-git-fast-forwards-when = Gabungkan { $branch } ke { $into }. Git melakukan fast-forward jika memungkinkan.
commands-replay-s-commits-on-top-of = Ulangi { $branch }'s commits di atas { $onto }.
commands-send-to-its-configured-push-destination = Kirim { $branch } ke tujuan push yang dikonfigurasi.
commands-runs-in = { " " }Berjalan di { $worktree }.
commands-checks-out-in-this-worktree = { " " }Periksa { $branch } di worktree ini.
commands-updates-the-current-worktree = { " " }Memperbarui worktree saat ini.
commands-one-of-the-selected-refs-is = Salah satu referensi yang dipilih tidak lagi tersedia.
commands-one-of-the-selected-branches-changed = Salah satu cabang yang dipilih telah berubah. Lihat cabang saat ini dan coba lagi.
commands-check-out-or-first-to-merge = Periksa { $target } atau { $source } pertama untuk menggabungkan atau rebase mereka.
commands-start-a-pull-request-from-into = Mulai permintaan pull dari { $source } ke { $into }
commands-open-the-pull-request-form-with = Buka formulir permintaan pull dengan cabang-cabang ini dipilih.
commands-branch-actions-2 = Aksi cabang…
commands-checkout-2 = Beralih ke { $name }
commands-open-worktree-for = Buka worktree untuk { $name }
commands-squash-merge-into = Squash merge { $branch } ke { $into }
commands-interactive-rebase-onto = Rebase { $branch } ke { $onto } secara interaktif
commands-push-3 = Push { $name }
commands-compare-with-upstream-2 = Dibandingkan dengan upstream · { $upstream }
commands-pull-fast-forward-only = Pull { $name } (hanya maju cepat)
commands-start-a-pull-request-from = Mulai permintaan pull dari { $name }
commands-the-hosting-service = layanan penghosting
commands-view-pull-request-on = Lihat permintaan pull #{ $number } pada { $host }
commands-copy-link-for-pull-request = Salin tautan untuk permintaan pull #{ $number }
commands-explain-branch-changes-preview = Jelaskan perubahan cabang dengan AI (pratinjau)
commands-set-upstream-now-deleted = Tetapkan Upstream (sekarang { $upstream }, dihapus)
commands-set-upstream-now = Tetapkan Upstream (sekarang { $upstream })
commands-create-worktree-from = Buat worktree dari { $name }
commands-rename-commit = Namakan ulang commit
commands-create-tag-here = Buat tag di sini
commands-remove-worktree-and-delete = Buang worktree dan hapus { $name }…
commands-delete = Hapus { $name }
commands-delete-2 = Hapus { $n }?
commands-delete-3 = Hapus
commands-the-branch-label-is-removed-you = Label cabang telah dihapus. Anda dapat membatalkan ini dengan Ulang.
commands-delete-and = Hapus { $branch } dan { $upstream }…
commands-delete-and-2 = Hapus { $branch } dan { $upstream }?
commands-the-local-branch-is-removed-undo = Branch lokal dihapus ({ app-undo } memulihkan) dan { $upstream } dihapus di server jauh untuk semua orang.
commands-delete-both = Hapus Keduanya
commands-delete-from-the-remote = Hapus { $branch } dari remote?
commands-this-removes-the-branch-on-the = Ini menghapus cabang pada server jauh untuk semua orang.
commands-hide-in-the-graph = Sembunyikan di dalam grafik
commands-show-in-the-graph = Tampilkan dalam grafik
commands-solo = Solo
commands-stop-soloing-this-branch = Berhenti soloing cabang ini
commands-pin-to-left = Pin ke Kiri
commands-unpin-from-left = Unpin dari Kiri
commands-stop-soloing-all-branches = Hentikan soloing semua cabang
commands-copy-branch-name = Salin nama cabang
commands-copy-commit-sha = Salin commit sha
commands-copy-link-to-branch = Salin tautan ke cabang
commands-checkout-the-commit-at = Checkout commit di { $name }
commands-stop-solo = Hentikan Solo
commands-show-annotation = Tampilkan anotasi
commands-this-tag-has-no-annotation = Tag ini tidak memiliki anotasi.
commands-push-to-remote = Push { $name } ke remote
commands-delete-from-remote = Hapus { $name } dari remote
commands-delete-from = Hapus { $tag } dari { $remote }?
commands-delete-remote-tag = Hapus Tag Jauh
commands-this-deletes-the-tag-on-the = Ini menghapus tag pada remote untuk semua orang. Tag lokal Anda akan tetap ada.
commands-delete-locally = Hapus { $name } secara lokal
commands-copy-tag-name = Salin nama tag
commands-copy-link-to-this-tag = Salin tautan ke tag ini
commands-cherry-pick-commit = Terapkan commit pilihan
commands-revert-commit = Balikkan perubahan commit
commands-relative-to-parent = Relatif terhadap parent { $number }: { $sha }{ $summary }
commands-relative-to-parent-2 = { $action } relatif terhadap induk { $number }?
commands-cherry-pick-merge-against-parent = Terapkan perubahan merge dibandingkan dengan parent { $number } ({ $parent }).
commands-revert-merge-against-parent = Batalkan perubahan penggabungan dibandingkan dengan induk { $number } ({ $parent }).
commands-cherry-pick = Cherry Pick
commands-revert = Revert
commands-bisect = Bisect
commands-mark-this-commit-good = Tandai commit ini baik
commands-mark-this-commit-bad = Tandai commit ini buruk
commands-skip-this-commit = Lewati commit ini
commands-start-bisect-here-bad = Mulai bisect di sini (buruk)
commands-known-good-commit-branch-or-tag = Commit, cabang, atau tag yang dikenal baik
commands-start-bisect = Mulai bisect
commands-squash-commits = Squash { $count } commit
commands-cherry-pick-commits = Cherry pick { $count } commit
commands-checkout-branch = Pilih cabang
commands-checkout-this-commit-detached-head = Checkout commit ini (detached HEAD)
commands-this-commit = commit ini
commands-create-worktree-from-2 = Buat worktree dari
commands-create-annotated-tag-here = Buat tag anotasi di sini
commands-copy-commit-message = Salin pesan commit
commands-copy-link-to-this-commit = Salin tautan ke commit ini
commands-create-fixup-commit-for-this-commit = Buat commit fixup untuk commit ini
commands-commit-the-currently-staged-changes-as = Commit perubahan yang saat ini siap di-commit sebagai perbaikan untuk "{ $summary }"?
commands-create-fixup = Buat Fixup
commands-create-fixup-commit = Buat commit fixup
commands-rebase-onto-this-commit = Rebase { $branch } ke commit ini
commands-edit-commit-history = Sunting sejarah commit
commands-create-patch-from-commit = Buat patch dari commit
commands-share-a-private-patch = Bagikan patch pribadi
commands-push-and-start-a-pull-request = Push { $branch } dan buat pull request
commands-compare-commit-against-working-directory = Bandingkan commit dengan direktori kerja
commands-copy-branch-name-2 = Salin nama cabang: { $name }
commands-pin-to-left-2 = Pin ke Kiri: { $name }
commands-unpin-from-left-2 = Unpin { $name } dari Kiri
commands-solo-2 = Solo: { $name }
commands-select-a-commit-on-the-checked = Pilih sebuah commit pada cabang yang dicheckout
commands-interactive-rebase-children-of = Interactive Rebase { $count } anak dari { $sha }
commands-interactive-rebase-from-here = Rebase Interaktif { $branch } dari sini
commands-recompose-commits-with-ai = Recompose { $count } commits dari sini dengan AI
commands-squash-into-the-commit-below = Squash ke commit di bawah
commands-drop-commit = Buang commit
commands-move-commit-up = Pindah commit ke atas
commands-move-commit-down = Pindah commit ke bawah
commands-apply-stash = Terapkan Stash
commands-create-branch-from-stash-2 = Buat cabang dari stash…
commands-edit-stash-message = Sunting pesan stash
commands-stash-message = Pesan stash
commands-delete-stash = Hapus Stash
commands-delete-this-stash = Hapus stash ini?
commands-copy-stash-sha = Salin stash sha
commands-apply-stashed-file = Terapkan berkas stash
commands-restore-file-from-this-commit = Pulihkan berkas dari commit ini
commands-replace-in-the-working-folder-with = Gantikan { $file } di folder kerja dengan versinya dari { $sha }? Perubahannya saat ini disimpan sebagai salinan cadangan yang dapat Anda pulihkan dari Aksi.
commands-restore-this-file = Pulihkan file ini?
commands-unstage = Batalkan persiapan
commands-stage = Siapkan
commands-stash-file = Stash berkas
commands-discard-changes = Buang perubahan
commands-discard-unstaged-changes-to-the-rename = Buang perubahan yang belum disiapkan untuk { $file }? Penggantian nama akan tetap siap di-commit. Anda dapat membatalkan ini.
commands-discard-all-changes-to-you-can = Buang semua perubahan untuk { $file }? Anda dapat membatalkan ini.
commands-discard = Buang
commands-discard-changes-2 = Buang perubahan?
commands-ignore-this-file = Abaikan berkas ini
commands-ignore-all-files-in = Abai semua berkas dalam "{ $folder }"
commands-ignore-all-files-with-extension = Abai semua berkas dengan ekstensi { $extension }
commands-ignore = Abai
commands-ignore-and-stop-tracking = Abai dan hentikan pelacakan
commands-track-files-with-git-lfs = Ikuti { $extension } berkas dengan Git LFS
commands-create-patch-from-file-changes = Buat patch dari perubahan berkas
commands-delete-file = Hapus berkas
commands-delete-file-2 = Hapus berkas
commands-delete-this-file = Hapus berkas ini?
commands-permanently-delete-from-the-working-directory = Hapus { $file } secara permanen dari direktori kerja? Konten yang belum disiapkan atau tidak dilacak akan hilang. Perubahan yang sudah disiapkan tetap tersimpan.
commands-lock-file = Kunci berkas
commands-unlock-file = Buka kunci file
commands-track-this-extension-and-require-a = Lacak ekstensi ini dan perlukan kunci
commands-git-lfs = Git LFS
commands-open-in-external-diff-tool = Buka dalam Alat Diff Eksternal
commands-open-in-external-merge-tool = Buka dalam Alat Merge Eksternal
commands-copy-file-path = Salin path berkas
commands-stage-files = Stage { $count } berkas
commands-unstage-files = Unstage { $count } berkas
commands-stash-files = Berkas Stash { $count }
commands-discard-changes-to-files = Buang perubahan pada { $count } berkas
commands-discard-all-changes-to-files = Buang semua perubahan pada { $count } berkas? Tindakan ini dapat diurungkan.
commands-delete-files = Hapus { $count } berkas
commands-delete-these-files = Hapus berkas-berkas ini?
commands-permanently-delete-files = Hapus { $count } berkas secara permanen dari direktori kerja?
commands-delete-files-2 = Hapus Berkas
commands-copy-file-paths = Salin path berkas
commands-copy-file-contents-to-clipboard = Salin isi berkas ke papan klip
commands-open-in = Buka dalam { $editor }
commands-open-file-in-default-program = Buka berkas dalam program default
commands-file-history-2 = Sejarah Berkas
commands-containing-folder-history = Menyimpan sejarah folder
commands-repo-actions = Aksi Repositori
commands-navigation = Navigasi
commands-command-palette = Palet Perintah
commands-ui = UI
commands-fetch-all = Ambil semua
commands-pull = Pull
commands-push = Push
commands-create-branch = Buat cabang
commands-checkout = Beralih
commands-switch-branch = ganti cabang
commands-branch-actions = Aksi cabang
commands-merge-rebase-fast-forward-compare-branches = merge rebase fast forward bandingkan cabang seret lepas
commands-create-tag = Buat Tag
commands-stash = Stash
commands-stash-and-keep-staged-changes = Buat stash dan pertahankan perubahan yang disiapkan
commands-stash-untracked-files-only = Simpan hanya berkas yang tidak dilacak ke stash
commands-pop-stash = Stash pop
commands-stage-all-changes = Siapkan semua
commands-unstage-all-changes = Batalkan semua persiapan
commands-discard-all-changes = Buang semua perubahan
commands-reset-hard-all = reset hard atur ulang semua
commands-undo = Urungkan
commands-redo = Ulangi
commands-focus-commit-message = Pesan commit fokus
commands-view-working-directory-changes-wip = lihat perubahan direktori kerja wip
commands-search-commits = Cari commit
commands-review-commit-ai-context = Tinjau Konteks AI Kommit
commands-file-history = Riwayat file
commands-history = Riwayat
commands-blame = Blame
commands-open-repo-in-vs-code = Buka Repositori dalam VS Code
commands-command-line-console = konsol baris perintah
commands-open-external-terminal = Buka Terminal Luar
commands-folder-explorer-finder = Penjelajah folder
commands-open-in-file-manager = Buka dalam Manajer Berkas
commands-open-in-external-diff-merge-tool = Buka dalam Alat Diff/Merge Eksternal
commands-configure-gitflow = Konfigurasi Gitflow
commands-configure-lfs = konfigur lfs
commands-initialize-lfs-on-this-repo = Initialize LFS pada repositori ini
commands-prune-lfs-storage = Prune penyimpanan lfs
commands-review-git-lfs-cache-cleanup = Pemeriksaan Git LFS Cache Cleanup
commands-configure-commit-signing = Konfigurasi Penandatanganan Kommit
commands-gpg-ssh-accounts-identity = Identitas akun gpg ssh
commands-add-remote = Tambah repositori jarak jauh
commands-set-upstream = Tetapkan Upstream
commands-add-a-new-worktree = Tambah worktree baru
commands-add-submodule = Tambah Submodul
commands-compare-commit-ranges = Bandingkan rentang commit
commands-repository-maintenance = Pemeliharaan repositori
commands-go-to-head = Pergi ke HEAD
commands-go-to-line = Pergi ke Baris
commands-next-change = Perubahan Berikutnya
commands-previous-change = Perubahan Sebelumnya
commands-fetch-more-repository-history = Fetch riwayat repositori lebih lanjut
commands-recover-commits-from-reflog = Pulihkan commit dari reflog
commands-clean-up-local-branches = Bersihkan Cabang Lokal
commands-github-gitlab-bitbucket-azure-jira-trello = github gitlab bitbucket azure jira trello hubungkan
commands-integrations = Integrasi
commands-sparse-checkout = Sparse Checkout
commands-new-tab = Tab baru
commands-close-tab = Tutup tab
commands-reopen-closed-tab = Buka Ulang Tab Tertutup
commands-open-tabs-list = Buka Daftar Tab
commands-jump-to-the-next-open-tab = Lompat ke tab terbuka berikutnya
commands-jump-to-the-previous-open-tab = Lompat ke tab terbuka sebelumnya
commands-move-tab-left = Pindahkan tab ke kiri
commands-reorder-rearrange = Atur ulang
commands-move-tab-right = Pindahkan tab ke kanan
commands-select-tab-1 = Pilih Tab 1
commands-select-tab-2 = Pilih Tab 2
commands-select-tab-3 = Pilih Tab 3
commands-select-tab-4 = Pilih Tab 4
commands-select-tab-5 = Pilih Tab 5
commands-select-tab-6 = Pilih Tab 6
commands-select-tab-7 = Pilih Tab 7
commands-select-tab-8 = Pilih Tab 8
commands-select-tab-9 = Pilih Tab 9
commands-open-repo = Buka repositori
commands-search-for-a-repository-to-open = Cari repositori untuk dibuka
commands-clone-repo = Kloning repositori
commands-init-repo = Buat repositori
commands-initialize-create = Inisialisasi buat
commands-open-workspaces = Buka ruang kerja
commands-manage-workspaces = Kelola ruang kerja
commands-workspace-group-repositories-create-delete-expor = repositori grup ruang kerja buat hapus ekspor
commands-open-repo-management = Manajemen Repositori Terbuka
commands-repositories-favorites-recent-fetch-all-pull = favorit repositori fetch terbaru pull semua
commands-open-favorite-repo-1 = Buka Repositori Favorit 1
commands-open-favorite-repo-2 = Buka Repositori Favorit 2
commands-open-favorite-repo-3 = Buka Repositori Favorit 3
commands-open-favorite-repo-4 = Buka Repositori Favorit 4
commands-open-favorite-repo-5 = Buka Repositori Favorit 5
commands-open-favorite-repo-6 = Buka Repositori Favorit 6
commands-open-favorite-repo-7 = Buka Repositori Favorit 7
commands-open-favorite-repo-8 = Buka Repositori Favorit 8
commands-open-favorite-repo-9 = Buka Repositori Favorit 9
commands-toggle-command-palette = Togol Palet Perintah
commands-toggle-left-panel = Togol Panel Kiri
commands-toggle-commit-details-panel = Togol Panel Rincian Kommit
commands-in-app-terminal-command-line-console = konsol baris perintah terminal dalam aplikasi
commands-toggle-terminal-panel = Togol Panel Terminal
commands-new-terminal-tab = Tab Terminal Baru
commands-close-terminal-tab = Tutup Tab Terminal
commands-next-terminal-tab = Tab Terminal Berikutnya
commands-previous-terminal-tab = Tab Terminal Sebelumnya
commands-select-terminal-tab-1 = Pilih Tab Terminal 1
commands-select-terminal-tab-2 = Pilih Tab Terminal 2
commands-select-terminal-tab-3 = Pilih Tab Terminal 3
commands-select-terminal-tab-4 = Pilih Tab Terminal 4
commands-select-terminal-tab-5 = Pilih Tab Terminal 5
commands-select-terminal-tab-6 = Pilih Tab Terminal 6
commands-select-terminal-tab-7 = Pilih Tab Terminal 7
commands-select-terminal-tab-8 = Pilih Tab Terminal 8
commands-select-terminal-tab-9 = Pilih Tab Terminal 9
commands-increase-zoom = Tingkatkan Zoom
commands-decrease-zoom = Kurangi Zoom
commands-reset-zoom = Atur ulang Zoom
commands-toggle-toolbar-labels = Togol Label Toolbar
commands-toggle-menus-in-title-bar = Togol Menu di Batang Judul
commands-switch-theme = Ganti Tema
commands-switch-to-profile = Ganti ke Profil
commands-keyboard-shortcuts = Pintasan keyboard
commands-preferences-options = opsi preferensi
commands-settings = Pengaturan
commands-activity-log = Log Aktivitas
commands-logs = log
commands-filter-the-left-panel = Penapis panel kiri
commands-toggle-full-screen = Togol Layar Penuh
commands-global = Global
commands-repository = Repositori
commands-terminal = Terminal
commands-open-a-repository-first = Buka repositori terlebih dahulu
commands-open-a-files-changes-first = Buka perubahan berkas terlebih dahulu
commands-external-comparison-of-saved-commits-ranges = Perbandingan eksternal dari commit, range dan stashes yang disimpan tidak tersedia. Gunakan diff dalam aplikasi untuk pemilihan ini.
commands-there-is-no-favorite-repository = Tidak ada repositori favorit { $number }.
commands-editor-ide = ide editor { $group }
commands-open-repo-in = Buka Repositori di { $name }
commands-local-branch = cabang lokal
commands-remote-branch = cabang jauh
commands-tag = Tag
commands-current-choice = saat ini
commands-workspace = Ruang kerja
commands-workspace-repositories = { $count } repositori
commands-local = Lokal
commands-remote = Jarak jauh
commands-branches = Cabang
commands-tags = Tag
commands-files = Berkas
commands-search-for-commands-and-actions-e = Cari perintah dan tindakan (misalnya, Buka repositori)
commands-search-for-a-branch-to-checkout = Cari cabang untuk checkout
commands-choose-the-source-branch = Pilih cabang sumber
commands-choose-the-target-branch-or-tag = Pilih cabang atau tag target
commands-search-for-a-file-to-view = Cari berkas untuk melihat riwayatnya / blame
commands-search-for-a-file-to-view-2 = Cari berkas untuk melihat siapa yang melakukan apa (yaitu blame-nya)
commands-search-for-a-theme-to-switch = Cari tema untuk beralih ke
commands-search-for-a-profile-to-switch = Cari profil untuk beralih ke
commands-search-for-a-workspace-to-open = Cari ruang kerja untuk dibuka
commands-loading-files = Memuat berkas…
commands-no-matches = Tidak ada yang cocok
commands-filter-shortcuts-f = Pintasan penapis ({ $menu } + F)
commands-preview-default-for = Pralihat default untuk { $command }
commands-reset = Reset
commands-press-keys = Tekan tombol…
commands-click-then-press-the-new-keys = Klik, lalu tekan tombol baru (Esc membatalkan, Backspace menghapus)
commands-same-scope-conflict = Konflik skop yang sama
commands-context-overlap = Tumpang tindih konteks
commands-available-throughout-gitcraft-including-its-text = Tersedia di seluruh GitCraft, termasuk bidang teksnya.
commands-available-throughout-gitcraft-when-a-text = Tersedia di seluruh GitCraft ketika sebuah medan teks tidak memiliki fokus.
commands-requires-an-open-repository-editor-shortcuts = Memerlukan repositori terbuka. Pintasan penyunting mengambil prioritas ketika panel mereka mengendalikan kunci.
commands-controls-the-built-in-terminal-for = Mengendalikan terminal tertanam untuk repositori aktif.

commands-also-assigned-to =
    { $scope }
    { $hint }

    Juga ditugaskan ke
    { $others }

commands-no-shortcut = Tidak ada pintasan
commands-default = Bawaan · { $shortcut }
commands-restore-default = Pulihkan Default
commands-cancel = Batal
commands-default-also-assigned-to = Default juga ditunjuk ke { $overlaps }
commands-built-in = Bawaan
commands-select-a-graph-row = Pilih baris grafik
commands-stage-or-unstage-the-file-in = Siapkan atau batalkan penyiapan berkas di diff
commands-save-file-edits = Simpan penyuntingan berkas
commands-custom-shortcuts-need-ctrl-alt-or = Pintasan sendiri memerlukan Ctrl, Alt, atau modifier platform (atau tombol F).
commands-arrow-keys-or-j-k = ↑ / ↓ atau J / K
commands-home-end-keys = Home / End
commands-select-the-first-or-last-graph-row = Pilih baris grafik yang dimuat pertama atau terakhir
commands-clear-the-graph-selection-or-close = Kosongkan pemilihan grafik atau tutup tampilan aktif
commands-commit-from-the-summary-or-description = Kommit dari ringkasan atau deskripsi

commands-discard-review-details =
    { $prompt }

    { $items }

commands-discard-inverse-preview =
    Perubahan yang akan diterapkan pada { $file } (+ mengembalikan sebuah baris, - menghapus sebuah baris)

    { $changes }

commands-discard-preview-limited = Pralihat dipotong. Aksi ini termasuk pemilihan penuh.
commands-select-the-line-in-the-file-editor = Pilih baris di editor berkas, lalu berikutnya
commands-insert-a-line-below-or-above-in-the = Selitkan baris di bawah atau di atas dalam penyunting berkas
commands-indent-or-outdent-lines-in-the-file = Indent atau outdent baris pada penyunting berkas
commands-expand-or-shrink-the-selection-in-the = Memperluas atau mengurangi seleksi pada penyunting berkas

commands-discard-inverse-with-mode =
    Mengabaikan baris-baris ini dalam { $file } juga membalikkan perubahan mode berkas berikut.
    { $mode }

    Baris untuk dipulihkan (+) atau dibuang (-)
    { $changes }
