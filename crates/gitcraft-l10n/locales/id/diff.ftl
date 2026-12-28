diff-unstaged = Belum disiapkan
diff-staged = Disiapkan
diff-working-folder = Folder kerja
diff-copy-previous-path = Salin path sebelumnya
diff-previous-path = Jalur sebelumnya
diff-copy-current-path = Salin path saat ini
diff-current-path = Jalur saat ini
diff-size-gib = { $size } GiB
diff-size-mib = { $size } MiB
diff-size-kib = { $size } KiB
diff-size-bytes = { $count } byte
diff-cached-locally = Dicache secara lokal
diff-download-required = Diperlukan unduhan
diff-git-lfs-status-unavailable = Status Git LFS tidak tersedia
diff-git-lfs-object = Objek Git LFS
diff-object = Objek { $oid }
diff-object-2 = Objek { $old } → { $oid }
diff-install-or-enable-git-lfs-to = Pasang atau aktifkan Git LFS untuk memulihkan objek yang disimpan.
diff-the-working-file-contains-a-pointer = Berkas kerja berisi sebuah pointer. Unduh objek sebelum memulihkan.
diff-gitcraft-could-not-verify-this-pointer = GitCraft tidak dapat memverifikasi pointer ini terhadap berkas yang disiapkan dan di-commit. Periksa versi tersebut dan ekstensi Git LFS apa pun.
diff-restore-the-working-file-to-replace = Pulihkan berkas kerja untuk mengganti pointernya dengan isi cache.
diff-download-this-revisions-object-to-the = Unduh objek revisi ini ke cache lokal.
diff-the-object-is-available-in-the = Objek tersedia di cache untuk revisi ini.
diff-download-object = Unduh objek
diff-restore-working-file = Pulihkan berkas kerja
diff-reveal-working-file = Tampilkan berkas kerja
diff-file-exceeds-the-preview-limit = Berkas melebihi batas pratinjau { $limit }
diff-binary-file = Berkas biner
diff-after = Setelah
diff-before = Sebelum
diff-load-preview-up-to-20-mib = Muat pratinjau (hingga 20 MiB)
diff-the-file-no-longer-matches-the = Berkas tidak lagi cocok dengan pratinjau enkoding. Periksa format lagi sebelum menyimpan.
diff-encoding = Pengodean
diff-keep-current-encoding = Pertahankan enkoding saat ini
diff-utf-8-with-bom = UTF-8 dengan BOM
diff-line-endings = Akhir baris
diff-keep-normal-save-behavior = Pertahankan perilaku simpan normal
diff-convert-all-to-lf = Ubah semua ke LF
diff-convert-all-to-crlf = Konversi semua ke CRLF

diff-only-the-line-endings-changed =
    Hanya akhir baris yang berubah. Setiap baris ditampilkan sebagai tidak berubah.
    { $old ->
        [crlf] CRLF
        [lf] LF
       *[mixed] campuran CRLF dan LF
    } → { $new ->
        [crlf] CRLF
        [lf] LF
       *[mixed] campuran CRLF dan LF
    }

diff-preview = Pralihat
diff-review-file-format = Tinjau format berkas
diff-file-format-preview-unavailable = Pratinjau format file tidak tersedia

diff-file-format-summary =
    { $file }

    Dekoder repositori · { $decoder }
    Baris editor baru · { $editor_endings }

    Di Diska
    { $original_encoding } · { $original_lines } · { $original_bytes ->
       *[other] { $original_bytes } byte
    }

    Setelah menyimpan
    { $output_encoding } · { $output_lines } · { $output_bytes ->
       *[other] { $output_bytes } byte
    }

