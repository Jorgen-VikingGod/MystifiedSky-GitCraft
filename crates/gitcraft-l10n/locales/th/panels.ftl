panels-ai-notes = บันทึก AI ({ $count })
panels-local-branches = สาขาในเครื่อง
panels-remotes = คลังโค้ดระยะไกล
panels-worktrees = ต้นไม้การทำงาน
panels-stashes = การเปลี่ยนแปลงที่เก็บไว้
panels-patches = แพตช์
panels-pull-requests = คำขอรวมโค้ด
panels-issues = ปัญหา
panels-teams-and-conflict-prevention = ทีมและป้องกันความขัดแย้ง
panels-tags = แท็ก
panels-submodules = มอดูลย่อย
panels-sidebar-sections = ส่วนของแถบด้านข้าง
panels-choose-which-sections-appear-and-set = เลือกส่วนที่จะแสดงและกำหนดลำดับ

panels-move-section =
    { $direction ->
        [up] ย้าย { $section } ขึ้น
       *[down] เลื่อน { $section } ลง
    }

panels-reset-to-default = ตั้งค่าใหม่เป็นค่าปริยาย
panels-done = เสร็จแล้ว
panels-collapse-panel-ctrl-j = ย่อแผง (Ctrl+J)
panels-agents = ตัวแทน
panels-list = รายการ
panels-loading = กำลังโหลด…
panels-viewing = การดู
panels-customize-sidebar-sections = ปรับแต่งส่วนของแถบด้านข้าง
panels-filter-ctrl-alt-f = ตัวกรอง (Ctrl + Alt + f)
panels-clean-up-local-branches = จัดการสาขาในเครื่อง
panels-local-heading = ในเครื่อง
panels-add-a-remote = เพิ่มรีโมท
panels-remote-heading = ระยะไกล
panels-fetch = ดึงข้อมูล { $remote }
panels-remote-details-for = รายละเอียดจากระยะไกลของ { $remote }
panels-open-remote = เปิดทางไกล: { $remote }
panels-hide-all-remote-branches = ซ่อนสาขา { $remote } ทั้งหมด
panels-show-all-remote-branches = แสดงสาขา { $remote } ทั้งหมด
panels-remove = ลบ { $remote }
panels-add-a-new-worktree = เพิ่ม worktree ใหม่
panels-worktrees-heading = ต้นไม้การทำงาน
panels-main-worktree = ต้นไม้การทำงาน main
panels-open-worktree = เปิด worktree
panels-lock-worktree = ล็อก worktree
panels-unlock-worktree = ปลดล็อก worktree
panels-remove-worktree = ลบ worktree
panels-remove-worktree-and-delete-branch = ลบ worktree และลบสาขา…
panels-gitflow-settings = ตั้งค่า Gitflow
panels-start-feature = เริ่มฟีเจอร์
panels-start-hotfix = เริ่ม Hotfix
panels-start-release = เริ่ม Release

panels-right-click-to-finish-gitflow =
    { $kind ->
        [feature] คลิกขวาเพื่อเสร็จสิ้นฟีเจอร์นี้
        [release] คลิกขวาเพื่อเสร็จสิ้นการเผยแพร่ (release) นี้
       *[hotfix] คลิกขวาเพื่อเสร็จสิ้นการแก้ไขด่วน (hotfix) นี้
    }

