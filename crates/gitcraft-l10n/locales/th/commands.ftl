commands-select-a-commit-before-creating-a = เลือกคอมมิตก่อนสร้างแท็ก
commands-git-signs-all-tags = เซ็นรับรองแท็กทั้งหมดของ Git
commands-git-signs-annotated-tags = Git ลงลายเซ็นให้แท็กที่มีคำอธิบายประกอบ
commands-git-tag-signing-is-off = การลงชื่อ Git tag ปิดอยู่
commands-gits-default-key = กุญแจปริยายของ Git

commands-commit-signing-on-open =
    คอมมิต { $sha }
    { $summary }

    ลงชื่อบนเปิด · { $signing }

commands-the-local-branch-is-no-longer = สาขา local { $name } ไม่พร้อมใช้งานแล้ว
commands-has-no-upstream-branch-configured = { $name } ไม่มี upstream branch กำหนดค่าไว้
commands-the-upstream-is-missing-locally-fetch = { $upstream } ของ upstream หายไปในเครื่อง ดึงข้อมูลจาก remote หรืออัปเดต upstream ของสาขา
commands-unresolved-gitlink-conflict = ยังไม่ได้แก้ไขความขัดแย้ง gitlink
commands-no-checkout = ไม่มีการเช็คเอาท์
commands-checkout-has-local-changes = การเช็คเอาท์มีไฟล์ที่เปลี่ยนแปลงในเครื่อง
commands-checkout-is-clean = การเช็คเอาท์สะอาด
commands-checkout-status-unavailable = สถานะการเช็คเอาท์ไม่พร้อมใช้งาน

commands-path-configured-url-recorded-in-parent =
    พาธ { $file }
    URL ที่กำหนดค่าไว้ { $url }

    บันทึกไว้ใน parent HEAD { $recorded }
    มีไฟล์ที่เตรียมแล้วใน index ของ parent { $staged }
    เช็คเอาท์ { $checked_out }
    { $status }

commands-submodule-details = รายละเอียดของโมดูลย่อย
commands-leave-empty-to-inspect-only = เว้นว่างไว้เพื่อตรวจสอบเท่านั้น
commands-new-remote-url = ที่อยู่ URL ระยะไกลใหม่
commands-close = ปิด
commands-review-url-change = ตรวจสอบการเปลี่ยนแปลงที่อยู่ URL
commands-git-will-also-synchronize-the-remote = Git จะทำการปรับปรุงที่อยู่ URL ระยะไกลของโมดูลย่อยที่ได้จดทะเบียนไว้ด้วย
commands-git-will-use-the-new-url = Git จะใช้ที่อยู่ URL ใหม่ในครั้งต่อไปที่โมดูลย่อยนี้ถูกเริ่มต้น

commands-gitmodules-submodule-url-current-new-the =
    { "." }gitmodules · submodule.{ $name }.url

    ปัจจุบัน
    { $url }

    ใหม่
    { $new_url }

    { $sync }
    revision ที่บันทึกและไฟล์ working ยังคงเป็นเช่นเดิม

commands-review-submodule-url-change = ตรวจสอบการเปลี่ยนแปลงที่อยู่ URL ของมอดูลย่อย
commands-update-url = ปรับปรุงที่อยู่ URL
commands-copied-to-clipboard = คัดลอกไปยังคลิปบอร์ด

commands-name-already-exists =
    { $kind ->
        [branch] สาขา { $name } มีอยู่แล้ว
       *[tag] แท็ก { $name } มีอยู่แล้ว
    }

