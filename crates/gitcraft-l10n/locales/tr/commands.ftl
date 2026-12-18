commands-select-a-commit-before-creating-a = Etiket oluşturmadan önce bir commit seçin.
commands-git-signs-all-tags = Git tüm etiketleri imzalar
commands-git-signs-annotated-tags = Git annotated etiketleri imzalar
commands-git-tag-signing-is-off = Git etiketi imzalama kapalı
commands-gits-default-key = Git'in varsayılan anahtarı

commands-commit-signing-on-open =
    Commit { $sha }
    { $summary }

    Açık üzerinde imzalama · { $signing }

commands-the-local-branch-is-no-longer = Yerel şube { $name } artık kullanılamıyor.
commands-has-no-upstream-branch-configured = { $name } için upstream dal yapılandırılmamış.
commands-the-upstream-is-missing-locally-fetch = { $upstream } yukarı akış yerel olarak eksik. Uzak depodan fetch yapın veya dalın upstream'ini güncelleyin.
commands-unresolved-gitlink-conflict = Çözülmemiş gitlink çatışması
commands-no-checkout = Checkout Yok
commands-checkout-has-local-changes = Checkout'ta Yerel Değişiklikler Var
commands-checkout-is-clean = Checkout Temiz
commands-checkout-status-unavailable = Checkout Durumu Kullanılamıyor

commands-path-configured-url-recorded-in-parent =
    Yol { $file }
    Yapılandırılmış URL { $url }

    Üst HEAD'de kaydedildi { $recorded }
    Üst indeks'te Hazırlanan Dosyalar { $staged }
    Kontrol edildi { $checked_out }
    { $status }

commands-submodule-details = Alt modül ayrıntılar
commands-leave-empty-to-inspect-only = Sadece incelemek için boş bırakın
commands-new-remote-url = Yeni uzak URL
commands-close = Kapat
commands-review-url-change = URL Değişimini Gözden Geçir
commands-git-will-also-synchronize-the-remote = Git ayrıca bu kayıtlı alt modül için uzak URL'yi senkronize edecektir.
commands-git-will-use-the-new-url = Git bu alt modül bir sonraki kez başlatıldığında yeni URL'yi kullanacaktır.

commands-gitmodules-submodule-url-current-new-the =
    { "." }gitmodules · submodule.{ $name }.url

    Mevcut
    { $url }

    Yeni
    { $new_url }

    { $sync }
    Kaydedilen revizyon ve çalışma dosyaları olduğu gibi kalır.

commands-review-submodule-url-change = Alt modül URL değişimini gözden geçir
commands-update-url = URL'yi Güncelle
commands-copied-to-clipboard = Panoya kopyalandı

commands-name-already-exists =
    { $kind ->
        [branch] { $name } dalı zaten mevcut.
       *[tag] { $name } etiketi zaten mevcut.
    }