panels-finish = เสร็จสิ้น { $branch }
panels-stop-tracking = หยุดติดตาม { $pattern }
panels-another-user = ผู้ใช้รายอื่น
panels-you = นาย
panels-locked-by = ล็อคโดย { $owner }
panels-unlock = ปลดล็อก { $file }
panels-force-unlock = บังคับปลดล็อค
panels-force-unlock-2 = บังคับปลดล็อค
panels-force-unlock-this-file = บังคับให้เปิดแฟ้มนี้หรือไม่?
panels-remove-the-git-lfs-lock-on = ลบ Git LFS lock บน { $file }?
panels-could-not-verify-git-lfs-locks = ไม่สามารถตรวจสอบ Git LFS locks ได้
panels-no-patterns-tracked-yet-right-click = ยังไม่มีการติดตามรูปแบบ คลิกขวาบนแฟ้มเพื่อติดตามประเภทของมันด้วย LFS
panels-stashes-heading = การเปลี่ยนแปลงที่เก็บไว้
panels-patches-heading = แพตช์
panels-save-uncommitted-changes-as-a-patch = บันทึกการเปลี่ยนแปลงที่ยังไม่ได้ทำเป็นแพทช์…
panels-apply-a-patch-file = ปรับใช้แฟ้มปรับปรุง…
panels-share-a-private-patch = แชร์แพตช์ส่วนตัว…
panels-teams-heading = ทีม
panels-checking-for-conflicts = กำลังตรวจสอบความขัดแย้ง…
panels-conflict-prevention-is-off-for-this = การป้องกันความขัดแย้งถูกปิดสำหรับแหล่งเก็บข้อมูลนี้
panels-merge-target = ผสานเป้าหมาย { $target }
panels-last-checked = ตรวจสอบครั้งสุดท้าย { $time }
panels-no-conflicts-in-the-committed-changes = ไม่มีข้อขัดแย้งในการเปลี่ยนแปลงที่คอมมิต
panels-potential-conflicts-in-committed-changes-pick = มีข้อขัดแย้งที่อาจเกิดขึ้นในการเปลี่ยนแปลงที่คอมมิต เลือกไฟล์เพื่อเปรียบเทียบทั้งสองเวอร์ชัน
panels-compare = เปรียบเทียบ
panels-compare-with = เปรียบเทียบ { $file } กับ { $target }
panels-compare-2 = เปรียบเทียบ { $file }
panels-tags-heading = แท็ก
panels-add-submodule = เพิ่มโมดูลย่อย
panels-submodules-heading = มอดูลย่อย
panels-this-submodule-is-in-sync-with = โมดูลย่อยนี้ถูกปรับให้เข้าสอดคล้องกับแหล่งจัดเก็บของคุณแล้ว
panels-this-submodule-is-out-of-sync = submodule นี้ไม่ตรงกับ repository ของคุณ
panels-your-submodule-directory-has-not-been = ไดเรกทอรีโมดูลย่อยของคุณยังไม่ได้เริ่มต้น
panels-this-submodule-has-a-conflict = submodule นี้มีข้อขัดแย้ง
panels-inspect-submodule = ตรวจสอบ submodule
panels-open-submodule = เปิดมอดูลย่อย: { $path }
panels-initialize = เริ่มต้น { $path }
panels-update = ปรับปรุง { $path }
panels-delete-this-submodule = ลบมอดูลย่อยนี้
panels-remove-2 = นำออก
panels-remove-local-changes-must-be-committed = ลบ { $path }? การเปลี่ยนแปลงในเครื่องต้องถูกคอมมิต เก็บชั่วคราว หรือสำรองข้อมูลก่อน
panels-remove-this-submodule = ลบมอดูลย่อยนี้หรือไม่?
panels-upstream-gone = upstream หายไป
panels-hide-in-the-graph = ซ่อนในกราฟ
panels-show-in-the-graph = แสดงในกราฟ
panels-the-upstream-branch-no-longer-exists = สาขา upstream { $upstream } ไม่มีอยู่บนเครื่องแล้ว ดึงข้อมูลด้วยการตัดออก (pruning) หรือตั้งค่า upstream ใหม่
panels-checked-out = เช็คเอาท์แล้ว
panels-double-click-to-open-its-worktree = ดับเบิลคลิกเพื่อเปิด worktree
panels-double-click-to-check-out-and = ดับเบิลคลิกเพื่อเช็คเอาต์และ fast-forward สาขาในเครื่องหากตามหลังอยู่
panels-double-click-to-checkout = ดับเบิลคลิกเพื่อเช็คเอาท์

panels-hide-all =
    { $what ->
        [local] ซ่อนสาขาในเครื่องทั้งหมด
        [remote] ซ่อน remote ทั้งหมด
       *[tag] ซ่อนแท็กทั้งหมด
    }

panels-show-all =
    { $what ->
        [local] แสดงสาขาในเครื่องทั้งหมด
        [remote] แสดง remote ทั้งหมด
       *[tag] แสดงแท็กทั้งหมด
    }