commands-create-branch-2 = สร้างสาขา
commands-create-branch-here = สร้างสาขาที่นี่
commands-branch-name = ชื่อสาขา
commands-create-annotated-tag = สร้างป้ายกำกับที่มีคำอธิบาย
commands-create-tag-2 = สร้างป้ายกำกับ
commands-reading-the-target-commit-and-tag = กำลังอ่านการตั้งค่าการเซ็นเซอร์การคอมมิทและแท็กของเป้าหมาย…
commands-annotation-message = ข้อความคำอธิบาย
commands-annotation-message-optional = ข้อความคำอธิบาย (ทางเลือก)
commands-tag-name = ชื่อแท็ก
commands-enter-an-annotation-message = ป้อนข้อความคำอธิบาย
commands-new-branch-name = ชื่อสาขาใหม่
commands-rename = เปลี่ยนชื่อ { $name }
commands-rename-2 = เปลี่ยนชื่อ
commands-create-branch-from-stash = สร้างสาขาจาก stash
commands-stash-changes-and-keep-staged = เก็บชั่วคราวโดยคงการเปลี่ยนแปลงที่เตรียมไว้
commands-stash-untracked-files-only-2 = เก็บเฉพาะไฟล์ที่ไม่ได้ติดตามไว้ชั่วคราว
commands-stash-changes = Stash การเปลี่ยนแปลง
commands-stash-title-optional = ชื่อเรื่องของ stash (ทางเลือก)
commands-set-an-upstream-branch-before-pulling = ตั้งค่า upstream branch ก่อน pull
commands-choose-the-remote-branch-this-local = เลือก remote branch ที่สาขา local นี้ควร pull มา
commands-choose-upstream = เลือก upstream
commands-set-an-upstream-branch = ตั้งค่า upstream branch หรือไม่?
commands-compare-with-upstream = เปรียบเทียบกับ upstream
commands-reading-the-local-and-upstream-branch = การอ่าน tip ของสาขา local และ upstream…
commands-fetch-a-remote-to-list-its = ดึงข้อมูลจาก remote เพื่อแสดงรายการสาขา
commands-stop-tracking = หยุดติดตาม
commands-remote-branch-2 = สาขาจากรีโมท
commands-choose-an-upstream-for = เลือก upstream สำหรับ { $branch }
commands-authors = ผู้เขียน
commands-name-or-email-one-per-line = ชื่อหรืออีเมล์ หนึ่งบรรทัด
commands-committer-date-from-utc = วันที่คอมมิทตั้งแต่ (UTC)
commands-committer-date-through-utc = วันที่คอมมิชชั่น (UTC)
commands-file-or-folder-path = พาธของแฟ้มหรือโฟลเดอร์
commands-changes-containing = การเปลี่ยนแปลงที่มี
commands-added-or-removed-lines-matching-a = เพิ่มหรือลบบรรทัดที่ตรงกับ regular expression
commands-added-or-removed-text = ข้อความที่เพิ่มหรือลบ
commands-content-search = ค้นหาเนื้อหา
commands-filter-commit-history = กรองประวัติคอมมิต
commands-search-the-selected-branches-across-their = ค้นหาในสาขาที่เลือกตลอดประวัติทั้งหมด พิมพ์ชื่อผู้เขียนหนึ่งคนต่อบรรทัดเพื่อจับคู่ทั้งหมด
commands-save-filter = บันทึกตัวกรอง…
commands-enter-at-least-one-history-filter = โปรดป้อนอย่างน้อยตัวกรองประวัติการใช้งานหนึ่งตัวก่อนที่จะบันทึก
commands-saved-filters = ตัวกรองที่บันทึกไว้…
commands-apply-filters = ปรับใช้ตัวกรอง
commands-filter-name = ชื่อตัวกรอง
commands-save-and-apply = บันทึกและใช้
commands-save-history-filter = บันทึกตัวกรองประวัติการใช้งาน
commands-enter-a-filter-name-of-1 = ป้อนชื่อตัวกรอง ระยะเวลาระหว่าง 1 ถึง 80 ตัวอักษร
commands-that-name-already-exists-choose-another = มีชื่อนี้อยู่แล้ว โปรดเลือกชื่ออื่น หรือลบตัวกรองที่บันทึกไว้ออกไป
commands-saved-filter = ตัวกรองที่บันทึกไว้
commands-filters-are-saved-for-this-repository = ตัวกรองจะถูกบันทึกไว้สำหรับแหล่งจัดเก็บนี้
commands-saved-history-filters = ตัวกรองประวัติการบันทึก
commands-delete-saved-filter = ลบตัวกรองที่บันทึกไว้
commands-apply-filter = ปรับใช้ตัวกรอง
commands-remote-details = รายละเอียดของระบบระยะไกล· { $name }
commands-reading-remote-destinations = กำลังอ่านที่ตั้งระยะไกล…
commands-fetch = ดึงข้อมูล
commands-tracking-branches = สาขาที่ติดตาม
commands-no-local-branches-track-this-remote = ไม่มีสาขาในท้องถิ่นติดตามรีโมทนี้
commands-current = ปัจจุบัน
commands-tracks = แทร็ก
commands-missing-locally = ขาดหายไปในเครื่อง
commands-edit-remote = แก้ไขทางไกล
commands-fetch-url = URL สำหรับ Fetch
commands-name = ชื่อ
commands-push-url = URL สำหรับ Push
commands-use-gits-configured-default = ใช้ค่าปริยายที่ตั้งค่าไว้ของ Git
commands-save = บันทึก
commands-enter-a-fetch-url = ป้อนที่อยู่ URL ของการดึงข้อมูล
commands-remove = ลบ { $name }?
commands-remove-2 = นำออก
commands-the-remote-and-its-remote-tracking = ลบ remote และ remote-tracking branches ของมันออกจากคลังโค้ดนี้ ไม่มีอะไรบนเซิร์ฟเวอร์เปลี่ยนแปลง
commands-create-a-new-branch-from = สร้างสาขาใหม่จาก { $start }
commands-create-this-as-a-new-branch = สร้างเป็นสาขาใหม่จากคอมมิทที่เช็คเอาต์แล้ว
commands-folder-for-the-worktree = โฟลเดอร์สำหรับ worktree
commands-branch = สาขา
commands-existing-branch-or-a-new-branch = สาขาที่มีอยู่ หรือชื่อสาขาใหม่
commands-a-worktree-is-a-second-working = worktree คือโฟลเดอร์ทำงานที่สองสำหรับ repository เดียวกัน พร้อม branch ที่ถูกเช็คเอาท์
commands-create-worktree = สร้าง Worktree
commands-checking-the-folder-and-branch = กำลังตรวจสอบโฟลเดอร์และสาขา…
commands-worktree-already-exists = มี Worktree อยู่แล้ว
commands-edit-details = แก้ไขรายละเอียด
commands-open-worktree = เปิด Worktree
commands-lock = ล็อค
commands-lock-worktree = ล็อก worktree
commands-message-optional = ข้อความ (ทางเลือก):
commands-checking-the-folder-and-its-git = กำลังตรวจสอบโฟลเดอร์และสถานะของ Git…
commands-review-worktree-removal = ตรวจสอบการลบ Worktree
commands-could-not-check-worktree = ไม่สามารถตรวจสอบ Worktree ได้

commands-this-worktree-is-locked-unlock-it =
    worktree นี้ถูกล็อก ปลดล็อกจากเมนู Worktrees ก่อนลบ

    { $path }

commands-worktree-is-locked = Worktree ถูกล็อก

commands-the-worktree-folder-is-missing-only =
    โฟลเดอร์ worktree หายไป จะลบเฉพาะการลงทะเบียนที่เก่าเท่านั้น

    { $path }

commands-the-git-link-is-missing-the =
    ขาดการเชื่อมโยง Git โฟลเดอร์และแฟ้มของมันจะถูกเก็บไว้

    { $path }

commands-unresolved-conflicts = { " " }· ความขัดแย้งที่ยังไม่ได้รับการแก้ไข

commands-staged-unstaged-untracked-deleting-these-changes =
    เตรียมแล้ว { $staged } · ยังไม่ได้เตรียม { $unstaged } · ไม่ได้ติดตาม { $untracked }{ $conflicts }

    การลบการเปลี่ยนแปลงเหล่านี้ต้องมีการยืนยัน Force Remove แยกต่างหาก

commands-no-staged-unstaged-or-untracked-changes = ไม่มีไฟล์ที่เตรียมแล้ว ไฟล์ที่ยังไม่ได้เตรียม หรือไฟล์ที่ยังไม่ได้ติดตาม การลบโฟลเดอร์และไฟล์ทั้งหมด รวมถึงไฟล์ที่ถูกละเว้น จะถูกดำเนินการ
commands-remove-registration = ลบ Registration
commands-remove-worktree = ลบ Worktree
commands-remove-worktree-2 = ลบ worktree?

commands-the-branch-will-be-kept =
    { $intro }

    สาขาจะถูกเก็บไว้

commands-also-delete-the-branch = ลบสาขา { $branch } ด้วย
commands-also-delete-from-the-remote = ลบ { $upstream } จากรีโมทด้วย
commands-save-or-discard-open-editor-changes = บันทึกหรือทิ้งการเปลี่ยนแปลงใน editor ที่เปิดอยู่ของ worktree ก่อนลบ

commands-local-branch-will-also-be-deleted =
    { "" }

    สาขาท้องถิ่น { $branch } จะถูกลบออกด้วย

commands-remote-branch-will-also-be-deleted = { " " }remote branch { $remote_branch } จะถูกลบไปด้วย

commands-this-worktree-has-local-changes-force =
    worktree นี้มีการเปลี่ยนแปลงในเครื่อง การลบแบบบังคับจะลบโฟลเดอร์และไฟล์ทั้งหมดอย่างถาวรที่:

    { $path }

    การเปลี่ยนแปลงที่เตรียมแล้ว การเปลี่ยนแปลงที่ยังไม่ได้เตรียม ไฟล์ที่ยังไม่ได้ติดตาม และไฟล์ที่ถูกละเว้นในโฟลเดอร์นี้จะสูญหาย คอมมิตหรือสำรองสิ่งที่คุณต้องการเก็บไว้ก่อนดำเนินการต่อ{ $branches }