commands-create-branch-2 = Dal oluştur
commands-create-branch-here = Burada bir dal oluştur
commands-branch-name = Dal adı
commands-create-annotated-tag = Annotasyonlu etiket yarat
commands-create-tag-2 = Etiket Yarat
commands-reading-the-target-commit-and-tag = Hedef commit ve etiket imzalama ayarlarını okuma…
commands-annotation-message = Annotation mesajı
commands-annotation-message-optional = Annotation mesajı (isteğe bağlı)
commands-tag-name = Etiket Adı
commands-enter-an-annotation-message = Bir not mesajı giriniz.
commands-new-branch-name = Yeni dal adı
commands-rename = { $name } yeniden adlandır
commands-rename-2 = Yeniden adlandır
commands-create-branch-from-stash = Stash'ten Dal Oluştur
commands-stash-changes-and-keep-staged = Hazırlanan değişiklikleri koruyarak sakla
commands-stash-untracked-files-only-2 = Yalnızca izlenmeyen dosyaları sakla
commands-stash-changes = Değişiklikleri sakla
commands-stash-title-optional = Stash başlığı (isteğe bağlı)
commands-set-an-upstream-branch-before-pulling = Pull yapmadan önce bir upstream dal ayarlayın.
commands-choose-the-remote-branch-this-local = Bu yerel dalın çekileceği uzak dalı seçin.
commands-choose-upstream = Üst akışı seç
commands-set-an-upstream-branch = Bir üst dal ayarlamak ister misin?
commands-compare-with-upstream = Yukarı akıntı ile karşılaştır
commands-reading-the-local-and-upstream-branch = Yerel ve üst dal ipuçlarını oku…
commands-fetch-a-remote-to-list-its = Uzak birini Getir ve dallarını listele.
commands-stop-tracking = Takibi bırak
commands-remote-branch-2 = Uzak dal
commands-choose-an-upstream-for = { $branch } için bir üst dal seç.
commands-authors = Yazarlar
commands-name-or-email-one-per-line = Ad veya e-posta, satır başına bir
commands-committer-date-from-utc = İşleme tarihi başlangıcı (UTC)
commands-committer-date-through-utc = İşleme tarihi bitişi (UTC)
commands-file-or-folder-path = Dosya veya dizin yolu
commands-changes-containing = İçeren değişiklikler
commands-added-or-removed-lines-matching-a = Düzenli ifadeye uyan satır eklendi veya kaldırıldı
commands-added-or-removed-text = Eklenmiş veya kaldırılmış metin
commands-content-search = İçerik arama
commands-filter-commit-history = Commit geçmişini filtrele
commands-search-the-selected-branches-across-their = Seçilen dallar genel geçmişleri boyunca aranır. Eşleştirmek için her satıra bir yazar girin.
commands-save-filter = Filtreyi Kaydet…
commands-enter-at-least-one-history-filter = Kaydetmeden önce en az bir tarih filtresi giriniz.
commands-saved-filters = Kaydedilmiş filtreler…
commands-apply-filters = Filtreleri Uygula
commands-filter-name = Filtre adı
commands-save-and-apply = Kaydet ve Uygula
commands-save-history-filter = Tarih filtresini kaydet
commands-enter-a-filter-name-of-1 = 1 ile 80 karakter arasında bir filtre adı giriniz.
commands-that-name-already-exists-choose-another = Bu isim zaten mevcut. Başka bir isim seçin veya kaydedilmiş filtreyi kaldırın.
commands-saved-filter = Kaydedilmiş filtre
commands-filters-are-saved-for-this-repository = Bu depo için filtreler kaydedilmiştir.
commands-saved-history-filters = Kayıtlı geçmiş filtreleri
commands-delete-saved-filter = Kayıtlı filtreyi sil
commands-apply-filter = Filtreyi Uygula
commands-remote-details = Uzak Detayları· { $name }
commands-reading-remote-destinations = Uzak Hedefleri Oku…
commands-fetch = Getir
commands-tracking-branches = Takip Edilen Dalları
commands-no-local-branches-track-this-remote = Yerel dallar bu uzakı takip etmiyor.
commands-current = Mevcut
commands-tracks = parçalar
commands-missing-locally = Yerel olarak kayıp
commands-edit-remote = Uzak Düzenle
commands-fetch-url = Getir URL'si
commands-name = Adı
commands-push-url = Gönder URL'si
commands-use-gits-configured-default = Git'in varsayılan ayarlarını kullan
commands-save = Kaydet
commands-enter-a-fetch-url = Bir fetch URL girin.
commands-remove = { $name }'i kaldırmak mı?
commands-remove-2 = Kaldır
commands-the-remote-and-its-remote-tracking = Uzak ve onun uzak takip dalları bu depodan kaldırılmıştır. Sunucuda hiçbir şey değişmez.
commands-create-a-new-branch-from = { $start }'den yeni bir dal oluştur
commands-create-this-as-a-new-branch = Bunu kontrol edilmiş göndermeden yeni bir dal olarak yarat
commands-folder-for-the-worktree = Çalışma ağacı klasörü
commands-branch = Dal
commands-existing-branch-or-a-new-branch = mevcut dal, ya da yeni bir dal adı
commands-a-worktree-is-a-second-working = Bir çalışma ağacı, aynı depoya ait ikinci bir çalışma klasörüdür ve kendi dalı kontrol edilmiştir.
commands-create-worktree = Çalışma ağacı oluştur
commands-checking-the-folder-and-branch = Dizin ve dal kontrol ediliyor…
commands-worktree-already-exists = Çalışma ağacı zaten mevcut
commands-edit-details = Ayrıntıları Düzenle
commands-open-worktree = Çalışma ağacını aç
commands-lock = Kilitle
commands-lock-worktree = Çalışma ağacını kilitle
commands-message-optional = Mesaj (isteğe bağlı):
commands-checking-the-folder-and-its-git = Dizin ve Git durumunu kontrol ediyorum…
commands-review-worktree-removal = Çalışma ağacı kaldırmasını gözden geçir
commands-could-not-check-worktree = Çalışma ağacını kontrol edilemedi

commands-this-worktree-is-locked-unlock-it =
    Bu çalışma ağacı kilitlidir. Kaldırmadan önce Çalışma Ağaçları menüsünden kilidini açın.

    { $path }

commands-worktree-is-locked = Çalışma ağacı kilitli

commands-the-worktree-folder-is-missing-only =
    Çalışma ağacı klasörü eksik. Yalnızca eski kaydı kaldırılacaktır.

    { $path }

commands-the-git-link-is-missing-the =
    Git bağlantısı eksik. Dizin ve içindeki dosyalar korunacak.

    { $path }

commands-unresolved-conflicts = { " " }· Çözümsüz ihtilaflar

commands-staged-unstaged-untracked-deleting-these-changes =
    Hazırlanan { $staged } · Hazırlanmamış { $unstaged } · İzlenmeyen { $untracked }{ $conflicts }

    Bu değişiklikleri silmek için ayrı bir Zorla Kaldırma onayı gerekir.

commands-no-staged-unstaged-or-untracked-changes = Hazırlanmış, hazırlanmamış veya izlenmeyen değişiklik yok. Klasör ve onun dosyaları, yok sayılan dosyalar dahil, silinecektir.
commands-remove-registration = Kaydı Kaldır
commands-remove-worktree = Çalışma ağacını kaldır
commands-remove-worktree-2 = Çalışma ağacını kaldır?

commands-the-branch-will-be-kept =
    { $intro }

    Dal korunacak.

commands-also-delete-the-branch = Ayrıca { $branch }. dalı da sil.
commands-also-delete-from-the-remote = Ayrıca uzaktaki { $upstream } de silinir
commands-save-or-discard-open-editor-changes = Kaldırmadan önce çalışma ağacındaki açık düzenleyici değişikliklerini kaydedin veya yok sayın.

commands-local-branch-will-also-be-deleted =
    { "" }

    Yerel şube { $branch } de silinecek.

commands-remote-branch-will-also-be-deleted = { " " }Uzak dal { $remote_branch } de silinecektir.

commands-this-worktree-has-local-changes-force =
    Bu çalışma ağacında yerel değişiklikler var. Zorla kaldırma klasörü ve tüm dosyaları kalıcı olarak siler:

    { $path }

    Bu klasördeki hazırlanmış dosyalar, hazırlanmamış dosyalar, izlenmeyen dosyalar ve yok sayılan dosyalar kaybolacaktır. Devam etmeden önce saklamak istediğiniz her şeyi Commit edin veya yedekleyin.{ $branches }