panels-local = ในเครื่อง
panels-remote = ระยะไกล
panels-pull-requests-2 = คำขอรวมโค้ด
panels-teams = ทีม
panels-expand-panel-ctrl-j = ขยายพาเนล (Ctrl+J)
panels-focus-section = จุดโฟกัส { $section } ส่วน
panels-restore-sidebar-sections = กู้คืนส่วนของแถบด้านข้าง
panels-no-matching-files = ไม่มีแฟ้มที่ตรงกับคำค้นหา
panels-this-folder-is-empty = โฟลเดอร์นี้ว่างอยู่
panels-loading-files = กำลังโหลดแฟ้ม…
panels-all-changes = เปลี่ยนแปลงทั้งหมด
panels-tracked-changes-only = มีการเปลี่ยนแปลงที่ติดตามเท่านั้น
panels-keep-staged-changes = เก็บการเปลี่ยนแปลงที่เตรียมไว้
panels-untracked-files-only = เฉพาะไฟล์ที่ไม่ได้ติดตาม
panels-include-staged-unstaged-and-untracked-files = รวมไฟล์ที่เตรียมแล้ว ไฟล์ที่ยังไม่ได้เตรียม และไฟล์ที่ยังไม่ได้ติดตาม
panels-new-untracked-files-stay-in-the = แฟ้มใหม่ที่ยังไม่ได้ติดตาม จะยังคงอยู่ในโฟลเดอร์ที่ใช้ทำงานอยู่
panels-stash-changes-and-new-files-while = เก็บการเปลี่ยนแปลงและไฟล์ใหม่ไว้ในขณะที่คงการเปลี่ยนแปลงที่เตรียมไว้
panels-leave-tracked-edits-and-the-index = ทิ้งการแก้ไขที่ติดตามไว้และดัชนีไว้ที่เดิม

panels-a-file-with-staged-and-unstaged =
    { "" }
    ไฟล์ที่มีการเปลี่ยนแปลงที่เตรียมไว้และที่ยังไม่ได้เตรียมจะปรากฏในทั้งสองจำนวน

panels-discard-summary =
    { $count ->
       *[other] { $count } ไฟล์ได้รับผลกระทบ
    }

    เตรียมแล้ว  { $staged }
    ยังไม่ได้เตรียม  { $unstaged }
    ไม่ได้ติดตาม  { $untracked }{ $overlap }

    ใช้คำสั่ง «{ app-undo }» หรือสำเนาสำรองของการเปลี่ยนแปลงที่ทิ้งใน «{ app-actions }» เพื่อกู้คืนไฟล์

panels-resolve-the-files-to-keep-the = แก้ไขแฟ้มเพื่อเก็บการเปลี่ยนแปลงที่ใช้แล้ว
panels-stash-pop-stopped-on-conflicts = stash pop หยุดที่ conflict
panels-stash-apply-stopped-on-conflicts = stash apply หยุดที่ conflict
panels-resolve-the-files-on-the-new = แก้ไขแฟ้มบนสาขาใหม่
panels-stash-branch-stopped-on-conflicts = stash branch หยุดที่ conflict
panels-pull-completed-with-autostash-conflicts = พูลเสร็จสมบูรณ์พร้อมกับ autostash conflicts
panels-the-upstream-changes-are-on-the = การเปลี่ยนแปลงจาก upstream อยู่บนสาขา แก้ไขการเปลี่ยนแปลงในเครื่องที่ Git นำมาใช้ใหม่
panels-other-conflicts-remain = ความขัดแย้งอื่นๆยังคงมีอยู่
panels-stash-conflicts-resolved = stash แก้ไข conflict แล้ว

panels-recovery-summary =
    { $scope ->
        [stash] เส้นทางที่เก็บชั่วคราว · { $unresolved } ไม่ได้รับการแก้ไข · { $staged } เตรียมแล้ว · { $unstaged } ยังไม่ได้เตรียม
       *[conflict] เส้นทางที่ขัดแย้ง · { $unresolved } ไม่ได้รับการแก้ไข · { $staged } เตรียมแล้ว · { $unstaged } ยังไม่ได้เตรียม
    }