diff-preview-file-format = Format berkas pratinjau
diff-save-reviewed-format = Simpan Format Diperiksa
diff-the-editor-changed-review-the-file = Penyunting telah berubah. Periksa format berkas lagi.
diff-saved = Simpan { $name }
diff-save-this-file-as-utf-8 = Simpan berkas ini sebagai UTF-8?
diff-the-current-encoding-cannot-represent-every = Enkoding saat ini tidak dapat mewakili setiap karakter. Berkas asli tidak berubah. Konversi berkas ini ke UTF-8 dengan tanda urutan byte untuk mempertahankan teks Anda?
diff-save-as-utf-8 = Simpan sebagai UTF-8
diff-some-bytes-could-not-be-decoded = Beberapa byte tidak dapat di dekodi. Pilih enkoding repositori yang benar sebelum mengedit.
diff-back-to-commit-details-esc = Kembali ke rincian commit (Esc)
diff-back-to-comparison-esc = Kembali ke perbandingan (Esc)
diff-back-to-working-changes-esc = Kembali ke perubahan yang sedang bekerja (Esc)
diff-unstage-file = Batalkan persiapan berkas
diff-stage-file = Siapkan berkas
diff-binary = Biner
diff-previous-change = Perubahan sebelumnya
diff-next-change = Perubahan berikutnya
diff-previous-change-shortcut = Perubahan sebelumnya ({ $shortcut })
diff-next-change-shortcut = Perubahan berikutnya ({ $shortcut })
diff-diff-view = Tampilan Diff
diff-file-view = Tampilan Berkas
diff-hunk-view = Tampilan Hunk
diff-inline-view = Tampilan Baris
diff-split-view = Tampilan Terpisah
diff-diff-display-settings = Pengaturan tampilan Diff
diff-display = Tampilkan
diff-word-wrap = Balut Kata
diff-moved-to-line = Dipindahkan ke baris { $line }
diff-moved-from-line = Dipindahkan dari baris { $line }
diff-collapse-unchanged-lines = Menggulung Baris yang Tidak Diubah
diff-show-hidden-unchanged-lines = Tampilkan { $count } baris yang tidak berubah
diff-diff-options = Opsi Diff
diff-whitespace = Spasi putih
diff-show-all-whitespace-changes = Tampilkan Semua Perubahan Ruang Putih
diff-ignore-whitespace-at-line-ends = Abaikan ruang kosong di akhir baris
diff-ignore-changes-in-indentation-and-spacing = Abai Perubahan Dalam Indentasi dan Jarak
diff-ignore-all-whitespace = Abai Semua Ruang Putih
diff-line-matching = Pencocokan Baris
diff-algorithm-git-default = Default Git
diff-algorithm-myers = Myers.
diff-algorithm-minimal = Minimal
diff-algorithm-patience = Patience
diff-algorithm-histogram = Histogram
diff-context-lines = Baris konteks
diff-reset-diff-options = Reset Opsi Diff
diff-preview-the-markdown = Pralihat Markdown
diff-show-the-markdown-code = Tampilkan kode Markdown
diff-find-in-file = Cari dalam berkas
diff-lfs-locked-by-you = LFS terkunci olehmu
diff-another-user = pengguna lain
diff-lfs-locked-by = LFS terkunci oleh { $owner }
diff-could-not-verify-lfs-lock = Gagal memverifikasi kunci LFS
diff-checking-lfs-lock = Memeriksa kunci LFS…
diff-lfs-read-only = LFS hanya baca
diff-lock-file = Kunci berkas
diff-edit-in-working-directory = Sunting di Direktori Bekerja
diff-edit-this-file = Sunting Berkas Ini
diff-edit-the-working-folder-copy-of = Sunting salinan folder kerja dari berkas ini
diff-save-changes = Simpan Perubahan
diff-save-ctrl-s = Simpan (Ctrl+S)
diff-cancel = Batal
diff-review-format = Format Tinjauan…
diff-blame = Blame
diff-history = Riwayat
diff-open-the-current-file-in-your = Buka berkas saat ini dalam penyunting yang telah dikonfigurasi
diff-open-working-copy = Buka Salin Bekerja
diff-this-file-does-not-exist-in = Berkas ini tidak ada di direktori kerja.
diff-loading = Memuat…
diff-this-diff-exceeded-the-hunk-limit = Diff ini melebihi batas hunk. Tampilkan perbandingan penuh dengan aksi tingkat berkas.
diff-find-in-modified = Cari dalam Diubah
diff-find-in-original = Cari dalam Asli
diff-comparing = Membandingkan…
diff-loading-diff = Memuat diff…
diff-no-text-changes-to-show = Tidak ada perubahan teks yang akan ditampilkan.
diff-show-unchanged-lines-above = Tampilkan { $count } baris yang tidak berubah di atas
diff-show-unchanged-lines-below = Tampilkan { $count } baris yang tidak berubah
diff-stage-hunk = Siapkan Hunk
diff-stage-lines = Stage { $count } Baris
diff-discard-hunk = Buang Hunk
diff-discard-lines = Buang { $count } Baris
diff-stash-hunk = Simpan blok ke stash
diff-stash-selected-lines = Stash Baris Terpilih
diff-unstage-hunk = Batalkan siapkan Hunk
diff-unstage-lines = Unstage { $count } Baris
diff-stash-lines = Stash { $count } Baris
diff-select-all-changes-in-hunk = Pilih Semua Perubahan di Hunk
diff-clear-line-selection = Hapus Seleksi Baris
diff-copy-lines = Salin { $count } Baris
diff-copy-hunk = Salin Hunk
diff-revert-hunk-in-working-tree = Batalkan Hunk di Working Tree
diff-revert-lines-in-working-tree = Batalkan { $count } Baris di Working Tree
diff-apply-the-inverse-of-this-hunk = Terapkan invers dari bagian ini ke direktori kerja Anda
diff-discard-lines-confirm = Buang { $count } baris?
diff-discard-this-hunk = Buang hunk ini?
diff-discard = Buang
diff-these-changes-are-removed-from-the = Perubahan ini dihapus dari folder kerja. Anda dapat memulihkannya dengan «{ app-undo }».