commands-force-remove = Zorla Kaldır
commands-force-remove-worktree = Çalışma ağacını zorla kaldır?
commands-path = Yol
commands-remote-url = Uzak URL
commands-reading-revisions-and-working-tree = Revizyonları ve çalışma ağacını okuma…
commands-initialize-gitflow = Gitflow'u başlat
commands-update-gitflow-config = Gitflow Yapılandırmasını Güncelle
commands-main-master = Main/Master
commands-develop = Geliştir
commands-feature-prefix = Özellik ön eki
commands-release-prefix = Sürüm ön eki
commands-hotfix-prefix = Hata düzeltme ön eki
commands-version-tag-prefix = Sürüm Etiket öneki
commands-changing-these-prefixes-will-cause-any = Bu öneklerin değiştirilmesi Gitflow tarafından farklı öneklerle mevcut olan herhangi bir dalı görmezden gelmeye neden olacaktır.

commands-gitflow-name =
    { $kind ->
        [feature] Özellik adı
        [release] Sürüm
       *[hotfix] Hotfix sürümü
    }

commands-gitflow-start =
    { $kind ->
        [feature] Özelliği Başlat
        [release] Sürümü Başlat
       *[hotfix] Hotfix'i Başlat
    }

commands-gitflow-finish-named =
    { $kind ->
        [feature] Özelliği Bitir· { $name }
        [release] Sürümü Bitir· { $name }
       *[hotfix] Hotfix'i Bitir· { $name }
    }

commands-delete-branch = Dalı sil
commands-tag-message = Etiket mesajı
commands-tag-message-2 = Etiket mesajı
commands-review-finish = İncelemeyi Bitir
commands-gitflow-finish-unavailable = Gitflow bitişi mevcut değil
commands-review-gitflow-finish = Gitflow incelemesini Bitir· { $name }

commands-source =
    Kaynak· { $branch }
    { $sha }

commands-previously-merged-into =
    { "" }

    Daha önce { $branch } içine birleştirildi

commands-merge-into =
    { "" }

    { $branch } içine birleştir
    { $sha }

commands-gitflow-finish =
    { $kind ->
        [feature] Özelliği Bitir
        [release] Sürümü Bitir
       *[hotfix] Hotfix'i Bitir
    }

commands-reuse-tag-at =
    { "" }
    { $tag } ve { $existing } etiketlerini tekrar kullan

commands-create-annotated-tag-on-the-merge =
    { "" }
    Birleştirme sonucunda yorumlu { $tag } etiketi oluştur.

commands-delete-the-source-branch-after-the =
    { "" }

    Birleştirmeler başarılı olduktan sonra kaynak dalını sil.

commands-keep-the-source-branch =
    { "" }

    Kaynak dalı sakla.