panels-retained-stash = stash ที่เก็บไว้ · { $sha }· { $message }
panels-check-stashes-for-the-copy-git = ตรวจสอบ Stashes สำหรับสำเนา Git ที่บันทึกไว้หลังจากเกิดความขัดแย้ง
panels-the-original-stash-is-absent-from = stash เดิมไม่มีอยู่ในรายการ stash ปัจจุบัน
panels-review-resolved-stash-paths = ตรวจสอบ { $count } เส้นทางที่แก้ไขแล้วและการเปลี่ยนแปลงอื่น ๆ ที่นำมาใช้ใหม่ก่อนคอมมิตหรือลบ stash
panels-review-stash = ตรวจสอบ stash
panels-dismiss = ปิด
panels-partially-staged = เตรียมบางส่วนแล้ว
panels-partially-staged-2 = { $path } (เตรียมบางส่วนแล้ว)

panels-partially-staged-this-file-has-staged =
    { "" }
    เตรียมบางส่วน · ไฟล์นี้มีการเปลี่ยนแปลงที่เตรียมแล้วและที่ยังไม่ได้เตรียม

panels-collapse-all = ย่อทั้งหมด
panels-expand-all = ขยายทั้งหมด
panels-file-changes-in-working-directory = มีการเปลี่ยนแปลงแฟ้ม { $count } ครั้งในไดเรกทอรีทำงาน
panels-view-changes = แสดงการเปลี่ยนแปลง
panels-back-to-history = กลับไปที่ประวัติ
panels-move-to-bottom = ย้ายไปยังส่วนล่างสุด
panels-move-to-right = ย้ายไปทางขวา
panels-recompose-with-ai = สร้างใหม่ด้วย AI
panels-sorted-by-path-click-to-sort = เรียงลำดับตามพาธ (คลิกเพื่อเรียงลําดับตามสถานะ)
panels-sorted-by-status-click-to-sort = เรียงลำดับตามสถานะ (คลิกเพื่อเรียงลําดับตามพาธ)
panels-path = พาธ
panels-tree = ต้นไม้
panels-resolve-the-conflicts-or-abort-the = แก้ไขปัญหาความขัดแย้งหรือยกเลิกปฏิบัติการก่อนที่จะทำการลบการเปลี่ยนแปลง
panels-checking-discard = กำลังตรวจสอบการเปลี่ยนแปลงที่จะทิ้ง…
panels-review-discard = ตรวจสอบทิ้ง
panels-discard-all = ทิ้งทั้งหมด
panels-discard-all-changes = ทิ้งการเปลี่ยนแปลงทั้งหมดหรือไม่?
panels-cannot-preview-discard = ไม่สามารถดูตัวอย่างทิ้งได้
panels-check-again = ตรวจสอบอีกครั้ง
panels-close = ปิด
panels-pulled-branch = สาขาที่ดึงมา
panels-stashed-local-changes = เก็บการเปลี่ยนแปลงในเครื่อง
panels-current-changes = การเปลี่ยนแปลงปัจจุบัน
panels-stashed-changes = การเปลี่ยนแปลงที่เก็บไว้ชั่วคราว
panels-discard-all-changes-2 = ละทิ้งการเปลี่ยนแปลงทั้งหมด
panels-file-changes-on-branch = การเปลี่ยนแปลงไฟล์ { $count } รายการในสาขา
panels-compose-commits-with-ai = เขียนคอมมิทด้วย AI
panels-conflicts-in-progress = มี conflict กำลังดำเนินการ
panels-file-conflicts-were-found = พบข้อขัดแย้งของแฟ้ม { $count } รายการ
panels-conflicted-files = แฟ้มที่ขัดแย้งกัน ({ $count })
panels-mark-all-resolved = ทำเครื่องหมายว่าแก้ไขแล้วทั้งหมด
panels-current = ปัจจุบัน
panels-incoming = กำลังเข้ามา
panels-take-current = ใช้เวอร์ชันปัจจุบัน ({ $branch })
panels-take-incoming = ใช้เวอร์ชันขาเข้า ({ $branch })
panels-open-in-the-merge-tool = เปิดในเครื่องมือ merge
panels-mark-resolved = ทำเครื่องหมายว่าแก้ไขแล้ว
panels-filter-changed-files = ตัวกรองแฟ้มที่ถูกเปลี่ยนแปลง
panels-clear = ล้าง
panels-files-shown-of-total = { $label } ({ $shown } ของ { $total })
panels-unstaged-files = ไฟล์ที่ยังไม่ได้เตรียม
panels-stage-all-including-hidden = เตรียมการเปลี่ยนแปลงทั้งหมด รวมถึงไฟล์ที่ถูกซ่อนโดยตัวกรอง
panels-stage-all = เตรียมทั้งหมด
panels-stage-all-changes = เตรียมทั้งหมด
panels-no-unstaged-changes = ไม่มีไฟล์ที่ยังไม่ได้เตรียม
panels-no-unstaged-files-match-the-filter = ไม่มีไฟล์ที่ยังไม่ได้เตรียมที่ตรงกับตัวกรอง
panels-working-directory-clean = ไดเรกทอรีทำงานสะอาด
panels-stage-file = เตรียมไฟล์
panels-staged-files = ไฟล์ที่เตรียมแล้ว
panels-unstage-all-including-hidden = ยกเลิกการเตรียมการเปลี่ยนแปลงทั้งหมด รวมถึงไฟล์ที่ถูกซ่อนโดยตัวกรอง
panels-unstage-all = ยกเลิกการเตรียมทั้งหมด
panels-unstage-all-changes = ยกเลิกการเตรียมทั้งหมด
panels-unstage-file = ยกเลิกการเตรียมไฟล์
panels-no-staged-files-match-the-filter = ไม่มีไฟล์ที่เตรียมไว้ที่ตรงกับตัวกรอง
panels-commit = คอมมิต
panels-patch = patch
panels-stash = เก็บชั่วคราว
panels-amend-previous-commit-option = แก้ไขการคอมมิทก่อนหน้านี้
panels-generate-a-commit-message-with-ai = สร้างข้อความคอมมิทด้วย AI
panels-review-ai-context = ตรวจสอบบริบทของ AI…
panels-could-not-generate-a-commit-message = ไม่สามารถสร้างข้อความคอมมิตได้ { $error }
panels-copy-error = ข้อผิดพลาดในการคัดลอก
panels-ai-settings = ตั้งค่า AI
panels-share-your-uncommitted-changes-as-a = แชร์การเปลี่ยนแปลงที่ยังไม่ได้คอมมิตเป็นไฟล์ .patch โดยไม่ต้องพุชสาขา ไฟล์ที่ยังไม่ได้ติดตามต้องถูกเตรียมก่อน ใครๆ ก็สามารถนำไปใช้ได้ด้วย GitCraft หรือ git apply
panels-stash-title = ชื่อ stash
panels-name-the-stash-with-ai = ตั้งชื่อ stash ด้วย AI
panels-commit-options = ตัวเลือกการคอมมิท
panels-compose-with-ai = สร้างใหม่ด้วย AI
panels-split-your-changes-into-focused-commits = แบ่งการเปลี่ยนแปลงของคุณเป็นคอมมิตที่เน้นเฉพาะด้วย AI
panels-explain-the-working-changes-with-ai = อธิบายการเปลี่ยนแปลงการทำงานด้วย AI
panels-unavailable = ไม่พร้อมใช้งาน
panels-git-default-key = กุญแจปริยายของ Git
panels-off = ปิด
panels-author = ผู้เขียน · { $author }
panels-this-amend-keeps-as-the-author = ข้อแก้ไขนี้จะเก็บ { $author } ไว้เป็นผู้เขียน
panels-signing = กำลังเซ็น · { $signing }