commands-force-remove = บังคับให้ลบ
commands-force-remove-worktree = ลบ worktree แบบบังคับ?
commands-path = พาธ
commands-remote-url = ที่อยู่ URL ระยะไกล
commands-reading-revisions-and-working-tree = กำลังอ่านการปรับปรุงครั้งล่าสุดและต้นไม้ที่กำลังทำงาน…
commands-initialize-gitflow = เริ่มต้น Gitflow
commands-update-gitflow-config = อัปเดต Gitflow Config
commands-main-master = Main/Master
commands-develop = พัฒนา
commands-feature-prefix = คำนำหน้าฟีเจอร์
commands-release-prefix = คำนำหน้า Release
commands-hotfix-prefix = คำนำหน้า Hotfix
commands-version-tag-prefix = คำนำหน้า Version Tag
commands-changing-these-prefixes-will-cause-any = การเปลี่ยนตัวนำเหล่านี้จะทำให้ Branch ที่มีอยู่แล้วที่มีตัวนำที่แตกต่างกันจะถูกละเลยโดย Gitflow

commands-gitflow-name =
    { $kind ->
        [feature] ชื่อฟีเจอร์
        [release] เวอร์ชัน Release
       *[hotfix] เวอร์ชัน Hotfix
    }

commands-gitflow-start =
    { $kind ->
        [feature] เริ่มฟีเจอร์
        [release] เริ่ม Release
       *[hotfix] เริ่ม Hotfix
    }

commands-gitflow-finish-named =
    { $kind ->
        [feature] เสร็จสิ้นฟีเจอร์· { $name }
        [release] เสร็จสิ้น Release· { $name }
       *[hotfix] เสร็จสิ้น Hotfix· { $name }
    }

commands-delete-branch = ลบ branch
commands-tag-message = ข้อความ Tag
commands-tag-message-2 = ข้อความ tag
commands-review-finish = เสร็จสิ้นการรีวิว
commands-gitflow-finish-unavailable = Gitflow finish ไม่พร้อมใช้งาน
commands-review-gitflow-finish = เสร็จสิ้นการรีวิว Gitflow· { $name }

commands-source =
    แหล่งที่มา· { $branch }
    { $sha }

commands-previously-merged-into =
    { "" }

    ก่อนหน้านี้รวมเข้ากับ { $branch }

commands-merge-into =
    { "" }

    รวมเข้า { $branch }
    { $sha }

commands-gitflow-finish =
    { $kind ->
        [feature] เสร็จสิ้นฟีเจอร์
        [release] เสร็จสิ้น Release
       *[hotfix] เสร็จสิ้น Hotfix
    }

commands-reuse-tag-at =
    { "" }
    ใช้แท็ก { $tag } กับ { $existing } ใหม่

commands-create-annotated-tag-on-the-merge =
    { "" }
    สร้าง annotated tag { $tag } บนผลลัพธ์การรวม

commands-delete-the-source-branch-after-the =
    { "" }

    ลบสาขาต้นทางหลังจากรวมสำเร็จ

commands-keep-the-source-branch =
    { "" }

    เก็บ branch ต้นกำเนิดไว้