commands-optimize-local-git-data-rebuild-the = Yerel Git verilerini optimize edin, commit grafiğini yeniden yapın veya eski uzak takip dallarını temizleyin.
commands-run-garbage-collection = Çöp toplama programını çalıştır
commands-run-git-garbage-collection = Git çöp toplama çalıştır?
commands-git-may-remove-unreachable-objects-according = Git, yapılandırılmış süresi dolduğunda ulaşılamayan nesneleri kaldırabilir. Adı verilen dallar, etiketler ve stash girdileri kullanılabilir kalır.
commands-run-maintenance = Bakımını yürüt
commands-write-commit-graph = Commit grafiğini yaz
commands-fetch-and-prune-remotes = Uzakları getir ve buda
commands-add-a-remote-before-fetching-history = Geçmişi getirmeden önce bir uzak ekle.
commands-fetch-500-more-commits = 500 daha fazla commit getir
commands-fetch-all-history = Tüm geçmişi getir
commands-download-filtered-objects = Filtrelenmiş nesneleri indirin
commands-this-repository-already-has-complete-history = Bu depoda zaten tam bir geçmiş bulunmaktadır.
commands-choose-how-much-to-download-full = Ne kadar indirmek istediğinizi seçin. Tam geçmiş veya filtrelenmiş nesneler büyük olabilir.
commands-no-discarded-changes-to-recover = Geri alınacak atılmış değişiklik yok.
commands-backup = Yedekle
commands-recover-discarded-changes = Atılan değişiklikleri geri yükle
commands-restores-the-files-and-staging-from = Bu yedeklemeden dosyaları ve hazırlamayı geri yükler. Mevcut değişiklikleriniz çakışıyorsa, Git geri yüklemeyi reddedebilir veya çakışma bildirir.
commands-restore = Geri yükle
commands-after = Sonra
commands-before = Önce
commands-compare = Karşılaştır
commands-compare-two-versions-of-a-series = Bir dizi commit'in iki versiyonunu karşılaştırın, örneğin bir rebase'den önce ve sonra.
commands-no-commits-to-compare = Karşılaştırılacak commit yok.
commands-compare-commit-ranges-2 = Commit aralıklarını karşılaştır: { $before } → { $after }
commands-search-the-last-200-entries = Son 200 girdiyi ara
commands-pattern-for-example-psd-or-assets = Örnek (örneğin *.psd veya assets/**)
commands-track = Takip Et
commands-track-with-git-lfs = Git LFS ile takip
commands-checking-the-local-cache = Yerel önbellek kontrol ediliyor…
commands-git-lfs-cache = Git LFS önbelleği
commands-git-lfs-found-no-cached-objects = Git LFS temizlik için uygun önbelleğe alınmış nesne bulamadı.

commands-git-lfs-found-cached-totaling-older =
    { $path }

    { $count ->
        [one] Git LFS { $count } önbelleğe alınmış nesne buldu, toplam { $size }.
       *[other] Git LFS { $count } önbelleğe alınmış nesne buldu, toplam { $size }.
    }
    Daha eski revizyonlar bu dosyaları tekrar indirmeyi gerektirebilir.

commands-has-no-git-lfs-batch-endpoint =
    { $estimate }

    { $remote } bu yedekleri doğrulamak için bir Git LFS toplu uç noktasına sahip değil. Önbellek buraya gözden geçirilebilir.

commands-before-clearing-the-cache-git-lfs =
    { $estimate }

    Önbelleği temizlemeden önce, Git LFS her adayın { $remote } üzerinde yedeklendiğini kontrol eder. Doğrulama başarısız olursa temizlik durur.

commands-review-git-lfs-cache-cleanup-2 = Git LFS önbellek temizliğini gözden geçir
commands-verify-and-prune = Doğrula ve buda
commands-more-actions = Daha fazla eylem
commands-reset-to-this-commit = { $branch }'i bu commit'e sıfırla
commands-soft-keep-all-changes = Yavaş - tüm değişiklikleri sakla
commands-mixed-keep-working-copy-but-reset = Karışık - çalışma kopyasını koru ancak indeksi sıfırla
commands-hard-discard-all-changes = Zorla - tüm değişiklikleri at
commands-reset-to-this-commit-2 = { $branch }'i bu commit'e sıfırla mı?
commands-hard-reset-throws-away-all-uncommitted = Sert sıfırlama, commit edilmemiş tüm değişiklikleri siler. Geri al işlemi dalı önceki konumuna taşıyabilir ancak silinen değişiklikleri geri getiremez.
commands-reset-hard = Hard Sıfırla
commands-fast-forward-to = Hızlı ilerleme { $branch }'den { $to }'ye.
commands-merge-into-2 = { $branch }'i { $into }'ya birleştir
commands-rebase-onto = { $branch }'i { $onto }'ya yeniden temel al
commands-push-2 = Gönder { $branch }
commands-move-to-without-a-merge-commit = { $branch }'i birleştirme commit'i olmadan { $to } konumuna taşı.
commands-merge-into-git-fast-forwards-when = { $branch }'i { $into }'ya birleştir. Git mümkün olduğunda hızlı ileri sarar.
commands-replay-s-commits-on-top-of = { $branch }'in commit'lerini { $onto }'nun üzerine yeniden oynat.
commands-send-to-its-configured-push-destination = { $branch }'i yapılandırılmış gönderme hedefine gönder.
commands-runs-in = { " " }{ $worktree }'da çalışıyor.
commands-checks-out-in-this-worktree = { " " }Bu çalışma ağacında { $branch }'i kontrol et
commands-updates-the-current-worktree = { " " }Mevcut çalışma ağacını güncelle
commands-one-of-the-selected-refs-is = Seçilmiş referanslardan biri artık mevcut değildir.
commands-one-of-the-selected-branches-changed = Seçili dallardan biri değiştirildi. Mevcut dalları inceleyip tekrar deneyin.
commands-check-out-or-first-to-merge = Birleştirmek veya yeniden tabanlamak için önce { $target } veya { $source }u checkout edin.
commands-start-a-pull-request-from-into = { $source }'dan { $into }'ya bir çekme isteği başlat.
commands-open-the-pull-request-form-with = Bu dallar seçilmiş olarak çekme isteği formunu açın.
commands-branch-actions-2 = Dal İşlemleri…
commands-checkout-2 = { $name } konumuna geç
commands-open-worktree-for = { $name } için çalışma ağacı aç
commands-squash-merge-into = { $branch }'i { $into }'ya sıkıştırılmış birleştir
commands-interactive-rebase-onto = { $branch } üzerinde { $onto }a etkileşimli yeniden tabanlama
commands-push-3 = Gönder { $name }
commands-compare-with-upstream-2 = { $upstream } ile karşılaştır
commands-pull-fast-forward-only = { $name }'i çek (sadece fast-forward)
commands-start-a-pull-request-from = { $name } için bir çekme isteği başlat
commands-the-hosting-service = barındırma hizmeti
commands-view-pull-request-on = { $host }'ta #{ $number } numaralı çekme isteğini görüntüle
commands-copy-link-for-pull-request = #{ $number } numaralı çekme isteği için bağlantıyı kopyala
commands-explain-branch-changes-preview = Dal değişikliklerini yapay zekâ ile açıkla (önizleme)
commands-set-upstream-now-deleted = Üst Akışı Ayarla (şimdi { $upstream }, silindi)
commands-set-upstream-now = Üst Akışı Ayarla (şimdi { $upstream })
commands-create-worktree-from = { $name } ile çalışma ağacı oluştur
commands-rename-commit = Commit'i yeniden adlandır
commands-create-tag-here = Burada bir etiket oluştur
commands-remove-worktree-and-delete = Çalışma ağacını kaldır ve { $name }'i sil…
commands-delete = { $name }'i Sil
commands-delete-2 = { $n }'i silmek mi?
commands-delete-3 = Sil
commands-the-branch-label-is-removed-you = Dalı etiketi kaldırıldı. Bunu Geri Al tuşuna basarak geri alabilirsiniz.
commands-delete-and = { $branch } ve { $upstream }'yi sil.…
commands-delete-and-2 = { $branch } ve { $upstream }'yi siler misin?
commands-the-local-branch-is-removed-undo = Yerel dal kaldırılır ({ app-undo } onu geri getirir) ve { $upstream } uzak sunucuda herkes için silinir.
commands-delete-both = Her ikisini de sil
commands-delete-from-the-remote = { $branch }'i uzaktan kumandadan silmek mi?
commands-this-removes-the-branch-on-the = Bu, uzak sunucudaki dalları herkes için kaldırır.
commands-hide-in-the-graph = Grafikte gizle
commands-show-in-the-graph = Grafikte göster
commands-solo = Tekil
commands-stop-soloing-this-branch = Bu dalın tek başına çalışmasını durdur
commands-pin-to-left = Sola Sabitle
commands-unpin-from-left = Soldan Sabitlemeyi Kaldır
commands-stop-soloing-all-branches = Tüm dallar için soloyu durdur
commands-copy-branch-name = Dalı adını kopyala
commands-copy-commit-sha = commit sha'sını kopyala
commands-copy-link-to-branch = Dalı kopyala
commands-checkout-the-commit-at = { $name } commit'ini checkout et
commands-stop-solo = Solo'yu durdur
commands-show-annotation = Annotasyonu göster
commands-this-tag-has-no-annotation = Bu etiketin bir yorumu yok.
commands-push-to-remote = { $name }'i uzak sunucuya gönder
commands-delete-from-remote = Uzaktaki { $name }'i sil
commands-delete-from = { $tag }'i { $remote }'den sil?
commands-delete-remote-tag = Uzak Etiketi Sil
commands-this-deletes-the-tag-on-the = Bu uzaktaki etiketi herkes için siler. Yerel etiketiniz korunur.
commands-delete-locally = { $name } yerel olarak silin
commands-copy-tag-name = Etiket adını kopyala
commands-copy-link-to-this-tag = Bu etikete bağlantıyı kopyala
commands-cherry-pick-commit = Seçili commit'i uygula
commands-revert-commit = Commit değişikliklerini tersine çevir
commands-relative-to-parent = { $number } ebeveynine göre: { $sha }{ $summary }
commands-relative-to-parent-2 = { $action }'in ebeveyn { $number }'ye olan ilişkisi?
commands-cherry-pick-merge-against-parent = Birleştirmenin değişikliklerini ebeveyn { $number } ({ $parent }) ile karşılaştır.
commands-revert-merge-against-parent = Birleştirmenin değişikliklerini ebeveyn { $number } ({ $parent }) ile geri al.
commands-cherry-pick = Cherry Pick
commands-revert = Geri al
commands-bisect = Bisect
commands-mark-this-commit-good = Bu commit'i iyi olarak işaretle
commands-mark-this-commit-bad = Bu commit'i kötü olarak işaretle
commands-skip-this-commit = Bu commit'i atla
commands-start-bisect-here-bad = İki kenar burada başla (kötü)
commands-known-good-commit-branch-or-tag = Bilinen iyi commit, dal veya etiket
commands-start-bisect = Bisect'i Başlat

commands-squash-commits =
    { $count ->
        [one] { $count } commit'i sıkıştır
       *[other] { $count } commit'i sıkıştır
    }

commands-cherry-pick-commits =
    { $count ->
        [one] { $count } commit'i cherry pick et
       *[other] { $count } commit'i cherry pick et
    }

commands-checkout-branch = Checkout dalı
commands-checkout-this-commit-detached-head = Bu commit'i checkout et (ayrık HEAD)
commands-this-commit = bu commit
commands-create-worktree-from-2 = Çalışma ağacının kaynağı
commands-create-annotated-tag-here = Burada yorumlu etiket oluştur
commands-copy-commit-message = commit mesajını kopyala
commands-copy-link-to-this-commit = bu commit'e bağlantıyı kopyala
commands-create-fixup-commit-for-this-commit = bu commit için bir fixup commit oluştur
commands-commit-the-currently-staged-changes-as = Şu anda hazırlanmış değişiklikleri "{ $summary }" için bir düzeltme olarak Commit edin mi?
commands-create-fixup = Fixup Oluştur
commands-create-fixup-commit = fixup commit oluştur
commands-rebase-onto-this-commit = { $branch }'i bu commit üzerine rebase et
commands-edit-commit-history = commit geçmişini düzenle
commands-create-patch-from-commit = commit'ten yama oluştur
commands-share-a-private-patch = Özel bir patch paylaş
commands-push-and-start-a-pull-request = { $branch }'i gönder ve bir çekme isteği başlat
commands-compare-commit-against-working-directory = Commit'i çalışma diziniyle karşılaştır
commands-copy-branch-name-2 = Dalı adını kopyala: { $name }
commands-pin-to-left-2 = Sola Sabitle: { $name }
commands-unpin-from-left-2 = { $name }'i Soldan Sabitlemeyi Kaldır
commands-solo-2 = Tekil: { $name }
commands-select-a-commit-on-the-checked = Kontrol edilen daldaki bir commit seç

commands-interactive-rebase-children-of =
    { $count ->
        [one] { $sha }'nın { $count } çocuğu için interaktif rebase
       *[other] { $sha }un { $count } alt dalı üzerinde etkileşimli yeniden tabanlama
    }

commands-interactive-rebase-from-here = Interaktif Rebase { $branch } buradan

commands-recompose-commits-with-ai =
    { $count ->
        [one] Buradan { $count } commit'i AI ile yeniden düzenle
       *[other] Buradan { $count } commit'i yapay zeka ile yeniden oluştur
    }

commands-squash-into-the-commit-below = Aşağıdaki commit'e sıkıştır
commands-drop-commit = Commit'i sil
commands-move-commit-up = Commit'i yukarı taşı
commands-move-commit-down = Commit'i aşağı taşı
commands-apply-stash = Stash'i Uygula
commands-create-branch-from-stash-2 = Stash'ten Dal Oluştur…
commands-edit-stash-message = Stash mesajını düzenle
commands-stash-message = Stash mesajı
commands-delete-stash = Stash'i Sil
commands-delete-this-stash = Bu stash'i sil?
commands-copy-stash-sha = Stash sha'sını kopyala
commands-apply-stashed-file = Stash'lenmiş dosyayı uygula
commands-restore-file-from-this-commit = Bu commit'ten dosyayı geri yükle
commands-replace-in-the-working-folder-with = Çalışan dizindeki { $file }'in yerine { $sha }'den gelen sürümü konulsun mu? Değişiklikleri, Eylemler'den geri yükleyebileceğiniz bir yedek olarak saklanır.
commands-restore-this-file = Bu dosyayı Geri Yükle?
commands-unstage = Hazırlıktan çıkar
commands-stage = Hazırla
commands-stash-file = Dosyayı sakla
commands-discard-changes = Değişiklikleri at
commands-discard-unstaged-changes-to-the-rename = { $file } dosyasındaki hazırlanmamış değişiklikler atılsın mı? Yeniden adlandırma hazırlanmış olarak kalacak. Bu işlem geri alınabilir.
commands-discard-all-changes-to-you-can = { $file } dosyasındaki tüm değişiklikler atılsın mı? Bu işlem geri alınabilir.
commands-discard = Vazgeç
commands-discard-changes-2 = Değişiklikleri At?
commands-ignore-this-file = Bu dosyayı görmezden gel
commands-ignore-all-files-in = "{ $folder }"deki tüm dosyaları görmezden gel
commands-ignore-all-files-with-extension = Uzantısı { $extension } olan tüm dosyaları görmezden gel
commands-ignore = Göz ardı Et
commands-ignore-and-stop-tracking = Göz ardı et ve takip etmeyi durdur
commands-track-files-with-git-lfs = Git LFS ile { $extension } dosya izleyebilirsiniz
commands-create-patch-from-file-changes = Dosya değişikliklerinden yamalar oluştur
commands-delete-file = Dosyayı sil
commands-delete-file-2 = Dosyayı sil
commands-delete-this-file = Bu dosya silinsin mi?
commands-permanently-delete-from-the-working-directory = { $file } çalışma dizininden kalıcı olarak silinsin mi? Hazırlanmamış veya izlenmeyen içerik kaybolacak. Hazırlanan değişiklikler korunacak.
commands-lock-file = Dosyayı kilitle
commands-unlock-file = Dosya kilidini aç
commands-track-this-extension-and-require-a = Bu uzantıyı takip et ve bir kilit gerektir
commands-git-lfs = Git LFS
commands-open-in-external-diff-tool = Dış Diff Aracında Aç
commands-open-in-external-merge-tool = Dış Birleştirme Aracında Aç
commands-copy-file-path = Dosya yolunu kopyala

commands-stage-files =
    { $count ->
        [one] { $count } dosyayı hazırla
       *[other] { $count } dosyayı hazırla
    }

commands-unstage-files =
    { $count ->
        [one] { $count } dosyayı hazırlamama
       *[other] { $count } dosyayı hazırlamama
    }

commands-stash-files =
    { $count ->
        [one] { $count } dosyayı sakla
       *[other] { $count } dosyayı sakla
    }

commands-discard-changes-to-files =
    { $count ->
        [one] { $count } dosyadaki değişiklikleri at
       *[other] { $count } dosyadaki değişiklikleri at
    }

commands-discard-all-changes-to-files =
    { $count ->
        [one] { $count } dosyadaki tüm değişiklikler atılsın mı? Bu işlem geri alınabilir.
       *[other] { $count } dosyadaki tüm değişiklikler atılsın mı? Bu işlem geri alınabilir.
    }

commands-delete-files =
    { $count ->
        [one] { $count } dosya sil
       *[other] { $count } dosya silin
    }

commands-delete-these-files = Bu dosyaları silmek ister misin?

commands-permanently-delete-files =
    { $count ->
        [one] Çalışan dizinin içindeki { $count } dosya kalıcı olarak silinsin mi?
       *[other] Çalışan dizinin içindeki { $count } dosya kalıcı olarak silinsin mi?
    }

commands-delete-files-2 = Dosyaları Sil
commands-copy-file-paths = Dosya yollarını kopyala
commands-copy-file-contents-to-clipboard = Dosya içeriğini klipboard' a kopyala
commands-open-in = { $editor }da Aç
commands-open-file-in-default-program = Dosyayı varsayılan programda aç
commands-file-history-2 = Dosya Tarihi
commands-containing-folder-history = Dizin geçmişini içeren
commands-repo-actions = Depo İşlemleri
commands-navigation = Navigasyon
commands-command-palette = Komut Paleti
commands-ui = UI
commands-fetch-all = Tümünü getir
commands-pull = Çek
commands-push = Gönder
commands-create-branch = Dal oluştur
commands-checkout = Geçiş yap
commands-switch-branch = Dal değiştir
commands-branch-actions = Dal İşlemleri
commands-merge-rebase-fast-forward-compare-branches = birleştir rebase hızlı ilerleme karşılaştır dalları çek ve bırak
commands-create-tag = Etiket Yarat
commands-stash = Sakla
commands-stash-and-keep-staged-changes = Hazırlanan değişiklikleri koruyarak sakla
commands-stash-untracked-files-only = Yalnızca izlenmeyen dosyaları sakla
commands-pop-stash = Stash pop
commands-stage-all-changes = Tümünü hazırla
commands-unstage-all-changes = Tümünü hazırlıktan çıkar
commands-discard-all-changes = Tüm değişiklikleri at
commands-reset-hard-all = reset hard tümünü sıfırla
commands-undo = Geri al
commands-redo = Yinele
commands-focus-commit-message = Commit mesajına odaklan
commands-view-working-directory-changes-wip = çalışma dizini değişikliklerini göster wip
commands-search-commits = Commit ara
commands-review-commit-ai-context = Commit AI Bağlamını İncele
commands-file-history = dosya geçmişi
commands-history = Geçmiş
commands-blame = Blame
commands-open-repo-in-vs-code = Depoyu VS Code'da Aç
commands-command-line-console = komut satırı konsolu
commands-open-external-terminal = Dış Terminal Aç
commands-folder-explorer-finder = Klasör Gezgini Bulucu
commands-open-in-file-manager = Dosya Yöneticisi'nde Aç
commands-open-in-external-diff-merge-tool = Dış Diff/Birleştirme Aracında Aç
commands-configure-gitflow = Gitflow'u Yapılandır
commands-configure-lfs = lfs yapılandır
commands-initialize-lfs-on-this-repo = Bu depo üzerinde LFS'yi başlat
commands-prune-lfs-storage = lfs depolamasını buda
commands-review-git-lfs-cache-cleanup = Git LFS Önbelleği Temizliğini Gözden Geçir
commands-configure-commit-signing = Commit İmzalama Yapılandır
commands-gpg-ssh-accounts-identity = gpg ssh hesap kimliği
commands-add-remote = Uzak depo ekle
commands-set-upstream = Üst Akışı Ayarla
commands-add-a-new-worktree = Yeni bir çalışma ağacı ekle
commands-add-submodule = Alt Modül Ekle
commands-compare-commit-ranges = Commit aralıklarını karşılaştır
commands-repository-maintenance = Depo bakımı
commands-go-to-head = HEAD'e Git
commands-go-to-line = Satıra git
commands-next-change = Sonraki Değişim
commands-previous-change = Önceki Değişim
commands-fetch-more-repository-history = Daha fazla depo geçmişini getir
commands-recover-commits-from-reflog = Reflog'dan commit'leri geri al
commands-clean-up-local-branches = Yerel dalları temizle
commands-github-gitlab-bitbucket-azure-jira-trello = github gitlab bitbucket azure jira trello bağla
commands-integrations = Entegrasyonlar
commands-sparse-checkout = Seyrek Kontrol
commands-new-tab = Yeni sekme
commands-close-tab = Sekmeyi kapat
commands-reopen-closed-tab = Kapalı Sekmeyi Yeniden Aç
commands-open-tabs-list = Açık Sekmeler Listesi
commands-jump-to-the-next-open-tab = Bir sonraki açık sekmeye atla
commands-jump-to-the-previous-open-tab = Önceki açık sekmeye atla
commands-move-tab-left = Sekmeyi sola taşı
commands-reorder-rearrange = Yeniden sırala düzenle
commands-move-tab-right = Sekmeyi sağa taşı
commands-select-tab-1 = 1. Seçimciyi Seç
commands-select-tab-2 = Sekme 2'yi Seç
commands-select-tab-3 = Sekme 3'ü Seç
commands-select-tab-4 = Sekme 4'ü Seç
commands-select-tab-5 = Sekme 5'i Seç
commands-select-tab-6 = Sekme 6'yı Seç
commands-select-tab-7 = Sekme 7'yi Seç
commands-select-tab-8 = Sekme 8'i Seç
commands-select-tab-9 = Sekme 9'u Seç
commands-open-repo = Depo aç
commands-search-for-a-repository-to-open = Açmak için bir depo ara
commands-clone-repo = Depoyu klonla
commands-init-repo = Depo oluştur
commands-initialize-create = Başlat Oluştur
commands-open-workspaces = Açık İş Alanları
commands-manage-workspaces = İş alanlarını yönet
commands-workspace-group-repositories-create-delete-expor = çalışma ağacı grupları depolar oluştur sil dışa aktar
commands-open-repo-management = Açık Depolama Yönetimi
commands-repositories-favorites-recent-fetch-all-pull = Depolar favoriler yakın zamanda getir hepsini çek hepsini çek
commands-open-favorite-repo-1 = Favori Depolama 1' i Aç
commands-open-favorite-repo-2 = Favori Depo 2'yi Aç
commands-open-favorite-repo-3 = Favori Depo 3'ü Aç
commands-open-favorite-repo-4 = Favori Depo 4'ü Aç
commands-open-favorite-repo-5 = Favori Depo 5'i Aç
commands-open-favorite-repo-6 = Favori Depo 6' yı Aç
commands-open-favorite-repo-7 = Favori Depolama 7'yi Aç
commands-open-favorite-repo-8 = Favori Depo 8'i Aç
commands-open-favorite-repo-9 = Favori Depo 9' u Aç
commands-toggle-command-palette = Komut Paletini Değiştir
commands-toggle-left-panel = Sol Paneli Tuşla
commands-toggle-commit-details-panel = Commit Detayları Panelini Aç/Kapat
commands-in-app-terminal-command-line-console = uygulama içi terminal komut satırı konsolu
commands-toggle-terminal-panel = Terminal Panelini Değiştir
commands-new-terminal-tab = Yeni Terminal Seçeneği
commands-close-terminal-tab = Terminal Seçeneğini Kapat
commands-next-terminal-tab = Sonraki Terminal Seçeneği
commands-previous-terminal-tab = Önceki Terminal Seçeneği
commands-select-terminal-tab-1 = Terminal Seçim 1
commands-select-terminal-tab-2 = Terminal Seçim 2
commands-select-terminal-tab-3 = Terminal Seçim 3
commands-select-terminal-tab-4 = Terminal Seçim 4
commands-select-terminal-tab-5 = Terminal Seçim 5
commands-select-terminal-tab-6 = Terminal Seçim 6
commands-select-terminal-tab-7 = Terminal Seçim 7
commands-select-terminal-tab-8 = Terminal Seçim 8
commands-select-terminal-tab-9 = Terminal Seçim 9
commands-increase-zoom = Yakınlaştırmayı artır
commands-decrease-zoom = Yakınlaştırmayı azalt
commands-reset-zoom = Yakını sıfırla
commands-toggle-toolbar-labels = Araç Çubuğu Etiketlerini Değiştir
commands-toggle-menus-in-title-bar = Başlık Çubuğundaki Menüleri Değiştir
commands-switch-theme = Temayı Değiştir
commands-switch-to-profile = Profile Geç
commands-keyboard-shortcuts = Klavye kısayolları
commands-preferences-options = tercihler seçenekleri
commands-settings = Ayarlar
commands-activity-log = Etkinlik Kaydı
commands-logs = günlükler
commands-filter-the-left-panel = Sol paneli filtreleme
commands-toggle-full-screen = Tam Ekran
commands-global = Genel
commands-repository = Depo
commands-terminal = Terminal
commands-open-a-repository-first = Önce bir depo aç
commands-open-a-files-changes-first = Önce bir dosyanın değişikliklerini aç
commands-external-comparison-of-saved-commits-ranges = Kaydedilmiş commit'ler, aralıklar ve stash'ler için harici karşılaştırma mevcut değil. Bu seçim için uygulama içi diff'i kullanın.
commands-there-is-no-favorite-repository = Favori depo { $number } yok.
commands-editor-ide = { $group } editör ide
commands-open-repo-in = Depoyu { $name }da Aç
commands-local-branch = yerel dal
commands-remote-branch = uzak dal
commands-tag = Etiket
commands-current-choice = şu anki
commands-workspace = Çalışma alanı

commands-workspace-repositories =
    { $count ->
        [one] { $count } depo
       *[other] { $count } depo
    }

commands-local = Yerel
commands-remote = Uzak
commands-branches = Dallar
commands-tags = Etiketler
commands-files = Dosyalar
commands-search-for-commands-and-actions-e = Komut ve eylem ara (ör. Depo aç)
commands-search-for-a-branch-to-checkout = Checkout etmek için bir dal ara
commands-choose-the-source-branch = Kaynak dalını seç
commands-choose-the-target-branch-or-tag = Hedef dal ya da etiketi seçin
commands-search-for-a-file-to-view = Bir dosyayı arayın, geçmişini/blame'ini görüntüleyin
commands-search-for-a-file-to-view-2 = Bir dosyayı arayın, kimin ne yaptığını görüntüleyin (yani blame'ini)
commands-search-for-a-theme-to-switch = Geçilecek bir tema arayınız
commands-search-for-a-profile-to-switch = Geçilecek profili ara
commands-search-for-a-workspace-to-open = Açılması gereken bir çalışma alanı ara
commands-loading-files = Dosyalar yükleniyor…
commands-no-matches = Eşleşme yok
commands-filter-shortcuts-f = Filtreleme Kısayolları ({ $menu } + F)
commands-preview-default-for = { $command } için önizleme varsayımı
commands-reset = Sıfırla
commands-press-keys = Basın tuşları…
commands-click-then-press-the-new-keys = Tıkla, sonra yeni tuşları bas (Esc iptal eder, Backspace silmeye yarar)
commands-same-scope-conflict = Aynı kapsam çatışması
commands-context-overlap = Kontekst örtüşmesi
commands-available-throughout-gitcraft-including-its-text = GitCraft'ta mevcuttur, metin alanları da dahil.
commands-available-throughout-gitcraft-when-a-text = Bir metin alanı odaklanmadığında GitCraft boyunca mevcuttur.
commands-requires-an-open-repository-editor-shortcuts = Açık bir depo gerektirir. Panelleri anahtarı yönettiğinde, düzenleyici kısayolları öncelik alır.
commands-controls-the-built-in-terminal-for = Aktif depo için iç terminali kontrol eder.

commands-also-assigned-to =
    { $scope }
    { $hint }

    Ayrıca atanmış
    { $others }

commands-no-shortcut = Kısayol yok
commands-default = Varsayılan · { $shortcut }
commands-restore-default = Varsayılanı Geri Yükle
commands-cancel = İptal
commands-default-also-assigned-to = Varsayılan olarak { $overlaps }'e de atandı
commands-built-in = Dahili
commands-select-a-graph-row = Bir grafik satırı seç
commands-stage-or-unstage-the-file-in = Farktaki dosyayı hazırlayın veya hazırlamayın
commands-save-file-edits = Dosya düzenlemelerini kaydet
commands-custom-shortcuts-need-ctrl-alt-or = Özel kısayolların Ctrl, Alt veya platform değiştirici (veya F tuşu) gerektirir.
commands-arrow-keys-or-j-k = ↑ / ↓ veya J / K
commands-home-end-keys = Home / End
commands-select-the-first-or-last-graph-row = İlk veya son yüklenen grafik satırını seç
commands-clear-the-graph-selection-or-close = Grafik seçimini sil veya aktif görüntüyü kapa
commands-commit-from-the-summary-or-description = Özet veya açıklamadan commit yap

commands-discard-review-details =
    { $prompt }

    { $items }

commands-discard-inverse-preview =
    { $file }'a uygulanacak değişiklikler (+ bir satırı geri yükler, - bir satırı kaldırır)

    { $changes }

commands-discard-preview-limited = Önizleme kısaltıldı. Etkinlik tüm seçkini içerir.
commands-select-the-line-in-the-file-editor = Dosya düzenleyicisinde satırı seç, sonra bir sonrakini
commands-insert-a-line-below-or-above-in-the = Dosya düzenleyicisinde bir satır yukarıda veya aşağıda ekle
commands-indent-or-outdent-lines-in-the-file = Dosya düzenleyicisinde satırları girinti yap veya çıkar
commands-expand-or-shrink-the-selection-in-the = Dosya düzenleyicisindeki seçimi genişlet veya daralt

commands-discard-inverse-with-mode =
    { $file }'daki bu satırları yok saymak, aşağıdaki dosya mod değişikliğini de tersine çevirir.
    { $mode }

    Geri yüklemek için satırlar (+) veya kaldırmak için satırlar (-)
    { $changes }