panels-effective-git-signing-configuration-for-this =
    การตั้งค่า Git signing ที่มีผลสำหรับ worktree นี้
    { $signing }

panels-reading-git-identity = กำลังอ่านตัวตนของ Git…
panels-push-after-committing = พุชหลังคอมมิต
panels-co-authors = ผู้ร่วมเขียน:
panels-adds-a-co-authored-by-line = เพิ่มบรรทัด Co-authored-by สำหรับแต่ละคน (คั่นหลายชื่อด้วยจุลภาค)
panels-name-email = ชื่อ <อีเมล์>, …
panels-skip-git-hooks = ข้ามฮุกของ Git
panels-add-a-signed-off-by-trailer = เพิ่มบรรทัด Signed-off-by โดยใช้ข้อมูลประจำตัว Git ของคุณ
panels-sign-off-dco = เพิ่มคำรับรองแหล่งที่มา (DCO, Signed-off-by)
panels-amend-message-only = แก้ไขจดหมายเท่านั้น
panels-staged-unstaged-stay = { $staged } เตรียมแล้ว · { $unstaged } ยังไม่ได้เตรียมอยู่
panels-commit-includes-the-staged-changes-unstaged = คอมมิตรวมการเปลี่ยนแปลงที่เตรียมไว้ การแก้ไขที่ยังไม่ได้เตรียมและไฟล์ที่ยังไม่ได้ติดตามจะยังคงอยู่ในโฟลเดอร์ทำงาน
panels-scope = ขอบเขต
panels-waiting-for-git = กำลังรอ Git
panels-no-tracked-changes-for-a-patch = ไม่มีการเปลี่ยนแปลงที่ติดตามสำหรับแพทช์
panels-save-patch = บันทึกแพทช์
panels-no-changes-in-this-scope = ไม่มีการเปลี่ยนแปลงในขอบเขตนี้
panels-stash-changes-to-files = เก็บการเปลี่ยนแปลงใน { $count } ไฟล์ชั่วคราว
panels-resolve-conflicts-to-commit = แก้ไขข้อขัดแย้ง { $count } ข้อที่ต้องทำการคอมมิท
panels-commit-and-merge = ทำการคอมมิทและรวมเข้าด้วยกัน
panels-no-changes-to-commit = ไม่มีการเปลี่ยนแปลงสำหรับคอมมิต
panels-stage-files-to-commit = เตรียมไฟล์เพื่อคอมมิต
panels-type-a-message-to-commit = พิมพ์ข้อความสำหรับคอมมิต
panels-amend-previous-commit = แก้ไขการคอมมิทก่อนหน้านี้
panels-amend-previous-commit-and-push = แก้ไขคอมมิตก่อนหน้าและพุช
panels-commit-changes-to-files = คอมมิตการเปลี่ยนแปลงใน { $count } ไฟล์
panels-commit-changes-to-files-and-push = ทำการคอมมิทการเปลี่ยนแปลงไปยังแฟ้ม { $count } แฟ้ม และส่งไปยัง
panels-wait-for-the-running-commit-to = รอให้คอมมิตที่กำลังทำงานเสร็จสิ้นก่อนทำการคอมมิตอีกครั้ง
panels-resolve-and-stage-every-conflicted-file = แก้ไขและเตรียมไฟล์ที่ขัดแย้งทั้งหมดก่อนคอมมิต
panels-amend-a-published-commit = แก้ไขการคอมมิทที่ได้เผยแพร่หรือไม่?
panels-this-commit-is-already-on-its = คอมมิตนี้อยู่บนสาขาต้นทางอยู่แล้ว การแก้ไขเปลี่ยนแปลง ID และอาจต้องใช้ force push
panels-amend-commit = แก้ไขคอมมิต
panels-filter-visible-files = ตัวกรองแฟ้มที่เห็นได้
panels-retry-folder-load = ลองโหลดโฟลเดอร์อีกครั้ง
panels-submodule-at = Submodule ที่ { $commit }
panels-this-path-contains-bytes-outside-utf = พาธนี้มีไบต์นอกเหนือจาก UTF-8 และไม่สามารถเปิดได้
panels-loading-commit = กำลังโหลดคอมมิต…
panels-commit-label = ทำการคอมมิท:
panels-copy-commit-sha = คัดลอก sha ของคอมมิต
panels-close-esc = ปิด (Esc)
panels-explain-this-commit-with-ai = อธิบายคอมมิตนี้ด้วย AI
panels-verified-signature = ลายเซ็นที่ตรวจสอบแล้ว
panels-bad-signature = ลายเซ็นไม่ถูกต้อง
panels-valid-signature-unknown-trust = ลายเซ็นใช้ได้, ไม่รู้จักความไว้วางใจ
panels-expired-signature = ลายเซ็นหมดอายุแล้ว
panels-signature-key-expired = กุญแจลายเซ็นหมดอายุแล้ว
panels-signature-key-revoked = กุญแจลายเซ็นถูกยกเลิก
panels-signature-could-not-be-checked = ไม่สามารถตรวจสอบลายเซ็นได้
panels-authored-date = สร้างโดย { $date }
panels-based-on = อ้างอิงจาก
panels-parent = บิดา
panels-more-parents = อีก { $count } คน
panels-compare-with-2 = เปรียบเทียบกับ
panels-parent-2 = บิดา { $number } · { $sha }
panels-delete-reviewed-stash = ลบ Stash ที่ตรวจสอบแล้ว
panels-delete-the-saved-copy-after-reviewing = ลบสำเนาที่บันทึกไว้หลังจากตรวจสอบแฟ้มของมัน
panels-resolve-the-conflicts-first = แก้ไขปัญหาความขัดแย้งก่อน
panels-modified-count = แก้ไข { $count } รายการ
panels-added-count = เพิ่ม { $count } รายการ
panels-deleted-count = ลบ { $count } รายการ
panels-files = แฟ้ม
panels-include-unchanged-files = รวมแฟ้มที่ยังไม่ได้เปลี่ยนแปลง
panels-browse-every-file-in-this-commit = เรียกดูทุกไฟล์ในคอมมิตนี้ รวมถึงไฟล์ที่ไม่ได้เปลี่ยนแปลง
panels-loading-files-2 = กำลังโหลดแฟ้ม…
panels-no-file-changes-to-show = ไม่มีการเปลี่ยนแปลงแฟ้มที่จะแสดง
panels-the-stash-or-conflict-state-changed = สถานะ stash หรือ conflict เปลี่ยนแปลงแล้ว โปรดตรวจสอบอีกครั้งก่อนลบ
panels-delete-the-saved-stash-after-reviewing = ลบ stash ที่บันทึกไว้ { $sha } ({ $message }) หลังจากตรวจสอบไฟล์ที่นำมาใช้ใหม่หรือไม่?
panels-delete-reviewed-stash-2 = ลบ Stash ที่ตรวจสอบแล้ว?
panels-delete-stash = ลบ Stash
panels-resolve-the-current-conflicts-before-deleting = แก้ไขความขัดแย้งปัจจุบันก่อนลบ stash ที่บันทึกไว้
panels-compare-with-upstream = เปรียบเทียบกับ upstream
panels-viewing-diff-between-a-commit-and = กำลังดูความแตกต่างระหว่างการคอมมิทและ WIP
panels-combined-changes = การเปลี่ยนแปลงรวม
panels-viewing-diff-between-2-commits = ดูความแตกต่างระหว่าง 2 คอมมิต
panels-close-comparison-esc = ปิดการเปรียบเทียบ (Esc)
panels-from = จาก
panels-to = นี่
panels-working-directory = ไดเรกทอรีทำงาน
panels-copy = คัดลอก { $sha }
panels-the-upstream-is-a-local-branch = ต้นทางคือสาขาในเครื่อง
panels-comparison-uses-a-snapshot-of-fetch = การเปรียบเทียบใช้ snapshot ของ { $remote } สถานะการดึงข้อมูลเมื่อร้องขอ: { $status }
panels-swap-endpoints = สลับ endpoint
panels-files-changed = เปลี่ยนแฟ้ม { $count } แฟ้ม
panels-clear-selection-esc = ยกเลิกการเลือก (Esc)
panels-selected-commit-actions = การกระทำการคอมมิทที่เลือกไว้
panels-interactive-rebase = Rebase แบบโต้ตอบ
panels-drop-commits = ลบ { $count } คอมมิต
panels-commits-selected = เลือก { $count } คอมมิต
panels-select-consecutive-commits-to-see-their = เลือกคอมมิตที่ต่อเนื่องกันเพื่อดูการเปลี่ยนแปลงรวมกัน
panels-commit-summary = สรุปการคอมมิท
panels-description = คำอธิบาย
panels-no-spelling-suggestions = ไม่มีคำแนะนำการสะกดคำ