diff-fold-line =
    { $action ->
        [unfold] Buka baris { $line }
       *[fold] Lipat baris { $line }
    }

diff-go-to-sticky-line = Pergi ke baris { $line }
diff-fold-all = Lipat Semua
diff-unfold-all = Buka Semua
diff-side-by-side = Berdampingan
diff-swipe = Geser
diff-onion-skin = Kulit bawang
diff-difference = Perbedaan
diff-image-view = Gambar
diff-swipe-position = Posisi geser
diff-swipe-how-to = Seret untuk memindahkan pembagi, tahan Shift dan seret untuk memindahkan tampilan, atau beri fokus padanya dan gunakan tombol panah.
diff-needs-both-versions = Perlu kedua versi
diff-fit = Sesuaikan
diff-actual-size = Ukuran sebenarnya
diff-show-one-image-pixel-per-screen = Tampilkan satu piksel gambar per piksel layar
diff-linked-zoom = Zoom Terhubung
diff-after-opacity = Setelah opacitas
diff-drag-to-pan-both-images = Seret untuk memindahkan kedua gambar
diff-drag-to-pan = Seret untuk memindahkan
diff-image-sensitivity = Sensitivitas
diff-image-sensitivity-tip = Seberapa besar perbedaan sebuah piksel agar dihitung berubah. Semakin rendah nilainya, semakin ketat.
diff-comparing-images = Membandingkan gambar…
diff-image-pixels-changed = { $count } piksel berubah ({ $percent } %)
diff-images-identical = Kedua gambar identik.
diff-image-different-sizes = Kedua gambar berukuran berbeda; area di luar bagian yang tumpang tindih dihitung sebagai berubah.
diff-image-compared-reduced = Dibandingkan pada ukuran yang diperkecil.
diff-could-not-compare-images = Tidak dapat membandingkan gambar-gambar ini: { $error }
diff-image-too-large = { $width } × { $height } piksel terlalu besar untuk dirender
diff-no-image = Tidak ada gambar
diff-loading-image = Memuat gambar…
diff-could-not-preview-this-image = Gagal menampilkan pratinjau gambar ini
diff-json-syntax-error = Galat sintaks JSON. { $error }
diff-synchronize-scrolling = Sinkronisasi Gulir
diff-resize-comparison-panes = Ukuran ulang panel perbandingan
diff-original = Asli
diff-modified = Diubah
diff-cursor-undo = Undo Kursor
diff-cursor-redo = Redo Kursor
diff-copy-with-syntax-highlighting = Salin dengan Penonjolan Sintaks
diff-previous = Sebelumnya
diff-previous-match-shift-enter = Kecocokan sebelumnya (Shift+Enter)
diff-next = Berikutnya
diff-next-match-enter = Kecocokan berikutnya (Enter)
diff-match-case = Cocokkan kasus
diff-word = Kata
diff-match-whole-word = Padankan seluruh kata
diff-use-regular-expression = Gunakan ekspresi reguler
diff-invalid-regular-expression = Ekspresi reguler tidak valid
diff-no-matches = Tidak ada yang cocok
diff-close-find = Tutup pencarian
diff-go-to-line-hint = Baris (1–{ $lines }) atau baris:kolom
diff-enter-a-line-from-1-to = Masukkan baris dari 1 sampai { $lines }
diff-close-go-to-line = Tutup Pergi ke Baris
diff-open-a-text-file-to-go-to = Buka berkas teks untuk pergi ke baris
diff-replace = Ganti
diff-show-replacement-controls = Tampilkan penggantian kontrol
diff-replace-with = Gantikan dengan
diff-replace-match = Gantikan Match
diff-replace-all = Ganti Semua
diff-the-result-would-be-larger-than = Hasilnya akan lebih besar dari 8 MiB, sehingga tidak ada yang digantikan.
diff-copy = Salin
diff-select-all = Pilih Semua
diff-diff-overview = Tinjauan Diff
diff-minimap = Minimap
diff-minimap-status = Di sebelah kiri, tanda hijau untuk penambahan, tanda biru untuk perubahan, dan tanda merah untuk penghapusan. Dua jalur di sebelah kanan menunjukkan perubahan yang siap di-commit terlebih dahulu dan perubahan yang belum disiapkan kemudian.
diff-gutter-staged = Perubahan siap di-commit. Klik kanan untuk menghapus hunk-nya dari staging.
diff-gutter-unstaged = Perubahan belum disiapkan. Klik kanan untuk tindakan hunk.
diff-gutter-hunk = Blok { $number }
diff-more-unicode-characters-in-this-file = Lebih banyak karakter Unicode dalam berkas ini. Tampilkan 1.000 hasil pertama.
diff-invisible-unicode-character-u = Karakter Unicode tak terlihat U+{ $code }
diff-unicode-character-u-resembles = Karakter Unicode U+{ $code } mirip dengan { $other }
diff-unicode-character-u-resembles-u = Karakter Unicode U+{ $code } menyerupai U+{ $other }
diff-outline = Garis Besar
diff-filter-symbols = Deklarasi dan judul filter
diff-outline-empty = Tidak ada deklarasi atau judul yang cocok.
diff-outline-limit = Tampilkan hasil dari { $count } entri pertama.
diff-outline-entry = { $line }  { $label }
diff-search-every-line = Semua Baris
diff-search-deletions = Baris Dihapus
diff-search-additions = Baris Ditambahkan
diff-search-context = Baris Tidak Berubah
diff-inline-blame = Blame Inline
diff-inline-blame-paused = Inline blame dihentikan sementara berkas ini memiliki penyuntingan yang belum disimpan.
diff-inline-blame-stale = Blame tidak lagi cocok dengan berkas ini. Segarkan diff untuk mencoba lagi.
diff-json-compare = Bandingkan Nilai JSON
diff-json-invalid = Kedua versi harus mengandung JSON yang valid. Gunakan teks diff untuk menilai perubahan ini.
diff-json-same = Nilai JSON yang dianalisis cocok. Periksa teks diff untuk kunci duplikat dan perbedaan dalam presisi angka.
diff-json-shortened = ... Buka diff teks untuk meninjau perubahan yang tersisa.