commands-optimize-local-git-data-rebuild-the = ปรับปรุงข้อมูล Git ในเครื่อง สร้างกราฟคอมมิตใหม่ หรือล้าง remote-tracking branches ที่เก่า
commands-run-garbage-collection = รัน garbage collection
commands-run-git-garbage-collection = รัน Git garbage collection?
commands-git-may-remove-unreachable-objects-according = Git อาจลบอ็อบเจกต์ที่เข้าไม่ถึงตามการตั้งค่าการหมดอายุของคุณ ชื่อสาขา แท็ก และรายการ stash ยังคงใช้งานได้
commands-run-maintenance = รัน maintenance
commands-write-commit-graph = เขียน commit graph
commands-fetch-and-prune-remotes = ดึงข้อมูลและตัด remote
commands-add-a-remote-before-fetching-history = เพิ่มรีโมทก่อนที่จะดึงประวัติการใช้งาน
commands-fetch-500-more-commits = ดึง commit เพิ่มอีก 500 รายการ
commands-fetch-all-history = ดึงประวัติทั้งหมด
commands-download-filtered-objects = ดาวน์โหลดวัตถุที่กรองไว้
commands-this-repository-already-has-complete-history = พื้นที่เก็บข้อมูลนี้มีประวัติการแก้ไขเต็มไปแล้ว
commands-choose-how-much-to-download-full = เลือกจำนวนที่จะดาวน์โหลด ประวัติทั้งหมดหรือ objects ที่กรองแล้วอาจมีขนาดใหญ่
commands-no-discarded-changes-to-recover = ไม่มีข้อผิดพลาดที่ถูกทิ้งไว้ให้กู้คืน
commands-backup = สำรองข้อมูล
commands-recover-discarded-changes = เรียกคืนการเปลี่ยนแปลงที่ถูกทิ้ง
commands-restores-the-files-and-staging-from = กู้คืนไฟล์และการเตรียมจากข้อมูลสำรองนี้ หากการเปลี่ยนแปลงปัจจุบันของคุณทับซ้อนกัน Git อาจปฏิเสธการกู้คืนหรือรายงานความขัดแย้ง
commands-restore = กู้คืน
commands-after = หลังจาก
commands-before = ก่อน
commands-compare = เปรียบเทียบ
commands-compare-two-versions-of-a-series = เปรียบเทียบสองเวอร์ชันของการคอมมิท เช่น ก่อนและหลังการปรับฐานใหม่
commands-no-commits-to-compare = ไม่มี commit ให้เปรียบเทียบ
commands-compare-commit-ranges-2 = เปรียบเทียบระยะเวลาการคอมมิท: { $before } → { $after }
commands-search-the-last-200-entries = ค้นหารายการ 200 รายการสุดท้าย
commands-pattern-for-example-psd-or-assets = รูปแบบ (เช่น *.psd หรือ assets/**)
commands-track = แทร็ก
commands-track-with-git-lfs = ติดตามด้วย Git LFS
commands-checking-the-local-cache = ตรวจสอบ local cache…
commands-git-lfs-cache = ข้อมูลสำรองของ Git LFS
commands-git-lfs-found-no-cached-objects = Git LFS ไม่พบ objects ที่แคชไว้ที่เข้าเกณฑ์สำหรับการล้างข้อมูล

commands-git-lfs-found-cached-totaling-older =
    { $path }

    { $count ->
       *[other] Git LFS พบอ็อบเจกต์ที่แคชไว้ { $count } รายการ รวมขนาด { $size }
    }
    การแก้ไขเวอร์ชันเก่าอาจต้องดาวน์โหลดไฟล์เหล่านี้อีกครั้ง

commands-has-no-git-lfs-batch-endpoint =
    { $estimate }

    { $remote } ไม่มีจุดจบของการทำงานลำดับขั้นตอนของ Git LFS เพื่อตรวจสอบการสำรองข้อมูลเหล่านี้ สามารถตรวจสอบแคชได้ที่นี่

commands-before-clearing-the-cache-git-lfs =
    { $estimate }

    ก่อนล้างแคช Git LFS ตรวจสอบว่าทุกตัวเลือกได้รับการสำรองไว้บน { $remote } หากการตรวจสอบล้มเหลว การล้างข้อมูลจะหยุดลง

commands-review-git-lfs-cache-cleanup-2 = ตรวจสอบการล้างแคช Git LFS
commands-verify-and-prune = ตรวจสอบและตัดออก
commands-more-actions = การกระทำเพิ่มเติม
commands-reset-to-this-commit = ตั้งค่าใหม่ { $branch } สำหรับคอมมิทนี้
commands-soft-keep-all-changes = ปรับแต่ง - เก็บการเปลี่ยนแปลงทั้งหมดไว้
commands-mixed-keep-working-copy-but-reset = ผสม - เก็บ working copy ไว้แต่รีเซ็ต index
commands-hard-discard-all-changes = ยาก - ทิ้งการเปลี่ยนแปลงทั้งหมด
commands-reset-to-this-commit-2 = ตั้งค่าค่า { $branch } ใหม่สำหรับคอมมิทนี้หรือไม่?
commands-hard-reset-throws-away-all-uncommitted = การรีเซ็ตแบบฮาร์ดจะละทิ้งการเปลี่ยนแปลงทั้งหมดที่ยังไม่ได้คอมมิต การเลิกทำจะย้ายสาขากลับไปยังตำแหน่งเดิมได้ แต่จะกู้คืนการเปลี่ยนแปลงที่ถูกละทิ้งไม่ได้
commands-reset-hard = รีเซ็ต Hard
commands-fast-forward-to = เร็วเข้า { $branch } ถึง { $to }
commands-merge-into-2 = รวม { $branch } เข้า { $into }
commands-rebase-onto = Rebase { $branch } บน { $onto }
commands-push-2 = พุช { $branch }
commands-move-to-without-a-merge-commit = ย้าย { $branch } ไปที่ { $to } โดยไม่มี merge commit
commands-merge-into-git-fast-forwards-when = รวม { $branch } เข้าไปใน { $into } Git ทำ fast-forward เมื่อเป็นไปได้
commands-replay-s-commits-on-top-of = เล่นคอมมิตของ { $branch } ทับบน { $onto }
commands-send-to-its-configured-push-destination = ส่ง { $branch } ไปยังปลายทาง push ที่ตั้งค่าไว้
commands-runs-in = { " " }ทำงานใน { $worktree }.
commands-checks-out-in-this-worktree = { " " }สลับไปที่ { $branch } ใน worktree นี้
commands-updates-the-current-worktree = { " " }อัปเดต worktree ปัจจุบัน
commands-one-of-the-selected-refs-is = หนึ่งในตัวอ้างอิงที่เลือกไว้ไม่สามารถใช้ได้อีกต่อไปแล้ว
commands-one-of-the-selected-branches-changed = สาขาที่เลือกมีการเปลี่ยนแปลง ตรวจสอบสาขาปัจจุบันแล้วลองอีกครั้ง
commands-check-out-or-first-to-merge = ตรวจสอบ { $target } หรือ { $source } ก่อนเพื่อรวมหรือ rebase
commands-start-a-pull-request-from-into = เริ่มคำขอรวมโค้ดจาก { $source } ไปยัง { $into }
commands-open-the-pull-request-form-with = เปิดฟอร์มการร้องขอ pull โดยเลือก branch เหล่านี้
commands-branch-actions-2 = การดำเนินการสาขา…
commands-checkout-2 = เช็กเอาต์ { $name }
commands-open-worktree-for = เปิด worktree สำหรับ { $name }
commands-squash-merge-into = ผสาน { $branch } เข้าใน { $into } แบบ squash
commands-interactive-rebase-onto = ปรับฐานใหม่แบบโต้ตอบจาก { $branch } เป็น { $onto }
commands-push-3 = พุช { $name }
commands-compare-with-upstream-2 = เปรียบเทียบกับต้นทาง · { $upstream }
commands-pull-fast-forward-only = พูล { $name } (fast-forward เท่านั้น)
commands-start-a-pull-request-from = เริ่มการร้องขอ pull จาก { $name }
commands-the-hosting-service = บริการโฮสติ้ง
commands-view-pull-request-on = แสดงคำขอดึงข้อมูล #{ $number } จาก { $host }
commands-copy-link-for-pull-request = คัดลอกลิงก์สำหรับคำขอดึงข้อมูล # { $number }
commands-explain-branch-changes-preview = อธิบายการเปลี่ยนแปลงของสาขาด้วย AI (ตัวอย่าง)
commands-set-upstream-now-deleted = ตั้งค่า Upstream (ตอนนี้ { $upstream }, ถูกลบ)
commands-set-upstream-now = ตั้งค่า Upstream (ตอนนี้ { $upstream })
commands-create-worktree-from = สร้าง worktree จาก { $name }
commands-rename-commit = เปลี่ยนชื่อคอมมิต
commands-create-tag-here = สร้างป้ายกำกับที่นี่
commands-remove-worktree-and-delete = ลบ worktree และลบ { $name }…
commands-delete = ลบ { $name }
commands-delete-2 = ลบ { $n }?
commands-delete-3 = ลบ
commands-the-branch-label-is-removed-you = ลบป้ายสาขา คุณสามารถยกเลิกได้ด้วย { app-undo }
commands-delete-and = ลบ { $branch } และ { $upstream }…
commands-delete-and-2 = ลบ { $branch } และ { $upstream }?
commands-the-local-branch-is-removed-undo = สาขาโลคอลจะถูกลบ ({ app-undo } จะกู้คืนให้) และ { $upstream } จะถูกลบจากเซิร์ฟเวอร์ระยะไกลสำหรับทุกคน
commands-delete-both = ลบทั้งสอง
commands-delete-from-the-remote = ลบ { $branch } จากรีโมท?
commands-this-removes-the-branch-on-the = นี่จะลบสาขาบนเซิร์ฟเวอร์ระยะไกลออกไปจากทุกคน
commands-hide-in-the-graph = ซ่อนในกราฟ
commands-show-in-the-graph = แสดงในกราฟ
commands-solo = โซโล
commands-stop-soloing-this-branch = หยุดการทำงานเดี่ยวของสาขานี้
commands-pin-to-left = ปักหมุดด้านซ้าย
commands-unpin-from-left = ยกเลิกปักหมุดจากด้านซ้าย
commands-stop-soloing-all-branches = หยุดการทำงานเดี่ยวของทุกสาขา
commands-copy-branch-name = คัดลอกชื่อสาขา
commands-copy-commit-sha = คัดลอก sha ของคอมมิต
commands-copy-link-to-branch = คัดลอกลิงก์ไปยังสาขา
commands-checkout-the-commit-at = สลับไปที่คอมมิตที่ { $name }
commands-stop-solo = หยุดโซโล่
commands-show-annotation = แสดงคำอธิบายประกอบ
commands-this-tag-has-no-annotation = ป้ายกำกับนี้ไม่มีคำอธิบาย
commands-push-to-remote = พุช { $name } ไปยัง remote
commands-delete-from-remote = ลบ { $name } จากที่อยู่ไกล
commands-delete-from = ลบ { $tag } จาก { $remote }?
commands-delete-remote-tag = ลบ Remote Tag
commands-this-deletes-the-tag-on-the = สิ่งนี้จะลบแท็กบนระยะไกลสำหรับทุกคน แท็กโลคอลของคุณจะยังคงอยู่
commands-delete-locally = ลบ { $name } ภายใน
commands-copy-tag-name = คัดลอกชื่อแท็ก
commands-copy-link-to-this-tag = คัดลอกลิงก์ไปยังป้ายกำกับนี้
commands-cherry-pick-commit = นำคอมมิตที่เลือกมาใช้
commands-revert-commit = ย้อนการเปลี่ยนแปลงของคอมมิต
commands-relative-to-parent = เทียบกับ parent { $number }: { $sha }{ $summary }
commands-relative-to-parent-2 = { $action } เกี่ยวข้องกับพ่อแม่ { $number }?
commands-cherry-pick-merge-against-parent = ใช้การเปลี่ยนแปลงของการรวมเทียบกับ parent { $number } ({ $parent })
commands-revert-merge-against-parent = ยกเลิกการเปลี่ยนแปลงของการรวมเทียบกับ parent { $number } ({ $parent })
commands-cherry-pick = Cherry Pick
commands-revert = กลับค่าเดิม
commands-bisect = บิเสกต์
commands-mark-this-commit-good = ทำเครื่องหมายคอมมิตนี้ว่าดี
commands-mark-this-commit-bad = ทำเครื่องหมายคอมมิตนี้ว่าไม่ดี
commands-skip-this-commit = ข้ามการคอมมิทนี้
commands-start-bisect-here-bad = เริ่มบิเสกต์ที่นี่ (ไม่ดี)
commands-known-good-commit-branch-or-tag = คอมมิต, สาขา, หรือแท็กที่ทราบว่าดี
commands-start-bisect = เริ่มบิเสกต์
commands-squash-commits = รวม { $count } คอมมิต
commands-cherry-pick-commits = เลือกคอมมิต { $count } รายการ
commands-checkout-branch = สลับไปที่สาขา
commands-checkout-this-commit-detached-head = สลับไปที่คอมมิตนี้ (detached HEAD)
commands-this-commit = คอมมิตนี้
commands-create-worktree-from-2 = สร้าง worktree จาก
commands-create-annotated-tag-here = สร้างป้ายกำกับคำอธิบายที่นี่
commands-copy-commit-message = คัดลอกข้อความคอมมิต
commands-copy-link-to-this-commit = คัดลอกลิงก์ไปยังคอมมิตนี้
commands-create-fixup-commit-for-this-commit = สร้างการคอมมิทแก้ไขสำหรับคอมมิตนี้
commands-commit-the-currently-staged-changes-as = คอมมิตการเปลี่ยนแปลงที่เตรียมไว้ในปัจจุบันเป็น fixup สำหรับ “{ $summary }”?
commands-create-fixup = สร้าง Fixup
commands-create-fixup-commit = สร้างคอมมิต fixup
commands-rebase-onto-this-commit = Rebase { $branch } บนคอมมิตนี้
commands-edit-commit-history = แก้ไขประวัติคอมมิต
commands-create-patch-from-commit = สร้างแพทช์จากคอมมิท
commands-share-a-private-patch = แชร์แพตช์ส่วนตัว
commands-push-and-start-a-pull-request = พุช { $branch } และเริ่มคำขอรวมโค้ด
commands-compare-commit-against-working-directory = เปรียบเทียบการคอมมิทกับไดเรกทอรีที่ทำงาน
commands-copy-branch-name-2 = คัดลอกชื่อสาขา: { $name }
commands-pin-to-left-2 = ปักหมุดด้านซ้าย: { $name }
commands-unpin-from-left-2 = ยกเลิกการติดตั้ง { $name } จากซ้าย
commands-solo-2 = โซโล: { $name }
commands-select-a-commit-on-the-checked = เลือกคอมมิตบนสาขาที่เปิดอยู่
commands-interactive-rebase-children-of = Interactive Rebase { $count } children ของ { $sha }
commands-interactive-rebase-from-here = ปรับฐานใหม่แบบอินเตอร์แอคทีฟ { $branch } จากที่นี่
commands-recompose-commits-with-ai = สร้างคอมมิต { $count } คอมมิตจากที่นี่ด้วย AI
commands-squash-into-the-commit-below = เพิ่มไปยังคอมมิทด้านล่างนี้
commands-drop-commit = ลบคอมมิต
commands-move-commit-up = ย้ายคอมมิตขึ้น
commands-move-commit-down = ย้ายการคอมมิทลง
commands-apply-stash = ใช้ Stash
commands-create-branch-from-stash-2 = สร้างสาขาจาก stash…
commands-edit-stash-message = แก้ไขข้อความ stash
commands-stash-message = ข้อความ stash
commands-delete-stash = ลบ Stash
commands-delete-this-stash = ลบ stash นี้?
commands-copy-stash-sha = คัดลอก stash sha
commands-apply-stashed-file = ใช้ไฟล์ที่ stash ไว้
commands-restore-file-from-this-commit = กู้คืนไฟล์จากคอมมิตนี้
commands-replace-in-the-working-folder-with = ต้องการแทนที่โฟลเดอร์ที่ทำงาน { $file } ด้วยโฟลเลอร์รุ่น { $sha } หรือไม่? การเปลี่ยนแปลงปัจจุบันจะถูกเก็บไว้เป็นแฟ้มสำรองข้อมูลที่คุณสามารถเรียกคืนได้จากหน้าต่างการกระทำ
commands-restore-this-file = กู้คืนไฟล์นี้?
commands-unstage = ยกเลิกการเตรียม
commands-stage = เตรียม
commands-stash-file = stash ไฟล์
commands-discard-changes = ทิ้งการเปลี่ยนแปลง
commands-discard-unstaged-changes-to-the-rename = ทิ้งการเปลี่ยนแปลงที่ยังไม่ได้เตรียมของ { $file } หรือไม่? การเปลี่ยนชื่อจะยังคงอยู่ในสถานะเตรียมไว้ คุณสามารถยกเลิกได้
commands-discard-all-changes-to-you-can = ทิ้งการเปลี่ยนแปลงทั้งหมดของ { $file } หรือไม่? คุณสามารถยกเลิกได้
commands-discard = ละทิ้งการเปลี่ยนแปลง
commands-discard-changes-2 = ทิ้งการเปลี่ยนแปลงหรือไม่?
commands-ignore-this-file = ไม่สนใจแฟ้มนี้
commands-ignore-all-files-in = ไม่สนใจแฟ้มทั้งหมดใน "{ $folder }"
commands-ignore-all-files-with-extension = ไม่สนใจแฟ้มที่มีส่วนขยาย { $extension } ทั้งหมด
commands-ignore = ละเลย
commands-ignore-and-stop-tracking = ไม่สนใจและหยุดติดตาม
commands-track-files-with-git-lfs = ติดตามแฟ้ม { $extension } ด้วย Git LFS
commands-create-patch-from-file-changes = สร้างแพทช์จากการเปลี่ยนแปลงของแฟ้ม
commands-delete-file = ลบไฟล์
commands-delete-file-2 = ลบไฟล์
commands-delete-this-file = ลบแฟ้มนี้หรือไม่?
commands-permanently-delete-from-the-working-directory = ต้องการลบ { $file } ออกจากไดเรกทอรีทำงานอย่างถาวรหรือไม่ เนื้อหาที่ยังไม่ได้เตรียมหรือยังไม่ได้ติดตามจะสูญหาย แต่การเปลี่ยนแปลงที่เตรียมไว้จะยังคงอยู่
commands-lock-file = ล็อคแฟ้ม
commands-unlock-file = เปิดล็อคแฟ้ม
commands-track-this-extension-and-require-a = ติดตามส่วนขยายนี้และขอให้ล็อค
commands-git-lfs = Git LFS
commands-open-in-external-diff-tool = เปิดในเครื่องมือแตกต่างภายนอก
commands-open-in-external-merge-tool = เปิดในเครื่องมือรวมเข้าด้วยกันภายนอก
commands-copy-file-path = คัดลอกพาธของแฟ้ม
commands-stage-files = เตรียมไฟล์ { $count } ไฟล์
commands-unstage-files = ยกเลิกการเตรียมไฟล์ { $count } ไฟล์
commands-stash-files = เก็บชั่วคราว { $count } ไฟล์
commands-discard-changes-to-files = ทิ้งการเปลี่ยนแปลงที่ทำกับแฟ้ม { $count }
commands-discard-all-changes-to-files = ทิ้งการเปลี่ยนแปลงทั้งหมดของ { $count } ไฟล์ หรือไม่? คุณสามารถยกเลิกได้
commands-delete-files = ลบแฟ้ม { $count } แฟ้ม
commands-delete-these-files = ลบแฟ้มเหล่านี้หรือไม่?
commands-permanently-delete-files = ลบแฟ้ม { $count } แฟ้มออกจากไดเรกทอรีทำงานถาวรหรือไม่?
commands-delete-files-2 = ลบแฟ้ม
commands-copy-file-paths = คัดลอกพาธของแฟ้ม
commands-copy-file-contents-to-clipboard = คัดลอกเนื้อหาของแฟ้มไปยังคลิปบอร์ด
commands-open-in = เปิดใน { $editor }
commands-open-file-in-default-program = เปิดแฟ้มในโปรแกรมปริยาย
commands-file-history-2 = ประวัติแฟ้ม
commands-containing-folder-history = แสดงประวัติของโฟลเดอร์
commands-repo-actions = การกระทำของแหล่งจัดเก็บ
commands-navigation = การนำทาง
commands-command-palette = ปรับแต่งจานสีคำสั่ง
commands-ui = UI
commands-fetch-all = ดึงข้อมูลทั้งหมด
commands-pull = พูล
commands-push = พุช
commands-create-branch = สร้างสาขา
commands-checkout = เช็กเอาต์
commands-switch-branch = สลับสาขา
commands-branch-actions = การดำเนินการสาขา
commands-merge-rebase-fast-forward-compare-branches = รวม rebase fast forward เปรียบเทียบสาขา ลากและวาง
commands-create-tag = สร้างป้ายกำกับ
commands-stash = เก็บชั่วคราว
commands-stash-and-keep-staged-changes = เก็บชั่วคราวโดยคงการเปลี่ยนแปลงที่เตรียมไว้
commands-stash-untracked-files-only = เก็บเฉพาะไฟล์ที่ไม่ได้ติดตามไว้ชั่วคราว
commands-pop-stash = Stash pop
commands-stage-all-changes = เตรียมทั้งหมด
commands-unstage-all-changes = ยกเลิกการเตรียมทั้งหมด
commands-discard-all-changes = ละทิ้งการเปลี่ยนแปลงทั้งหมด
commands-reset-hard-all = ตั้งค่าใหม่ทั้งหมด
commands-undo = เลิกทำ
commands-redo = ทำซ้ำ
commands-focus-commit-message = ข้อความการยืนยันการคอมมิท
commands-view-working-directory-changes-wip = แสดงการเปลี่ยนแปลงไดเรกทอรีทำงาน wip
commands-search-commits = ค้นหาคอมมิต
commands-review-commit-ai-context = ตรวจสอบบริบทคอมมิต AI
commands-file-history = ประวัติไฟล์
commands-history = ประวัติ
commands-blame = บลาเม
commands-open-repo-in-vs-code = เปิดแฟ้มเก็บข้อมูลใน VS Code
commands-command-line-console = คอนโซลบรรทัดคำสั่ง
commands-open-external-terminal = เปิดเทอร์มินัลภายนอก
commands-folder-explorer-finder = เครื่องมือค้นหาโฟลเดอร์
commands-open-in-file-manager = เปิดในตัวจัดการแฟ้ม
commands-open-in-external-diff-merge-tool = เปิดในเครื่องมือ Diff/Merge ภายนอก
commands-configure-gitflow = ปรับแต่ง Gitflow
commands-configure-lfs = ปรับแต่ง lfs
commands-initialize-lfs-on-this-repo = เริ่มการทำงาน LFS บนแหล่งจัดเก็บนี้
commands-prune-lfs-storage = ตัดเก็บ lfs storage
commands-review-git-lfs-cache-cleanup = ตรวจสอบการทำความสะอาด Git LFS Cache
commands-configure-commit-signing = กำหนดค่าการลงลายเซ็นคอมมิต
commands-gpg-ssh-accounts-identity = แสดงตัวตนบัญชีผู้ใช้ gpg ssh
commands-add-remote = เพิ่มคลังโค้ดระยะไกล
commands-set-upstream = ตั้งค่า Upstream
commands-add-a-new-worktree = เพิ่ม worktree ใหม่
commands-add-submodule = เพิ่มโมดูลย่อย
commands-compare-commit-ranges = เปรียบเทียบระยะเวลาการคอมมิท
commands-repository-maintenance = การบำรุงรักษา repository
commands-go-to-head = ไปยัง HEAD
commands-go-to-line = ไปยังบรรทัด
commands-next-change = เปลี่ยนแปลงถัดไป
commands-previous-change = เปลี่ยนแปลงก่อนหน้านี้
commands-fetch-more-repository-history = ดึงประวัติคลังโค้ดเพิ่มเติม
commands-recover-commits-from-reflog = กู้คืนคอมมิตจาก reflog
commands-clean-up-local-branches = จัดการสาขาในเครื่อง
commands-github-gitlab-bitbucket-azure-jira-trello = github gitlab bitbucket azure jira trello เชื่อมต่อ
commands-integrations = การผสานรวม
commands-sparse-checkout = Sparse Checkout
commands-new-tab = แท็บใหม่
commands-close-tab = ปิดแท็บ
commands-reopen-closed-tab = เปิดแท็บที่ปิดไว้ใหม่
commands-open-tabs-list = เปิดรายการแท็บ
commands-jump-to-the-next-open-tab = เลื่อนไปยังแท็บที่เปิดอยู่ถัดไป
commands-jump-to-the-previous-open-tab = ไปยังแท็บที่เปิดล่าสุด
commands-move-tab-left = ย้ายแท็บไปทางซ้าย
commands-reorder-rearrange = จัดเรียงใหม่
commands-move-tab-right = ย้ายแท็บไปทางขวา
commands-select-tab-1 = เลือกแท็บ 1
commands-select-tab-2 = เลือกแท็บ 2
commands-select-tab-3 = เลือกแท็บ 3
commands-select-tab-4 = เลือกแท็บ 4
commands-select-tab-5 = เลือกแท็บ 5
commands-select-tab-6 = เลือกแท็บ 6
commands-select-tab-7 = เลือกแท็บ 7
commands-select-tab-8 = เลือกแท็บ 8
commands-select-tab-9 = เลือกแท็บ 9
commands-open-repo = เปิดคลังโค้ด
commands-search-for-a-repository-to-open = ค้นหาแหล่งจัดเก็บที่จะเปิด
commands-clone-repo = โคลนคลังโค้ด
commands-init-repo = สร้างคลังโค้ด
commands-initialize-create = เริ่มต้นสร้าง
commands-open-workspaces = เปิด Workspaces
commands-manage-workspaces = จัดการ Workspaces
commands-workspace-group-repositories-create-delete-expor = กลุ่ม workspace repositories สร้าง ลบ ส่งออก
commands-open-repo-management = เปิดการจัดการคลังโค้ด
commands-repositories-favorites-recent-fetch-all-pull = คลังโค้ด ที่ชอบ ล่าสุด ดึงข้อมูล ทั้งหมด พูล ทั้งหมด
commands-open-favorite-repo-1 = เปิดคลังโค้ดโปรด 1
commands-open-favorite-repo-2 = เปิดแหล่งจัดเก็บโปรด 2
commands-open-favorite-repo-3 = เปิดแหล่งจัดเก็บโปรด 3
commands-open-favorite-repo-4 = เปิดแหล่งจัดเก็บโปรด 4
commands-open-favorite-repo-5 = เปิดแหล่งจัดเก็บโปรด 5
commands-open-favorite-repo-6 = เปิดแหล่งจัดเก็บโปรด 6
commands-open-favorite-repo-7 = เปิดแหล่งจัดเก็บโปรด 7
commands-open-favorite-repo-8 = เปิดแหล่งจัดเก็บโปรด 8
commands-open-favorite-repo-9 = เปิดแหล่งจัดเก็บโปรด 9
commands-toggle-command-palette = เปลี่ยนจานสีคำสั่ง
commands-toggle-left-panel = สลับไปยังแถบด้านซ้าย
commands-toggle-commit-details-panel = เปิด/ปิดแผงรายละเอียดคอมมิต
commands-in-app-terminal-command-line-console = คอนโซลบรรทัดคำสั่งเทอร์มินัลในแอพพลิเคชัน
commands-toggle-terminal-panel = สลับการแสดงผลแถบเทอร์มินัล
commands-new-terminal-tab = แท็บเทอร์มินัลใหม่
commands-close-terminal-tab = ปิดแท็บเทอร์มินัล
commands-next-terminal-tab = แท็บเทอร์มินัลถัดไป
commands-previous-terminal-tab = แท็บเทอร์มินัลก่อนหน้านี้
commands-select-terminal-tab-1 = เลือกแท็บเทอร์มินัล 1
commands-select-terminal-tab-2 = เลือกแท็บเทอร์มินัล 2
commands-select-terminal-tab-3 = เลือกแท็บเทอร์มินัล 3
commands-select-terminal-tab-4 = เลือกแท็บเทอร์มินัล 4
commands-select-terminal-tab-5 = เลือกแท็บเทอร์มินัล 5
commands-select-terminal-tab-6 = เลือกแท็บเทอร์มินัล 6
commands-select-terminal-tab-7 = เลือกแท็บเทอร์มินัล 7
commands-select-terminal-tab-8 = เลือกแท็บเทอร์มินัล 8
commands-select-terminal-tab-9 = เลือกแท็บเทอร์มินัล 9
commands-increase-zoom = เพิ่มระดับซูม
commands-decrease-zoom = ลดระดับซูม
commands-reset-zoom = รีเซ็ตการซูม
commands-toggle-toolbar-labels = สลับการแสดงป้ายกำกับแถบเครื่องมือ
commands-toggle-menus-in-title-bar = สลับเมนูในแถบหัวเรื่อง
commands-switch-theme = สลับธีม
commands-switch-to-profile = สลับโปรไฟล์
commands-keyboard-shortcuts = แป้นพิมพ์ลัด
commands-preferences-options = ตัวเลือกการตั้งค่า
commands-settings = การตั้งค่า
commands-activity-log = ปูมบันทึกกิจกรรม
commands-logs = บันทึก
commands-filter-the-left-panel = ตัวกรองสำหรับแถบด้านซ้าย
commands-toggle-full-screen = สลับเต็มหน้าจอ
commands-global = ทั่วโลก
commands-repository = คลังโค้ด
commands-terminal = เทอร์มินัล
commands-open-a-repository-first = เปิดแหล่งจัดเก็บก่อน
commands-open-a-files-changes-first = เปิดการเปลี่ยนแปลงของแฟ้มก่อน
commands-external-comparison-of-saved-commits-ranges = ไม่สามารถเปรียบเทียบ commit ที่บันทึกไว้ ช่วง และ stash ภายนอกได้ ใช้ diff ในแอปเพื่อการเลือกนี้
commands-there-is-no-favorite-repository = ไม่มีคลังโค้ดที่ชอบ { $number }
commands-editor-ide = โปรแกรมแก้ไข { $group } ide
commands-open-repo-in = เปิดคลังโค้ดใน { $name }
commands-local-branch = สาขาโลคอล
commands-remote-branch = สาขารีโมท
commands-tag = แท็ก
commands-current-choice = ปัจจุบัน
commands-workspace = พื้นที่ทำงาน
commands-workspace-repositories = { $count } สถานที่เก็บข้อมูล
commands-local = ในเครื่อง
commands-remote = ระยะไกล
commands-branches = สาขา
commands-tags = แท็ก
commands-files = แฟ้ม
commands-search-for-commands-and-actions-e = ค้นหาคำสั่งและการดำเนินการ (เช่น เปิดคลังโค้ด)
commands-search-for-a-branch-to-checkout = ค้นหาสาขาเพื่อเช็คเอาท์
commands-choose-the-source-branch = เลือกสาขาต้นทาง
commands-choose-the-target-branch-or-tag = เลือกสาขาเป้าหมายหรือแท็ก
commands-search-for-a-file-to-view = ค้นหาไฟล์เพื่อดูประวัติ / blame ของไฟล์นั้น
commands-search-for-a-file-to-view-2 = ค้นหาไฟล์เพื่อดูว่าใครทำอะไร (เช่น blame ของไฟล์นั้น)
commands-search-for-a-theme-to-switch = ค้นหาชุดตกแต่งที่จะเปลี่ยนไปใช้
commands-search-for-a-profile-to-switch = ค้นหาโพรไฟล์ที่จะเปลี่ยนไปใช้
commands-search-for-a-workspace-to-open = ค้นหาพื้นที่ทำงานที่จะเปิด
commands-loading-files = กำลังโหลดแฟ้ม…
commands-no-matches = ไม่พบการจับคู่
commands-filter-shortcuts-f = ตัวกรองปุ่มพิมพ์ลัด ({ $menu } + F)
commands-preview-default-for = ตัวอย่างปริยายสำหรับ { $command }
commands-reset = ตั้งค่าใหม่
commands-press-keys = กดคีย์…
commands-click-then-press-the-new-keys = คลิก แล้วกดปุ่มใหม่ (Esc ยกเลิก, Backspace ลบ)
commands-same-scope-conflict = ข้อขัดแย้งในขอบเขตเดียวกัน
commands-context-overlap = การทับซ้อนของบริบท
commands-available-throughout-gitcraft-including-its-text = พร้อมใช้งานตลอด GitCraft รวมถึงช่องข้อความ
commands-available-throughout-gitcraft-when-a-text = พร้อมใช้งานตลอด GitCraft เมื่อช่องข้อความไม่ได้ถูกโฟกัส
commands-requires-an-open-repository-editor-shortcuts = ต้องการให้เปิดแหล่งเก็บข้อมูล ทางลัดของเครื่องมือแก้ไขจะได้รับความสำคัญเมื่อพาเนลของมันจัดการปุ่มนี้
commands-controls-the-built-in-terminal-for = ควบคุมเทอร์มินัลที่ติดตั้งไว้สำหรับแหล่งจัดเก็บที่ใช้งานอยู่

commands-also-assigned-to =
    { $scope }
    { $hint }

    กำหนดให้ด้วย
    { $others }

commands-no-shortcut = ไม่มีทางลัด
commands-default = ค่าปริยาย · { $shortcut }
commands-restore-default = เรียกค่าปริยายคืนมา
commands-cancel = ยกเลิก
commands-default-also-assigned-to = ค่าเริ่มต้นถูกกำหนดให้กับ { $overlaps } ด้วย
commands-built-in = มีมาให้
commands-select-a-graph-row = เลือกแถวของกราฟ
commands-stage-or-unstage-the-file-in = เตรียมหรือยกเลิกการเตรียมไฟล์ใน diff
commands-save-file-edits = บันทึกการแก้ไขแฟ้ม
commands-custom-shortcuts-need-ctrl-alt-or = ทางลัดที่กำหนดเองต้องใช้คีย์ Ctrl, Alt หรือตัวแก้ไขระบบ (หรือปุ่ม F)
commands-arrow-keys-or-j-k = ↑ / ↓ หรือ J / K
commands-home-end-keys = Home / End
commands-select-the-first-or-last-graph-row = เลือกแถวแรกหรือสุดท้ายที่ถูกโหลดไว้ในกราฟ
commands-clear-the-graph-selection-or-close = ลบการเลือกกราฟหรือปิดมุมมองที่ทำงานอยู่
commands-commit-from-the-summary-or-description = ทำการคอมมิทจากรายละเอียดหรือคำอธิบาย

commands-discard-review-details =
    { $prompt }

    { $items }

commands-discard-inverse-preview =
    การเปลี่ยนแปลงที่จะนำไปใช้กับ { $file } (+ กู้คืนบรรทัด, - ลบบรรทัด)

    { $changes }

commands-discard-preview-limited = แสดงตัวอย่างแบบย่อ การดำเนินการนี้รวมการเลือกทั้งหมด
commands-select-the-line-in-the-file-editor = เลือกบรรทัดในเครื่องมือแก้ไขแฟ้ม แล้วเลือกบรรตัดถัดไป
commands-insert-a-line-below-or-above-in-the = แทรกบรรทัดด้านล่างหรือด้านบนในโปรแกรมแก้ไขไฟล์
commands-indent-or-outdent-lines-in-the-file = ปรับขนาดการนับบรรทัดในตัวแก้ไขแฟ้ม
commands-expand-or-shrink-the-selection-in-the = ขยายหรือลดขนาดส่วนที่เลือกไว้ในตัวแก้ไขแฟ้ม

commands-discard-inverse-with-mode =
    การลบบรรทัดเหล่านี้ใน { $file } จะทำให้การเปลี่ยนโหมดแฟ้มตามมาไม่เป็นผลอีกด้วย
    { $mode }

    บรรทัดที่จะปรับปรุง (+) หรือลบ (-)
    { $changes }
