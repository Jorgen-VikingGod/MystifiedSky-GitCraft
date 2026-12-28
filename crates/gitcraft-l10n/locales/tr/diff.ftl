diff-unstaged = Hazırlanmamış
diff-staged = Hazırlanan
diff-working-folder = Çalışan dizin
diff-copy-previous-path = Önceki yolu kopyala
diff-previous-path = Önceki Yol
diff-copy-current-path = Mevcut yolu kopyala
diff-current-path = Mevcut yol
diff-size-gib = { $size } GiB
diff-size-mib = { $size } MiB
diff-size-kib = { $size } KiB

diff-size-bytes =
    { $count ->
        [one] { $count } bayt
       *[other] { $count } bayt
    }

diff-cached-locally = Yerel olarak önbelleklenmiş
diff-download-required = İndirme gerekiyor
diff-git-lfs-status-unavailable = Git LFS durumu mevcut değil
diff-git-lfs-object = Git LFS nesnesi
diff-object = Nesne { $oid }
diff-object-2 = Nesne { $old } → { $oid }
diff-install-or-enable-git-lfs-to = Depolanan nesneyi geri almak için Git LFS'yi yükle veya etkinleştir.
diff-the-working-file-contains-a-pointer = Çalışan dosya bir gösterge içerir. Nesneyi geri yüklemeden önce indirin.
diff-gitcraft-could-not-verify-this-pointer = GitCraft bu işaretçiyi hazırlanan ve commit edilmiş dosyaya karşı doğrulayamadı. Bu sürümleri ve herhangi bir Git LFS uzantılarını kontrol et.
diff-restore-the-working-file-to-replace = İşletim dosyasını, göstergesini önbellekteki içerikle değiştirmek için geri yükle.
diff-download-this-revisions-object-to-the = Bu revizyonun nesnesini yerel önbelleğe indirin.
diff-the-object-is-available-in-the = Nesne bu revizyon için önbellekte mevcuttur.
diff-download-object = Nesneyi indirin
diff-restore-working-file = Çalışan dosyayı geri getir
diff-reveal-working-file = Çalışan dosyayı göster
diff-file-exceeds-the-preview-limit = Dosya { $limit } önizleme limitini aşıyor
diff-binary-file = İkili dosya
diff-after = Sonra
diff-before = Önce
diff-load-preview-up-to-20-mib = Önizlemeyi yükle (20 MiB' e kadar)
diff-the-file-no-longer-matches-the = Dosya artık kodlama önizlemesine uyumlu değil. Kaydetmeden önce biçimi tekrar gözden geçirin.
diff-encoding = Kodlama
diff-keep-current-encoding = Mevcut kodlamayı tut
diff-utf-8-with-bom = BOM ile UTF-8
diff-line-endings = Satır sonları
diff-keep-normal-save-behavior = Normal kaydetme davranışını koru
diff-convert-all-to-lf = Hepsini LF' ye dönüştür
diff-convert-all-to-crlf = Herşeyi CRLF' e Dönüştür

diff-only-the-line-endings-changed =
    Yalnızca satır sonları değişti. Her satır değiştirilmemiş olarak gösteriliyor.
    { $old ->
        [crlf] CRLF
        [lf] LF
       *[mixed] karışık CRLF ve LF
    } → { $new ->
        [crlf] CRLF
        [lf] LF
       *[mixed] karışık CRLF ve LF
    }

diff-preview = Önizleme
diff-review-file-format = Dosya biçimini gözden geçir
diff-file-format-preview-unavailable = Dosya formatı önizlemesi mevcut değil

diff-file-format-summary =
    { $file }

    Depo çözücü · { $decoder }
    Yeni düzenleyici satırları · { $editor_endings }

    Disk üzerinde
    { $original_encoding } · { $original_lines } · { $original_bytes ->
        [one] { $original_bytes } bayt
       *[other] { $original_bytes } bayt
    }

    Kaydedildikten sonra
    { $output_encoding } · { $output_lines } · { $output_bytes ->
        [one] { $output_bytes } bayt
       *[other] { $output_bytes } bayt
    }

diff-preview-file-format = Önizleme dosya biçimi
diff-save-reviewed-format = Gözden Geçirilmiş Formatı Kaydet
diff-the-editor-changed-review-the-file = Düzenleyici değiştirildi. Dosya biçimini tekrar kontrol edin.
diff-saved = Kaydedilen { $name }
diff-save-this-file-as-utf-8 = Bu dosya UTF-8 olarak kaydedilir mi?
diff-the-current-encoding-cannot-represent-every = Mevcut kodlama her karakteri temsil edemiyor. Orijinal dosya değiştirilmedi. Metninizi korumak için bu dosyayı bayt sırası işareti ile UTF-8'e dönüştürün mü?
diff-save-as-utf-8 = UTF-8 olarak kaydet
diff-some-bytes-could-not-be-decoded = Bazı baytlar dekodüllenememiştir. Düzenlemeden önce doğru depo kodlamasını seçin.
diff-back-to-commit-details-esc = Commit detaylarına dön (Esc)
diff-back-to-comparison-esc = Karşılaştırmaya geri dön (Esc)
diff-back-to-working-changes-esc = Çalışan değişikliklere dön (Esc)
diff-unstage-file = Dosyayı hazırlıktan çıkar
diff-stage-file = Dosyayı hazırla
diff-binary = İkili
diff-previous-change = Önceki Değişim
diff-next-change = Bir sonraki değişiklik
diff-previous-change-shortcut = Önceki Değişim ({ $shortcut })
diff-next-change-shortcut = Bir sonraki değişiklik ({ $shortcut })
diff-diff-view = Fark Görünümü
diff-file-view = Dosya Görünümü
diff-hunk-view = Parça Görünümü
diff-inline-view = Satır İçi Görünüm
diff-split-view = Görünümü Böl
diff-diff-display-settings = Fark gösterme ayarları
diff-display = Göster
diff-word-wrap = Kelime Kaydırma
diff-moved-to-line = { $line }. satırına taşındı.
diff-moved-from-line = { $line }. satırdan taşındı
diff-collapse-unchanged-lines = Değişmeyen Satırları Daralt

diff-show-hidden-unchanged-lines =
    { $count ->
        [one] 1 değişmeyen satırı göster
       *[other] { $count } değişmeyen satırı göster
    }

diff-diff-options = Fark Seçenekleri
diff-whitespace = Boşluklar
diff-show-all-whitespace-changes = Tüm boşluk değişikliklerini göster
diff-ignore-whitespace-at-line-ends = Satır Sonlarındaki Boşlukları Gözardı Et
diff-ignore-changes-in-indentation-and-spacing = Girinti ve boşluk Değişikliklerini Yoksay
diff-ignore-all-whitespace = Tüm Boşlukları Gözardı Et
diff-line-matching = Satır Eşleştirme
diff-algorithm-git-default = Git Varsayılanı
diff-algorithm-myers = Myers.
diff-algorithm-minimal = Minimum
diff-algorithm-patience = Sabır.
diff-algorithm-histogram = Histogram
diff-context-lines = Kontekst çizgileri
diff-reset-diff-options = Fark Seçeneklerini Sıfırla
diff-preview-the-markdown = Markdown'u önizle
diff-show-the-markdown-code = Markdown kodunu göster
diff-find-in-file = Dosyada bul
diff-lfs-locked-by-you = LFS'yi kilitledin
diff-another-user = başka bir kullanıcı
diff-lfs-locked-by = LFS { $owner } tarafından kilitlendi
diff-could-not-verify-lfs-lock = LFS kilidini doğrulayamadı
diff-checking-lfs-lock = LFS kilidi kontrol ediliyor…
diff-lfs-read-only = LFS sadece okunuşu
diff-lock-file = Dosyayı kilitle
diff-edit-in-working-directory = Çalışan Dizininde Düzenle
diff-edit-this-file = Bu Dosyayı Düzenle
diff-edit-the-working-folder-copy-of = Bu dosyanın çalışma dizini kopyasını düzenleyiniz
diff-save-changes = Değişiklikleri Kaydet
diff-save-ctrl-s = Kaydet (Ctrl+S)
diff-cancel = İptal
diff-review-format = İnceleme Biçimi…
diff-blame = Blame
diff-history = Geçmiş
diff-open-the-current-file-in-your = Mevcut dosyayı yapılandırmanıza uygun bir düzenleyicide açın
diff-open-working-copy = Çalışan Kopyayı Aç
diff-this-file-does-not-exist-in = Bu dosya çalışma dizininde mevcut değil.
diff-loading = Yükleniyor…
diff-this-diff-exceeded-the-hunk-limit = Bu diff, parça sınırını aştı. Dosya düzeyindeki eylemlerle tam karşılaştırmayı gösteriyor.
diff-find-in-modified = Değiştirilmiş içinde bul
diff-find-in-original = Orijinal içinde bul
diff-comparing = Karşılaştır…
diff-loading-diff = Farkı Yükle…
diff-no-text-changes-to-show = Gösterilecek bir metin değişikliği yok.

diff-show-unchanged-lines-above =
    { $count ->
        [one] Yukarıda 1 değişmeyen satır daha göster
       *[other] Yukarıda { $count } tane daha değişmeyen satır göster
    }

diff-show-unchanged-lines-below =
    { $count ->
        [one] 1 değişmeyen satır daha göster
       *[other] { $count } değişmeyen satır daha göster
    }

diff-stage-hunk = Hunk'ı Hazırla

diff-stage-lines =
    { $count ->
        [one] { $count } Satırı Hazırla
       *[other] { $count } Satırı Hazırla
    }

diff-discard-hunk = Bölümü Atla

diff-discard-lines =
    { $count ->
        [one] { $count } Satırı Atla
       *[other] { $count } Satırı Atla
    }

diff-stash-hunk = Hunk'ı Sakla
diff-stash-selected-lines = Seçili Satırları Sakla
diff-unstage-hunk = Hunk'ı Hazırlanmamış Yap

diff-unstage-lines =
    { $count ->
        [one] { $count } Satırı Hazırlanmamış Yap
       *[other] { $count } Satırı Hazırlanmamış Yap
    }

diff-stash-lines =
    { $count ->
        [one] { $count } Satırı Sakla
       *[other] { $count } Satırı Sakla
    }

diff-select-all-changes-in-hunk = Tüm Değişiklikleri Seç
diff-clear-line-selection = Satır Seçimini Temizle

diff-copy-lines =
    { $count ->
        [one] { $count } Sayı Kopyala
       *[other] { $count } Satır Kopyala
    }

diff-copy-hunk = Bölümü Kopyala
diff-revert-hunk-in-working-tree = Çalışma Ağacındaki Hunk'ı Geri Al

diff-revert-lines-in-working-tree =
    { $count ->
        [one] Çalışma Ağacındaki { $count } Satırı Geri Al
       *[other] Çalışma Ağacındaki { $count } Satırı Geri Al
    }

diff-apply-the-inverse-of-this-hunk = Bu parçanın tersini çalışma dizininize uygula

diff-discard-lines-confirm =
    { $count ->
        [one] { $count } satırı atla?
       *[other] { $count } satırı atla?
    }

diff-discard-this-hunk = Bu bölümü atla?
diff-discard = Değişiklikleri at
diff-these-changes-are-removed-from-the = Bu değişiklikler çalışma dizininden kaldırılmıştır. Geri Al tuşuna basarak geri getirebilirsiniz.

diff-fold-line =
    { $action ->
        [unfold] { $line }. satırı aç.
       *[fold] { $line }. satırı katla.
    }

diff-go-to-sticky-line = { $line }. satırına git.
diff-fold-all = Hepsini Katla
diff-unfold-all = Hepsini Aç
diff-side-by-side = Yan yana
# Yeni resmin öncekinin üzerinde bir ayırıcı arkasında kaydığı resim karşılaştırması.
diff-swipe = Kaydırma
# Yeni resmin öncekinin üzerinde yumuşakça belirdiği resim karşılaştırması.
diff-onion-skin = Soğan zarı
# İki sürümün farklı olduğu pikselleri vurgulayan resim karşılaştırması.
diff-difference = Fark
# Bir resim değişikliğinde Dosya ve Fark bölmelerinin yanındaki Resim bölmesi.
diff-image-view = Resim
# Ekran okuyucunun kaydırma ayırıcısına verdiği ad ve onu taşıma ile kaydırma yolu.
diff-swipe-position = Kaydırma konumu
diff-swipe-how-to = Ayırıcıyı taşımak için sürükleyin, kaydırmak için Shift tuşunu basılı tutup sürükleyin veya üzerine odaklanıp ok tuşlarını kullanın.
# Resmin bir sürümü eksik olduğunda Kaydırma, Soğan zarı ve Fark modlarının neden kapalı olduğu.
diff-needs-both-versions = Her iki sürüm de gerekli
diff-fit = Sığdır
diff-actual-size = Gerçek boyut
diff-show-one-image-pixel-per-screen = Ekran pikseline bir resim pikselini göster
diff-linked-zoom = Bağlı yakınlaştırma
diff-after-opacity = Opaklıktan Sonra
diff-drag-to-pan-both-images = Her iki görüntüyü de kaydırmak için çek
diff-drag-to-pan = Kaydırmak için sürükleyin
# Fark modunda renk kanalı başına ne kadar farkın hâlâ değişmemiş sayıldığı.
diff-image-sensitivity = Duyarlılık
diff-image-sensitivity-tip = Bir pikselin değişmiş sayılması için ne kadar farklı olması gerektiği. Düşük değer daha katıdır.
# İki resim sürümü arayüz iş parçacığı dışında karşılaştırılırken gösterilir.
diff-comparing-images = Resimler karşılaştırılıyor…

# Resmin ne kadarının değiştiği: $count piksel, yüzde $percent.
diff-image-pixels-changed =
    { $count ->
        [one] { $count } piksel değişti (%{ $percent })
       *[other] { $count } piksel değişti (%{ $percent })
    }

diff-images-identical = Resimler birbirinin aynı.
diff-image-different-sizes = Resimlerin boyutları farklı; örtüşmeyen kısımlar değişmiş sayılır.
diff-image-compared-reduced = Küçültülmüş boyutta karşılaştırıldı.
diff-could-not-compare-images = Bu resimler karşılaştırılamadı: { $error }
# Resmin pikselleri tek tek karşılaştırmak için çok fazla olduğunda gösterilir.
diff-image-too-large = { $width } × { $height } piksellik resim görüntülemek için çok büyük
diff-no-image = Resim Yok
diff-loading-image = Resim yükleniyor…
diff-could-not-preview-this-image = Bu resim önizlenemedi
diff-json-syntax-error = JSON sözdizimi hatası. { $error }
diff-synchronize-scrolling = Kaydırmayı Senkronize Et
diff-resize-comparison-panes = Karşılaştırma panellerinin boyutlarını değiştir
diff-original = Orijinal
diff-modified = Değiştirildi
diff-cursor-undo = İmleci Geri Al
diff-cursor-redo = İmleci Tekrar Yap
diff-copy-with-syntax-highlighting = Sintaksis Renklendirmesiyle Kopyala
diff-previous = Önceki
diff-previous-match-shift-enter = Önceki eşleşme (Shift+Enter)
diff-next = Sıradaki
diff-next-match-enter = Bir sonraki eşleşme (Enter)
diff-match-case = Büyük/küçük harf eşleştir
diff-word = Sözcük
diff-match-whole-word = Tam kelime eşle
diff-use-regular-expression = Düzenli ifade kullan
diff-invalid-regular-expression = Geçersiz düzenli ifade
diff-no-matches = Eşleşme yok
diff-close-find = Bulmayı kapa
diff-go-to-line-hint = Satır (1–{ $lines }) veya satır:sütun
diff-enter-a-line-from-1-to = 1 ile { $lines } arasında bir satır girin
diff-close-go-to-line = Git Satırına Git'i Kapat
diff-open-a-text-file-to-go-to = Bir satıra gitmek için bir metin dosyası açın
diff-replace = Yer değiştir
diff-show-replacement-controls = Değiştirme kontrollerini göster
diff-replace-with = Bu ile değiştir
diff-replace-match = Eşleşmeyi Değiştir
diff-replace-all = Hepsini Değiştir
diff-the-result-would-be-larger-than = Sonuç 8 MiB'den daha büyük olacaktı, bu yüzden hiçbir şey değiştirilmedi.
diff-copy = Kopyala
diff-select-all = Hepsini Seç
diff-diff-overview = Fark Genel Bakışı
diff-minimap = Minimap
diff-minimap-status = Solda, yeşil işaretlemeler eklemeleri, mavi işaretlemeler düzenlemeleri ve kırmızı işaretlemeler silmeleri gösterir. Sağdaki iki şerit önce hazırlanan değişiklikleri, sonra hazırlanmamış değişiklikleri gösterir.
diff-gutter-staged = Hazırlanan değişiklik. Hunk'ı hazırlamadan sağ tıklayın.
diff-gutter-unstaged = Hazırlanmamış değişiklik. Hunk işlemleri için sağ tıklayın.
diff-gutter-hunk = Parça { $number }
diff-more-unicode-characters-in-this-file = Bu dosyada daha fazla Unicode karakter var. İlk 1000 eşleşmeyi gösteriyor.
diff-invisible-unicode-character-u = Görünmez Unicode karakteri U+{ $code }
diff-unicode-character-u-resembles = Unicode karakteri U+{ $code } { $other }'ye benzer
diff-unicode-character-u-resembles-u = Unicode karakter U+{ $code } U+{ $other }'a benzer
diff-outline = Kontur
diff-filter-symbols = Filtre tanımlamaları ve başlıklar
diff-outline-empty = Uyumlu açıklamalar veya başlıklar yok.
diff-outline-limit = İlk { $count } girdiden sonuçlar gösterilmektedir.
diff-outline-entry = { $line }  { $label }
diff-search-every-line = Tüm Hatlar
diff-search-deletions = Silinen Satırlar
diff-search-additions = Eklenen Satırlar
diff-search-context = Değişmeyen Satırlar
diff-inline-blame = Satırda Blame
diff-inline-blame-paused = Bu dosya kaydedilmemiş düzenlemelere sahip olduğu için satır içi blame duraklatılmıştır.
diff-inline-blame-stale = Blame artık bu dosyaya eşleşmez. Farkı yeniden denemek için güncelleyin.
diff-json-compare = JSON Değerlerini Karşılaştır
diff-json-invalid = Her iki sürüm de geçerli JSON içermelidir. Bu değişiklikleri incelemek için metin farkı kullanın.
diff-json-same = Parçalanmış JSON değerleri eşleşiyor. Metin farkı'nda eşleşen anahtarlar ve sayı doğruluğunda farklılıklar var mı diye kontrol edin.
diff-json-shortened = ... Kalan değişiklikleri incelemek için metin diff'ini aç.

diff-json-result =
    Her yol önceki değeri (-) ve yeni değeri (+) gösterir. Diziler konum kullanır. İkiz anahtarlar son değeri kullanır.

    { $changes }

diff-external-update = Dosya GitCraft dışında değiştirildi veya doğrulanamadı. Kaydetmeden önce disk sürümünü kontrol edin.
diff-copy-unsaved = Kaydedilmemiş metin kopyala
diff-reload-working = Diskten Yeniden Yükle
diff-format-buffer = Dış Alet ile Düzenle
diff-formatter-error = Formatlama başarısız oldu
diff-formatter-unchanged = Formatlayıcı aynı metni geri döndürdü.
diff-formatter-title = Biçimli Metin Önizlemesi
diff-formatter-review = Düzenlenmiş metni inceleyin. Uygulayarak taslağı değiştirin. Dosyayı yazmak için ayrı olarak kaydedin.
diff-formatter-apply = Taslağa Uygula
diff-formatter-final-newline = Son satır mevcut
diff-formatter-no-final-newline = Son satır yok
diff-formatter-endings = LF × { $lf }, CRLF × { $crlf }, { $final_break }
diff-formatter-endings-before = Şu anki satır sonları: { $details }
diff-formatter-endings-after = Satır sonları biçimlendirildi: { $details }
diff-ignore-blank-lines = Boş Satır Değişikliklerini Yoksay
diff-character-marks = Kelimeler İçindeki Değişen Karakterleri Vurgula
diff-recovery-found = GitCraft bu dosya için kaydedilmemiş bir taslak buldu. Onu geri getirmek dosyayı diskte değişmeden bırakır.
diff-recovery-restore = Taslağı Geri Yükle
diff-recovery-remove = Kayıtlı Taslağı Sil
diff-recovery-unavailable = Taslak yedek mevcut değil. Başka bir pencere bu dosyayı düzenliyor olabilir veya yedek yazılamamış olabilir.
diff-recovery-conflict = Disk üzerindeki dosya değişti. Bu taslağı kapatmadan önce aşağıdaki metni kopyalayın. GitCraft disk sürümünü koruyacaktır.
diff-recovery-loading = Kaydedilmemiş bir taslak için kontrol ediliyor…
diff-recovery-cleanup = GitCraft yedeği kaldıramadı. Kaydedilen taslağı incelemek için dosyayı yeniden açın veya silmeyi tekrar deneyin.
diff-recovery-retry = Taslak Yedeklemeyi Yeniden Dene
diff-structure-title = { $file }'de yapılanma değişiklikleri
diff-structure-limit = Versiyon başına 1 MiB'ye kadar dosyaları karşılaştırın.
diff-compare-toml = TOML Değerlerini Karşılaştır
diff-compare-json-lines = JSON Satırlarını Karşılaştır
diff-compare-blocks = Tanımlamaları Karşılaştır
diff-json-lines-invalid = Her iki dosyadaki her satır bir JSON değeri içermelidir.

diff-json-lines-result =
    İlk yol numarası, sıfırdan başlayan kayıt indeksidir. Önceki değerler -, yeni değerler ise +'ı kullanır. İkiz anahtarlar son değeri kullanır.

    { $changes }

diff-toml-limit = Çok fazla TOML girdisi var ya da yolları çok uzun. Bunun yerine metin farkı kullanın.
diff-toml-invalid = Her iki sürüm de geçerli TOML içermelidir.
diff-toml-same = Ayrıştırılan TOML değerleri eşleşiyor. Yorumlar ve anahtar sırası dikkate alınmıyor.

diff-toml-result =
    Her yol önceki değeri (-) ve yeni değeri (+) gösterir. Dizi indeksleri sıfırdan başlar.

    { $changes }

diff-structure-source-limit = Her sürüm için en fazla 20000 satır ve satır başına en fazla 2000 bayt karşılaştırılır.
diff-structure-no-blocks = Adı verilen bloklar tanımlanmadı. Metin farkı kontrol edin.
diff-structure-order = Bildirilerin sırası değişti.
diff-structure-other = Tanınan blokların dışındaki metin veya düzen değişti.
diff-structure-same-blocks = Tanınan açıklamalar eşleşiyor. Detaylar için metin farklarını kontrol edin.

diff-structure-blocks =
    Değişen ilanlar için önceki (-) ve yeni (+) satır aralıkları. Bu özet, ilan satırında açılan bir parmaklıklı isimli blokları tanımlar. Metinlerini, biçimlendirme dahil, karşılaştırır.

    { $changes }

diff-hunk-only-line-endings =
    Yalnızca satır sonları değişti.
    { $old ->
        [crlf] CRLF
        [lf] LF
       *[mixed] karışık CRLF ve LF
    } → { $new ->
        [crlf] CRLF
        [lf] LF
       *[mixed] karışık CRLF ve LF
    }