diff-json-result =
    Setiap path menunjukkan nilai sebelumnya (-) dan nilai baru (+). Array menggunakan posisi. Kunci duplikat menggunakan nilai terakhir.

    { $changes }

diff-external-update = File berubah di luar GitCraft atau tidak dapat diverifikasi. Periksa versi disk sebelum menyimpan.
diff-copy-unsaved = Salin Teks yang Belum Disimpan
diff-reload-working = Muat ulang dari Disk
diff-format-buffer = Format dengan Alat Eksternal
diff-formatter-error = Pemformatan gagal
diff-formatter-unchanged = Peformat mengembalikan teks yang sama.
diff-formatter-title = Pralihat Teks Berformat
diff-formatter-review = Tinjau teks yang diformat. Menerapkannya mengubah draft. Simpan terpisah untuk menulis berkas.
diff-formatter-apply = Terapkan ke Draf
diff-formatter-final-newline = newline akhir ada
diff-formatter-no-final-newline = tidak ada newline akhir
diff-formatter-endings = LF × { $lf }, CRLF × { $crlf }, { $final_break }
diff-formatter-endings-before = Akhir baris saat ini: { $details }
diff-formatter-endings-after = Akhir baris berformat: { $details }
diff-ignore-blank-lines = Abaikan Perubahan pada Baris Kosong
diff-character-marks = Menonjolkan Aksara yang Diubah Dalam Kata
diff-recovery-found = GitCraft menemukan draf yang belum disimpan untuk berkas ini. Memulihkan berkas ini akan meninggalkan berkas di disk tidak berubah.
diff-recovery-restore = Pulihkan Draf
diff-recovery-remove = Hapus Draf yang Disimpan
diff-recovery-unavailable = Cadangan draf tidak tersedia. Jendela lain mungkin sedang mengedit file ini, atau cadangan tidak dapat ditulis.
diff-recovery-conflict = Berkas di disk telah berubah. Salin teks di bawah sebelum menutup draft ini. GitCraft akan menyimpan versi di disk.
diff-recovery-loading = Memeriksa draf yang belum disimpan…
diff-recovery-cleanup = GitCraft tidak dapat menghapus salinan cadangan. Buka kembali berkas untuk menilai draf yang disimpan atau coba menghapusnya lagi.
diff-recovery-retry = Coba lagi Draf Sambungan
diff-structure-title = Perubahan struktur pada tahun { $file }
diff-structure-limit = Bandingkan berkas hingga 1 MiB per versi.
diff-compare-toml = Bandingkan Nilai TOML
diff-compare-json-lines = Bandingkan Baris JSON
diff-compare-blocks = Bandingkan Deklarasi
diff-json-lines-invalid = Setiap baris dalam kedua berkas harus berisi satu nilai JSON.

diff-json-lines-result =
    Nomor jalur pertama adalah indeks rekaman, dimulai dari nol. Nilai sebelumnya menggunakan - dan nilai baru menggunakan +. Kunci duplikat menggunakan nilai terakhir.

    { $changes }

diff-toml-limit = Ada terlalu banyak entri TOML atau path mereka terlalu panjang. Gunakan teks diff sebagai gantinya.
diff-toml-invalid = Kedua versi harus mengandung TOML yang valid.
diff-toml-same = Nilai TOML yang dianalisis cocok. Komentar dan urutan kunci diabaikan.

diff-toml-result =
    Setiap path menampilkan nilai sebelumnya (-) dan nilai baru (+). Indeks array dimulai dari nol.

    { $changes }

diff-structure-source-limit = Bandingkan hingga 20000 baris per versi dengan maksimal 2000 byte per baris.
diff-structure-no-blocks = Tidak ada blok bernama yang dikenali. Periksa teks diff.
diff-structure-order = Urutan deklarasi berubah.
diff-structure-other = Teks atau tata letak di luar blok yang dikenal berubah.
diff-structure-same-blocks = Deklarasi yang dikenal cocok. Periksa teks diff untuk rincian.

diff-structure-blocks =
    Garis sebelumnya (-) dan baru (+) untuk deklarasi yang berubah. Ringkasan ini mengenali blok yang diberi nama dengan tanda kurung pada baris deklarasi. Ini membandingkan teks mereka, termasuk format.

    { $changes }

diff-hunk-only-line-endings =
    Hanya akhir baris yang berubah.
    { $old ->
        [crlf] CRLF
        [lf] LF
       *[mixed] campuran CRLF dan LF
    } → { $new ->
        [crlf] CRLF
        [lf] LF
       *[mixed] campuran CRLF dan LF
    }
