core-system-could-not-identify-the-discarded-changes = ไม่สามารถระบุการเปลี่ยนแปลงที่ถูกทิ้งไว้ได้
core-system-choose-a-gitcraft-discard-backup = เลือกการสำรองข้อมูลแบบ discard ของ GitCraft
core-system-this-discard-backup-is-no-longer = การสำรองข้อมูลแบบ discard นี้ไม่พร้อมใช้งานแล้ว
core-system-could-not-read-the-files-in = ไม่สามารถอ่านแฟ้มในการคืนค่าสำรองข้อมูลนี้ได้
core-system-there-are-no-files-in-this = ไม่มีแฟ้มในแฟ้มสำรองข้อมูลนี้
core-system-the-files-have-changed-since-the = แฟ้มมีการเปลี่ยนแปลงหลังจากการเรียกคืน โปรดบันทึกการเปลี่ยนแป้นเหล่านั้นก่อนที่จะเรียกคืนการสำรองข้อมูลนี้
core-system-an-untracked-file-would-be-overwritten = แฟ้มที่ไม่ติดตามจะถูกเขียนทับ โปรดย้ายมันก่อนที่จะเรียกคืนการสำรองข้อมูลนี้

core-system-could-not-reset-the-working-files =
    { $message }
    ไม่สามารถตั้งค่าแฟ้มที่ทำงานอยู่ใหม่ได้ หลังจากการฟื้นฟูล้มเหลว: { $detail }
    สำรองข้อมูลยังมีอยู่

core-system-could-not-start = ไม่สามารถเริ่มการทำงาน { $program } ได้: { $error }
core-system-choose-an-editor-executable = เลือกแฟ้มที่สามารถประมวลผลได้
core-system-the-executable-was-not-found-browse = ไม่พบไฟล์ที่เรียกใช้งาน ไปที่พาธเต็มหรือใช้คำสั่งใน PATH
core-system-this-editor-has-no-launcher-on = โปรแกรมแก้ไขนี้ไม่มีตัวเรียกใช้งานบนแพลตฟอร์มนี้
core-system-via-launch-services-use-open-sample = { $app } ผ่านบริการปล่อย ใช้ Open sample เพื่อตรวจสอบ
core-system-the-launcher-was-not-found-on = ไม่พบตัวเรียกใช้งาน { $cmd } ใน PATH เลือกไฟล์ที่เรียกใช้งานแบบกำหนดเองหากโปรแกรมแก้ไขถูกติดตั้งแล้ว
core-system-could-not-create-a-temporary-folder = ไม่สามารถสร้างโฟลเดอร์ชั่วคราวได้: { $error }
core-system-could-not-write-the-sample-file = ไม่สามารถเขียนแฟ้มตัวอย่างได้: { $error }
core-system-the-temporary-folder-path-is-not = พาธโฟลเดอร์ชั่วคราวไม่ถูกต้องตาม UTF-8
core-system-choose-the-editor-executable-in-preferences = เลือกตัวแก้ไขที่สามารถประมวลผลได้ จากส่วนปรับแต่ง > เครื่องมือภายนอก
core-system-choose-a-supported-editor-in-preferences = เลือกเครื่องมือแก้ไขที่รองรับในส่วน ตั้งค่า > เครื่องมือภายนอก
core-system-editor-launcher-wasnt-found = เครื่องมือประมวลผล { $cmd } หาไม่เจอ
core-system-editor-launcher-wasnt-found-choose-its = ไม่พบตัวเรียกใช้งาน Editor { $cmd } เลือกไฟล์ที่เรียกใช้งานใน Preferences > External Tools
core-system-could-not-open = ไม่สามารถเปิด { $app }: { $stderr }
core-system-choose-the-terminal-executable-in-preferences = เลือกโปรแกรมเทอร์มินัลที่สามารถประมวลผลได้ จากส่วนปรับแต่ง > เครื่องมือภายนอก
core-system-choose-a-supported-terminal-in-preferences = เลือกเทอร์มินัลที่รองรับใน ตัวเลือก > เครื่องมือภายนอก
core-system-no-terminal-launcher-found-choose-one = ไม่พบโปรแกรมเรียกใช้เทอร์มินัล โปรดเลือกโปรแกรมหนึ่งใน ตัวเลือก > เครื่องมือภายนอก
core-system-git-bash-wasnt-found-next-to = ไม่พบ Git Bash ถัดจาก Git executable ที่กำหนดค่าไว้
core-system-custom-flags-contain-an-unclosed-quote = แฟล็กที่กำหนดเองมีตัวอักษรคำอ้างที่ยังไม่ปิด
core-system-this-file-has-no-changes-to = แฟ้มนี้ไม่มีการเปลี่ยนแปลงที่จะส่งออก
core-system-there-are-no-uncommitted-changes-to = ไม่มีการเปลี่ยนแปลงที่ยังไม่ได้ commit เพื่อใส่ใน patch (ไฟล์ใหม่ต้องถูก stage ก่อน)
core-system-merge-commits-cannot-be-exported-as = ไม่สามารถส่งออก merge commits เป็น mailbox patches ได้ ให้เลือก commit เป็นรายรายการแทน
core-system-the-patch-series-exceeds-the-64 = ชุด patch เกินขีดจำกัดการส่งออก 64 MB เลือก commit น้อยลง
core-system-the-patch-contains-a-path-that = patch มีพาธที่ไม่ถูกต้องตาม UTF-8
core-system-git-could-not-list-all-paths = Git ไม่สามารถแสดงรายการพาธทั้งหมดใน patch ได้
core-system-git-could-not-identify-both-paths = Git ไม่สามารถระบุพาธทั้งสองในแฟ้มที่เปลี่ยนชื่อได้
core-system-no-paths-found-in-the-patch = ไม่มีพาธที่พบในแพทช์
core-system-could-not-open-the-git-commit = ไม่สามารถเปิดแม่แบบการคอมมิชชั่นของ Git ได้: { $error }
core-system-git-commit-templates-must-be-text = เทมเพลต commit ของ Git ต้องเป็นข้อความที่มีขนาดไม่เกิน 64 KB
core-system-the-git-commit-template-is-not = แม่แบบการคอมมิชชั่นของ Git ไม่ได้เป็น UTF-8
core-system-select-a-regular-file = เลือกแฟ้มทั่วไป
core-system-could-not-read-the-patch-for = ไม่สามารถอ่านแพทช์เพื่อตรวจสอบได้: { $error }
core-system-the-temporary-patch-path-contains-unsupported = พาธของแพทช์ชั่วคราวมีอักขระที่ไม่รองรับ
core-system-could-not-read-the-patch-preview = ไม่สามารถอ่านตัวอย่างการปรับปรุงได้: { $error }
core-system-the-file-summary-is-unavailable-for = ไม่สามารถดูสรุปไฟล์สำหรับกล่องจดหมายนี้ได้ Git จะถอดรหัสข้อความเมื่อคุณนำเข้า
core-system-the-patch-file-changed-after-you = ไฟล์ patch มีการเปลี่ยนแปลงหลังจากที่คุณตรวจสอบแล้ว เปิดตัวอย่างอีกครั้งก่อนนำไปใช้
core-system-could-not-read-the-patch-file = ไม่สามารถอ่านแฟ้มปรับปรุงได้: { $error }
core-system-the-patch-filename-contains-unsupported-characte = ชื่อแฟ้มปรับปรุงมีอักขระที่ไม่รองรับ
core-system-finish-or-abort-the-current-git = เสร็จสิ้นหรือยกเลิกปฏิบัติการ Git ก่อนที่จะนำเข้าแพทช์กล่องจดหมาย
core-system-the-saved-path-is-a-file = พาธที่บันทึกไว้เป็นแฟ้ม เลือกโฟลเดอร์ของแหล่งจัดเก็บ
core-system-the-repository-folder-could-not-be = ไม่พบโฟลเดอร์ repository
core-system-could-not-open-the-repository-folder = ไม่สามารถเปิดโฟลเดอร์ repository ได้ { $error }
core-system-enter-each-range-as-base-tip = ป้อนแต่ละช่วงเป็น base..tip โดยใช้ commit ID, branch หรือ tag สองรายการ
core-system-git-could-not-resolve-to-a = Git ไม่สามารถแก้ปัญหา { $reference } ในการคอมมิทได้
core-system-conflict-prevention-is-off-while-is = การป้องกัน conflict ปิดอยู่ขณะที่ { $head } ถูกเช็คเอาท์
core-system-no-branch-matches-this-repositorys-base = ไม่มี branch ใดตรงกับ branch พื้นฐานของ repository นี้
core-system-no-target-branch-to-compare-with = ไม่มีสาขาเป้าหมายให้เปรียบเทียบ
core-system-git-could-not-resolve-both-commits = Git ไม่สามารถแก้ไข commit ทั้งสองรายการสำหรับตัวอย่างได้
core-system-git-reported-a-merge-conflict-without = Git รายงาน conflict การรวมโดยไม่ได้ระบุชื่อไฟล์
core-system-the-displayed-diff-has-changed-refresh = ตัวแปรที่แสดงอยู่ถูกเปลี่ยนแปลง โปรดปรับปรุงและเลือกการเปลี่ยนแป้นอีกครั้ง
core-system-partial-staging-requires-utf-8-text = การ stage บางส่วนต้องเป็นข้อความ UTF-8 Stage ไฟล์ทั้งหมดเพื่อรักษาการเข้ารหัสเดิม
core-system-that-change-is-no-longer-there = การเปลี่ยนแปลงนั้นไม่มีอยู่แล้ว ไฟล์มีการเปลี่ยนแปลง ลองอีกครั้ง
core-system-invalid-hunk-header = หัวส่วนไม่ถูกต้อง
core-system-invalid-old-hunk-range = ช่วงส่วนเก่าไม่ถูกต้อง
core-system-invalid-new-hunk-range = ช่วงส่วนใหม่ไม่ถูกต้อง
core-system-hunk-at-line-did-not-apply = hunk ที่บรรทัด { $start } ไม่สามารถใช้ได้
core-system-hunk-range-overflow = ส่วนเกินช่วงส่วน
core-system-the-temporary-index-path-is-not = พาธ index ชั่วคราวไม่เป็น UTF-8
core-system-the-original-path-already-exists-move = พาธเดิมมีอยู่แล้ว ย้ายก่อน stash การเปลี่ยนชื่อ
core-system-could-not-open-a-temporary-rename = ไม่สามารถเปิดแพทช์เปลี่ยนชื่อชั่วคราวได้
core-system-there-are-no-unstaged-changes-to = ไม่มีไฟล์ที่ยังไม่ได้ stage ให้ discard
core-system-the-rename-or-its-working-file = แฟ้มที่กำลังทำงานหรือแฟ้มที่เปลี่ยนชื่อนั้นถูกเปลี่ยนแปลง โปรดปรับแต่งและลองใหม่อีกครั้ง
core-system-git-kept-the-snapshot-in-stashes = Git เก็บ snapshot ไว้ใน Stashes ก่อนที่การทำความสะอาดจะล้มเหลว { $message }
core-system-there-are-no-untracked-files-to = ไม่มีไฟล์ที่ยังไม่ได้ติดตามให้ stash
core-system-could-not-read-all-untracked-paths = ไม่สามารถอ่านพาธที่ยังไม่ได้ติดตามทั้งหมดได้อย่างปลอดภัย
core-system-an-untracked-file-overlaps-a-staged = ไฟล์ที่ยังไม่ได้ติดตามทับซ้อนกับการลบที่ stage ไว้ Commit หรือ unstage การลบนั้นก่อน
core-system-the-displayed-diff-changed-refresh-it = ตัวแปรที่แสดงให้เห็นถูกเปลี่ยนแปลง โปรดปรับปรุงและเลือกการเปลี่ยนแป้นอีกครั้ง
core-system-the-selected-hunk-is-unavailable = ส่วนที่เลือกไม่พร้อมใช้งาน
core-system-the-selected-change-overlaps-staged-changes = การเปลี่ยนแปลงที่เลือกทับซ้อนกับการเปลี่ยนแปลงที่ stage ไว้ Stash ไฟล์นั้นหรือ unstage การเปลี่ยนแปลงที่ทับซ้อนก่อน
core-system-no-changed-lines-were-selected = ไม่มีบรรทัดที่ถูกเปลี่ยนแปลงถูกเลือก
core-system-the-selection-was-saved-to-the = การเลือกถูกบันทึกไว้ใน stash Git ไม่สามารถลบออกจาก working folder ได้: { $error }
core-system-the-file-is-too-large-for = แฟ้มมีขนาดใหญ่เกินไปที่จะใช้แสดงตัวอย่างรูปแบบได้
core-system-utf-8-with-bom = UTF-8 พร้อม BOM
core-system-no-line-endings = ไม่มีจุดจบของบรรทัด
core-system-git-could-not-verify-the-file = Git ไม่สามารถตรวจสอบคุณสมบัติการเข้ารหัส working-tree ของแฟ้มได้
core-system-git-specifies-a-working-tree-encoding = Git ระบุการเข้ารหัสของต้นไม้ทำงานสำหรับแฟ้มนี้ โปรดตรวจสอบ .gitattributes ก่อนที่จะแปลงมันเป็น UTF-8
core-system-the-file-changed-outside-this-editor = แฟ้มถูกเปลี่ยนแปลงนอกตัวแก้ไขนี้ ฉบับร่างของคุณถูกเก็บไว้ โปรดเปิดแฟ้มใหม่ และเปรียบเทียบก่อนที่จะบันทึก
core-system-file-has-no-parent-directory = ไฟล์ไม่มีไดเรกทอรีแม่
core-system-file-has-no-name = ไฟล์ไม่มีชื่อ
core-system-the-file-resolves-outside-this-repository = ไฟล์นั้นอยู่นอก repository นี้และไม่สามารถบันทึกที่นี่ได้
core-system-the-file-resolves-into-the-repositorys = ไฟล์นี้ถูกแปลงเป็นเมทาดาต้า Git ของคลังโค้ดและไม่สามารถบันทึกที่นี่ได้
core-system-the-resolved-path-is-not-valid = พาธที่แปลงแล้วไม่ถูกต้องตามรูปแบบ UTF-8 และไม่สามารถตรวจสอบคุณสมบัติได้
core-system-could-not-verify-the-git-lfs = ไม่สามารถตรวจสอบการล็อก Git LFS สำหรับ { $file } ได้: { $error }
core-system-lock-with-git-lfs-before-editing = ล็อค { $file } ด้วย Git LFS ก่อนที่จะแก้ไขมัน
core-system-the-output-format-or-destination-changed = รูปแบบหรือจุดหมายของผลลัพธ์ถูกเปลี่ยนแปลงหลังจากดูตัวอย่าง โปรดตรวจสอบรูปแบบแฟ้มอีกครั้งก่อนที่จะบันทึก
core-system-existing-bytes-cannot-be-decoded = ไม่สามารถถอดรหัสไบต์ที่มีอยู่ด้วยการเข้ารหัสนี้ได้ เลือกการเข้ารหัสคลังโค้ดที่ถูกต้อง หรือแปลงข้อความที่ตรวจสอบแล้วเป็น UTF-8 อย่างชัดเจน ไฟล์ต้นฉบับยังคงอยู่
core-system-reload-the-file-history-to-continue = โหลดประวัติการใช้งานแฟ้มใหม่เพื่อทำต่อไป
core-system-this-history-position-is-invalid = ตำแหน่งประวัติ (history position) นี้ไม่ถูกต้อง
core-system-choose-a-commit-to-blame = เลือกคอมมิตเพื่อ blame
core-system-could-not-read-this-file-for = ไม่สามารถอ่านไฟล์นี้เพื่อ blame ได้
core-system-this-file-exceeds-the-2-mb = ไฟล์นี้เกินขีดจำกัด blame 2 MB เปิดใน editor ภายนอก
core-system-this-file-exceeds-the-100-000 = ไฟล์นี้เกินขีดจำกัด blame 100000 บรรทัด
core-system-is-not-a-file-in-this = "{ $file }" ไม่ใช่แฟ้มในแหล่งจัดเก็บนี้
core-system-could-not-read-this-file-it = ไม่สามารถอ่านแฟ้มนี้ได้ อาจจะเพราะมันถูกย้ายหรือลบไปแล้ว
core-system-this-file-is-too-large-to = แฟ้มนี้ใหญ่เกินกว่าจะคัดลอกได้
core-system-this-is-a-binary-file-so = นี่เป็นแฟ้มไบนารี ดังนั้นมันจะไม่สามารถถูกคัดลอกเป็นข้อความได้
core-system-git-version-check-timed-out = หมดเวลาการตรวจสอบรุ่นของ Git
core-system-git-could-not-start-requirement = GitCraft ต้องการ Git 2.38 หรือรุ่นใหม่กว่านี้ ไม่สามารถเริ่มการทำงาน Git ได้ โปรดตรวจสอบ ตัวเลือก > ทดลอง > ตัวประมวลผล Git ได้
core-system-git-is-too-old = GitCraft ต้องการ Git 2.38 หรือรุ่นใหม่กว่านี้ ส่วนที่ปรับแต่งไว้จะแสดง Git { $version }
core-system-git-reported-no-version = GitCraft ต้องการ Git 2.38 หรือรุ่นใหม่กว่านี้ โปรแกรมที่ปรับแต่งไว้ไม่ได้รายงานรุ่นของ Git
core-system-history-filters-must-be-at-most = ตัวกรองประวัติ (history filters) ต้องมีขนาดไม่เกิน 4096 ไบต์ และไม่สามารถมีอักขระ NUL ได้
core-system-enter-dates-in-yyyy-mm-dd = ป้อนวันที่ในรูปแบบ YYYY-MM-DD
core-system-the-end-date-must-be-on = วันที่สิ้นสุดต้องเป็นวันที่หรือหลังวันที่เริ่ม
core-system-choose-a-supported-content-search-mode = เลือกโหมดการค้นหาเนื้อหาที่รองรับ
core-system-enter-a-repository-relative-path-using = ป้อนพาธที่สัมพันธ์กับคลังโค้ดโดยใช้ forward slashes
core-system-a-git-read-stopped-unexpectedly = การอ่าน Git หยุดชะงักโดยไม่คาดคิด
core-system-git-status-read-stopped-unexpectedly = การอ่านสถานะ Git หยุดชะงักโดยไม่คาดคิด
core-system-file-mode-changed = โหมดแฟ้มเปลี่ยนจาก { $old } เป็น { $new }
core-system-partial-changes-and-text-patch-export = การเปลี่ยนแปลงบางส่วนและการส่งออก text patch ต้องมีเนื้อหา patch เป็น UTF-8 เตรียมไฟล์ทั้งหมดเพื่อคง byte เดิมไว้ หรือแปลงเป็น UTF-8 ก่อน
core-system-large-diff-use-the-virtualized-comparison = diff ขนาดใหญ่: ใช้การเปรียบเทียบแบบ virtualized หรือการดำเนินการไฟล์เต็มรูปแบบ
core-system-binary-file = ไฟล์ไบนารี
core-system-history-changed-reload-the-repository-to = เปลี่ยนประวัติการแก้ไข โหลดแหล่งจัดเก็บใหม่เพื่อทำต่อไป
core-system-could-not-create-a-cancellable-git = ไม่สามารถสร้างงาน Git ที่ยกเลิกได้: { $error }
core-system-could-not-start-git = ไม่สามารถเริ่ม git ได้: { $error }
core-system-could-not-read-the-selected-git = ไม่สามารถอ่านตัวชี้ Git LFS ที่เลือกได้ รีเฟรชไฟล์แล้วลองอีกครั้ง
core-system-the-lfs-pointer-changed-refresh-the = ตัวชี้ LFS เปลี่ยนไป รีเฟรชไฟล์และตรวจสอบ object ID ใหม่
core-system-git-lfs-kept-the-pointer-because = Git LFS เก็บ pointer ไว้เพราะไม่สามารถแคชอ็อบเจกต์ได้ ตรวจสอบ endpoint ของ LFS และการตั้งค่าการดาวน์โหลด
core-system-the-working-copy-no-longer-has = working copy ไม่มี pointer นี้แล้ว เนื้อหาไฟล์เดิมยังคงอยู่
core-system-this-pointer-uses-a-git-lfs = ตัวชี ้ นำนี้ใช้ส่วนขยาย Git LFS รีฟอร์มมันด้วยการปรับแต่ง Git LFS ของแหล่งเก็บข้อมูล
core-system-the-pointer-differs-from-the-current = ตัวชี้แตกต่างจาก commit ปัจจุบันหรือเวอร์ชันที่เตรียมไว้ ตรวจสอบไฟล์ก่อนกู้คืน
core-system-the-working-pointer-is-unavailable = working pointer ไม่พร้อมใช้งาน
core-system-the-working-pointer-changed-review-the = working pointer เปลี่ยนไป ตรวจสอบไฟล์ก่อนกู้คืน
core-system-git-lfs-did-not-report-a = Git LFS ไม่รายงาน local cache
core-system-download-the-git-lfs-object-before = ดาวน์โหลดอ็อบเจกต์ Git LFS ก่อนแทนที่ working copy pointer
core-system-the-cached-lfs-object-is-larger = วัตถุ LFS ที่เก็บไว้ในแคช ใหญ่กว่าขนาดที่ตรวจสอบแล้ว
core-system-the-cached-lfs-object-failed-verification = วัตถุ LFS ที่เก็บไว้ในแคชล้มเหลวในการตรวจสอบ ถูกเก็บตัวชี้นำที่ทำงานอยู่ไว้
core-system-the-working-pointer-changed-while-reading = ตัวชี้นำที่ทำงานได้เปลี่ยนไป ขณะอ่านวัตถุที่เก็บไว้ในแคช
core-system-repository-scan-canceled = ยกเลิกการสแกนคลังโค้ด
core-system-could-not-scan-this-folder = ไม่สามารถสแกนโฟลเดอร์นี้ได้: { $error }
core-system-branch-is-required = ต้องการสาขา { $branch }

core-system-gitflow-name-is-required =
    { $kind ->
        [feature] ต้องระบุชื่อฟีเจอร์
        [release] ต้องระบุชื่อการเผยแพร่
       *[hotfix] ต้องระบุชื่อ hotfix
    }

core-system-unknown-gitflow-branch-type = ไม่รู้จักประเภทสาขาของ Gitflow

core-system-gitflow-branch-required-to-start =
    { $kind ->
        [feature] ต้องมี branch { $branch } เพื่อเริ่ม feature
        [release] ต้องมี branch { $branch } เพื่อเริ่ม release
       *[hotfix] ต้องมี branch { $branch } เพื่อเริ่ม hotfix
    }

core-system-unknown-gitflow-branch-type-2 = ไม่รู้จักประเภทของสาขา Gitflow
core-system-the-tag-is-invalid = แท็ก { $tag } ผิดปกติ
core-system-tag-exists-and-does-not-point = มีแท็ก { $tag } อยู่ และไม่ได้แสดงไปยังการคอมมิท

core-system-gitflow-branch-required-to-finish-this =
    { $kind ->
        [feature] ต้องมี branch { $branch } เพื่อจบ feature
        [release] ต้องมี branch { $branch } เพื่อจบ release
       *[hotfix] ต้องมี branch { $branch } เพื่อจบ hotfix
    }

core-system-the-target-branch-is-checked-out = สาขาเป้าหมาย { $branch } ถูกเช็คออกใน { $path }
core-system-tag-already-exists-and-does-not = มีป้ายกำกับ { $tag } อยู่แล้ว และไม่ตรงกับปฏิบัติการที่ยังไม่เสร็จสิ้นนี้

core-system-gitflow-nothing-to-finish =
    { $kind ->
        [feature] ไม่มีฟีเจอร์ที่ต้องทำต่อ
        [release] ไม่มีเวอร์ชันที่ต้องทำต่อ
       *[hotfix] ไม่มี hotfix ที่ต้องทำต่อ
    }

core-system-branch-is-required-to-finish-feature = ต้องมี branch { $branch } เพื่อจบ feature

core-system-gitflow-branch-required-to-finish =
    { $kind ->
        [feature] ต้องใช้ { $branch } เพื่อทำฟีเจอร์ให้เสร็จ
        [release] ต้องใช้ { $branch } เพื่อทำ release ให้เสร็จ
       *[hotfix] ต้องใช้ { $branch } เพื่อทำ hotfix ให้เสร็จ
    }

core-system-a-default-branch-could-not-be = ไม่สามารถระบุ branch เริ่มต้นได้ การทำความสะอาด branch ต้องการ branch เริ่มต้นเพื่อเปรียบเทียบ
core-system-git-returned-an-incomplete-branch-record = Git ส่งคืนบันทึก branch ไม่สมบูรณ์
core-system-could-not-inspect-gitmodules = ไม่สามารถตรวจสอบ .gitmodules ได้: { $error }
core-system-gitmodules-must-be-a-regular-file = .gitmodules ต้องเป็นไฟล์ปกติ
core-system-could-not-read-gitmodules = ไม่สามารถอ่าน .gitmodules ได้: { $error }
core-system-gitmodules-exceeds-the-1-mib-review = ขนาดของแฟ้ม .gitmodules เกินกว่าที่จำกัดการตรวจสอบ 1 MiB
core-system-the-path-is-no-longer-listed = พาธไม่ได้อยู่ในแฟ้ม .gitmodules อีกต่อไปแล้ว
core-system-more-than-one-submodule-uses-this = มอดูลย่อยมากกว่าหนึ่งตัวใช้พาธนี้ใน .gitmodules
core-system-enter-a-remote-url-or-path = ป้อนที่อยู่ URL หรือพาธระยะไกล โดยไม่ต้องใช้ตัวควบคุม
core-system-could-not-resolve-repository-folder = ไม่สามารถระบุโฟลเดอร์ repository ได้: { $error }
core-system-resolve-the-linked-submodule-folder-before = แก้ไขโฟลเดอร์ของโมดูลย่อยที่เชื่อมโยงไว้ก่อนที่จะปรับปรุงที่อยู่ URL ของมัน
core-system-gitmodules-changed-since-this-review-open = .gitmodules มีการเปลี่ยนแปลงตั้งแต่การตรวจสอบนี้ เปิดรายละเอียด submodule อีกครั้ง
core-system-this-revision-uses-git-lfs = การแก้ไขนี้ใช้ Git LFS ติดตั้ง Git LFS รัน git lfs install แล้วลอง checkout ใหม่
core-system-git-lfs-version-check-timed-out = การตรวจสอบเวอร์ชัน Git LFS หมดเวลา
core-system-could-not-check-the-target-tree = ไม่สามารถตรวจสอบ tree เป้าหมายสำหรับคุณสมบัติ Git LFS ได้
core-system-could-not-read-the-target-trees = ไม่สามารถอ่านคุณสมบัติ Git LFS ของต้นไม้เป้าหมายได้
core-system-git-lfs-configuration-check-timed-out = การตรวจสอบการตั้งค่า Git LFS หมดเวลา
core-system-git-lfs-did-not-report-its = Git LFS ไม่ได้รายงานตำแหน่งของแคช
core-system-cache-cleanup-is-unavailable-for-a = ไม่สามารถทำความสะอาดแคชได้สำหรับไดเรกทอรี Git LFS ที่กำหนดเองหรือใช้ร่วมกัน
core-system-git-lfs-returned-an-unrecognized-cache = Git LFS กลับมาเป็นแคชที่ไม่สามารถรับรู้ได้ โปรดปรับปรุง Git LFS และลองใหม่อีกครั้ง
core-system-a-git-lfs-cache-object-points = วัตถุแคช Git LFS ชี้ออกนอกตำแหน่งที่คาดไว้
core-system-git-lfs-returned-incomplete-cache-details = Git LFS คืนข้อมูลแคชที่ไม่สมบูรณ์ โปรดปรับปรุง Git LFS และลองใหม่อีกครั้ง
core-system-git-returned-incomplete-lockable-attributes = Git กลับมาไม่สมบูรณ์ของคุณสมบัติที่ล็อคได้
core-system-the-git-lfs-lock-server-did = เซิร์ฟเวอร์ล็อก Git LFS ไม่ตอบสนอง
core-system-the-git-lfs-server-did-not = เซิร์ฟเวอร์ Git LFS ไม่ได้ส่งคืนการเป็นเจ้าของล็อกที่ตรวจสอบแล้ว
core-system-missing-git-lfs-lock-id = ขาด Git LFS lock ID
core-system-missing-git-lfs-lock-path = ขาด Git LFS lock path
core-system-an-ignore-rule-must-be-a = กฎการละเลยต้องเป็นข้อความแค่บรรทัดเดียว
core-system-could-not-read-gitignore-its-contents = ไม่สามารถอ่านแฟ้ม .gitignore ได้ เนื้อหาของมันถูกเก็บไว้: { $error }
core-system-this-gitignore-contains-binary-or-unsupported = .gitignore นี้มีข้อมูลไบนารีหรือข้อมูลที่เข้ารหัสที่ไม่รองรับ เนื้อหาถูกเก็บไว้
core-system-choose-an-empty-folder-for-a = เลือกโฟลเดอร์ว่างสำหรับจัดเก็บใหม่ แฟ้มที่อยู่แล้วยังไม่ถูกเปลี่ยนแปลง
core-system-repository-created-but-git-lfs-setup = สร้างแหล่งเก็บข้อมูล แต่การตั้งค่า Git LFS ยังไม่เสร็จสมบูรณ์: { $message } ตรวจสอบการติดตั้ง Git LFS และฮ็อก pre-push ที่มีอยู่แล้ว จากนั้นลองใช้ Initialize LFS ในตัวเลือกของแหล่งจัดเก็บข้อมูลอีกครั้ง
core-system-text-cannot-be-saved-as = ไม่สามารถบันทึกข้อความนี้เป็น { $encoding } บันทึกเป็น UTF-8 เพื่อรักษาอักขระทั้งหมด
core-system-set-your-name-and-email-profiles = ตั้งชื่อและอีเมลของคุณ (โพรไฟล์หรือบัญชีผู้ใช้) ก่อน
core-system-a-gpg-passphrase-cannot-contain-line = รหัสผ่าน GPG ไม่สามารถมีขึ้นบรรทัดใหม่ได้
core-system-the-key-was-created-but-could = สร้างคีย์แล้วแต่ไม่พบในภายหลัง
core-system-no-public-key-found-for = ไม่มีกุญแจสาธารณะสำหรับ { $key }
core-system-the-backup-files-or-git-operation = แฟ้มสำรองข้อมูลหรือปฏิบัติการของ Git มีการเปลี่ยนแปลง โปรดตรวจสอบตัวเลือกอีกครั้งก่อนที่จะลบมัน
core-system-gitcraft-is-closing = GitCraft กำลังปิด
core-system-request-cancelled = คำขอถูกยกเลิก
core-system-the-request-timed-out = คำขอหมดเวลา
core-system-read-cancelled-or-timed-out = การอ่านถูกยกเลิกหรือหมดเวลา
core-system-git-command-timed-out-review-the = คำสั่ง Git หมดเวลา ตรวจสอบสถานะคลังโค้ดก่อนลองอีกครั้ง
core-system-git-read-cancelled-or-timed-out = การอ่าน Git ถูกยกเลิกหรือหมดเวลา
core-system-git-output-exceeded-the-read-budget = ข้อมูลส่งออกของ Git เกินกว่างบประมาณการอ่าน
core-system-these-commits-include-a-merge-interactive = คอมมิตเหล่านี้มี merge รวม ไม่รองรับ interactive rebase บน merge commits
core-system-could-not-locate-the-repositorys-git = ไม่สามารถหาไดเรกทอรี Git ของแหล่งเก็บข้อมูลได้
core-system-finish-or-abort-the-current-replay = ทำการเสร็จสิ้นหรือยกเลิกการเล่นซ้ำปัจจุบันก่อนเริ่มแผนอื่น
core-system-each-replay-step-must-identify-a = ทุกขั้นตอนการเล่นซ้ำต้องระบุการคอมมิทด้วยค่าฮาชเต็ม
core-system-a-replay-command-must-be-one = คำสั่งเล่นใหม่ต้องเป็นบรรทัดที่ไม่ว่าง จำนวนมากสุด 8192 ไบต์
core-system-the-replay-plan-contains-a-merge = แผนการเล่นซ้ำมี merge commit ทำ cherry-pick แยกกันเพื่อเลือก parent
core-system-could-not-prepare-a-merge-conflict = ไม่สามารถเตรียมความขัดแย้งในการรวมได้ { $error }
core-system-the-folder-doesnt-exist = โฟลเดอร์ { $path } ยังไม่มีอยู่
core-system-is-not-a-git-repository = { $path } ไม่ใช่แหล่งเก็บข้อมูลของ Git
core-system-the-selected-commit-is-no-longer = คอมมิตที่เลือกไม่พร้อมใช้งานอีกต่อไป
core-system-the-selected-commit-is-invalid = คอมมิตที่เลือกไม่ถูกต้อง
core-system-this-repositorys-remote-isnt-on-a = รีโมทของแหล่งเก็บข้อมูลนี้ไม่ได้อยู่บนบริการที่เชื่อมต่อ ({ core-hosting-settings })
core-system-enter-a-folder-name-without-parent = ป้อนชื่อโฟลเดอร์ โดยไม่ต้องป้อนชื่อไดเรกทอรีพ่อแม่
core-system-no-available-clone-folder-name-was = ไม่พบชื่อโฟลเดอร์โคลนที่พร้อมใช้งาน เลือกชื่ออื่นหรือโฟลเดอร์แม่
core-system-enter-a-repository-url-or-path = ป้อนที่อยู่ URL หรือพาธของแหล่งจัดเก็บ โดยไม่ต้องใช้ตัวเลือกคำสั่ง
core-system-use-a-single-valid-folder-name = ใช้ชื่อโฟลเดอร์ที่ถูกต้องเพียงชื่อเดียวภายในโฟลเดอร์แม่ที่เลือก
core-system-folder-already-exists-try = มีโฟลเดอร์ { $name } อยู่แล้ว ลองใช้ { $available }
core-system-lfs-required-history-downloaded = { core-system-this-revision-uses-git-lfs } ประวัติ Git ถูกดาวน์โหลดไปยัง { $folder }
core-system-the-repository-was-cloned-but-its = จัดเก็บได้ถูกคลอน แต่ไม่สามารถเริ่มโมดูลย่อยของมันได้: { $message }
core-system-the-repository-was-cloned-but-the = repository ถูก clone แต่ไม่สามารถตั้งค่า sparse checkout ได้: { $message }
core-system-settings-path-has-no-parent = พาธการตั้งค่าไม่มีพ่อแม่
core-system-invalid-preferences-were-preserved-in = การตั้งค่าที่ไม่ถูกต้องถูกเก็บไว้ใน { $saved }
core-system-could-not-read-the-existing-preferences = ไม่สามารถอ่าน { $path }: { $error } ได้ ปรับแต่งที่ตั้งไว้ก่อนหน้านี้จะถูกเก็บไว้
core-system-restored-preferences-from-the-last-readable = ปรับปรุงค่าที่ตั้งไว้จากแฟ้มสำรองข้อมูลที่สามารถอ่านได้ครั้งสุดท้าย
core-system-no-readable-backup-was-available = { $warning } ไม่มีแฟ้มสำรองข้อมูลที่อ่านได้
core-system-preferences-must-be-a-json-object = ค่าที่กำหนดเองต้องเป็นวัตถุ JSON
core-system-preferences-on-disk-are-invalid-restart = การตั้งค่าบนดิสก์ไม่ถูกต้อง รีสตาร์ทเพื่อกู้คืนก่อนบันทึก
core-system-could-not-lock-the-preferences = ไม่สามารถล็อคค่าที่ตั้งได้: { $error }
core-system-failed-to-open-path = ล้มเหลวในการเปิดพาธ
core-system-failed-to-open = ล้มเหลวในการเปิด: { $error }
core-system-the-stash-message-contains-an-invalid = ข้อความ stash มีอักขระไม่ถูกต้อง
core-system-git-could-not-resolve-the-stash = Git ไม่สามารถแก้ไขพาธของ stash ได้
core-system-this-repository-does-not-have-a = คลังโค้ดนี้ไม่มีบันทึก stash ที่ผูกกับไฟล์ที่ GitCraft สามารถแก้ไขได้อย่างปลอดภัย
core-system-could-not-lock-the-stash-list = ไม่สามารถล็อกรายการ stash ได้: { $error }
core-system-that-stash-no-longer-exists = stash นั้นไม่มีอยู่แล้ว
core-system-the-selected-stash-moved-refresh-and = stash ที่เลือกถูกย้ายแล้ว รีเฟรชและลองอีกครั้ง
core-system-the-stash-log-is-incomplete = บันทึก stash ไม่สมบูรณ์
core-system-the-stash-log-entry-has-no = รายการบันทึก stash ไม่มีช่องข้อความ
core-system-the-stash-order-changed-refresh-and = ลำดับของ stash เปลี่ยนไป รีเฟรชและลองอีกครั้ง
core-system-the-repository-window-has-closed = หน้าต่างของแหล่งจัดเก็บข้อมูลถูกปิดแล้ว
core-system-paste-at-most-256-kb-at = ใส่ข้อมูลจำนวนมากสุด 256 KB เข้าไปในเทอร์มินัลในแต่ละครั้ง
core-system-that-terminal-has-closed = เทอร์มินัลนั้นปิดแล้ว
core-system-terminal-input-is-busy-or-closed = ข้อมูลเข้าเทอร์มินัลกำลังยุ่งหรือปิดอยู่ โปรดรอก่อนที่จะส่งข้อมูลเข้าอีก
core-system-the-update-feed-names-an-invalid = ฟีดอัปเดตระบุเวอร์ชันที่ไม่ถูกต้อง
core-system-the-newest-release-has-no-update = เวอร์ชันล่าสุดไม่มีการอัปเดตสำหรับแพลตฟอร์มนี้
core-system-the-update-feed-has-an-invalid = แหล่งป้อนการอัปเดตมีที่อยู่ดาวน์โหลดที่ไม่ถูกต้อง
core-system-the-update-feed-has-an-insecure = แหล่งป้อนการอัปเดตมีที่อยู่ดาวน์โหลดที่ไม่ปลอดภัย
core-system-the-update-signature-is-malformed = ลายเซ็นการปรับปรุงมีรูปแบบไม่ถูกต้อง
core-system-the-update-public-key-is-invalid = กุญแจสาธารณะของการปรับปรุงไม่ถูกต้อง
core-system-the-updates-signature-doesnt-match-it = ลายเซ็นของการปรับปรุงไม่ตรงกัน มันไม่ได้ถูกติดตั้งไว้
core-system-the-update-is-signed-for-version = ปรับปรุงนี้ ลงนามสำหรับเวอร์ชั่น { $signed } ไม่ใช่ { $version }
core-system-this-copy-was-installed-from-a = สำเนานี้ถูกติดตั้งจากแพกเกจ โปรดติดตั้งแพกเกต DEB หรือ RPM รุ่นใหม่จาก GitHub Releases
core-system-updates-arent-available-on-this-platform = ไม่มีข้อมูลอัปเดตสำหรับแพลตฟอร์มนี้
core-system-the-update-feed-answered = ฟีดอัปเดตตอบกลับ { $status }
core-system-the-update-feed-is-too-large = แหล่งป้อนการอัปเดตมีขนาดใหญ่เกินไป
core-system-the-update-feed-is-not-valid = ฟีดอัปเดตไม่ถูกต้อง
core-system-could-not-save-the-update = ไม่สามารถบันทึกการปรับปรุงได้: { $error }
core-system-the-download-answered = การดาวน์โหลดตอบกลับ { $status }
core-system-the-update-is-too-large = ข้อมูลที่อัปเดตใหญ่เกินไป
core-system-could-not-find-gitcraft = ไม่พบ GitCraft: { $error }
core-system-could-not-identify-this-gitcraft-process = ไม่สามารถระบุโพรเซส GitCraft นี้ได้: { $error }
core-system-could-not-schedule-the-installer = ไม่สามารถกำหนดเวลาติดตั้งได้: { $error }
core-system-this-copy-is-not-an-appimage = สำเนานี้ไม่ใช่ AppImage
core-system-could-not-find-gitcrafts-application-bundle = ไม่สามารถค้นหาแพกเกจโปรแกรมของ GitCraft ได้
core-system-could-not-locate-windows-powershell = ไม่สามารถค้นหา Windows PowerShell ได้
core-system-could-not-find-the-installed-gitcraft = ไม่พบ GitCraft ที่ติดตั้งไว้
core-system-could-not-start-gitcraft-again = ไม่สามารถเริ่ม GitCraft ใหม่ได้: { $error }
core-system-the-update-is-not-an-appimage = ปรับปรุงนี้ไม่ใช่ AppImage
core-system-the-appimage-has-no-folder = รูปภาพแอพพลิเคชันไม่มีโฟลเดอร์
core-system-could-not-write-the-update-next = ไม่สามารถเขียนการปรับปรุงที่อยู่ใกล้กับ AppImage ได้: { $error }
core-system-could-not-replace-the-appimage = ไม่สามารถแทนที่ AppImage ได้: { $error }
core-system-could-not-find-a-package-manager = ไม่สามารถหาตัวจัดการแพกเกจเพื่อติดตั้งการปรับปรุงได้
core-system-could-not-find-pkexec = ไม่พบ pkexec ซึ่งจะขอสิทธิ์ผู้ดูแลระบบ โปรดติดตั้งการปรับปรุงด้วยตัวจัดการแพกเกจของคุณ
core-system-could-not-ask-for-administrator-permission = ไม่สามารถขอสิทธิ์ผู้ดูแลระบบได้: { $error }
core-system-the-package-installer-failed = โปรแกรมติดตั้งแพกเกจล้มเหลว: { $error }
core-system-the-package-installer-exited-with = โปรแกรมติดตั้งแพกเกจได้ออกจากระบบด้วยรหัส { $code }
core-system-the-application-has-no-folder = แอปพลิเคชันไม่มีโฟลเดอร์
core-system-could-not-unpack-the-update-next = ไม่สามารถแตกไฟล์อัปเดตข้าง GitCraft ได้: { $error }
core-system-could-not-unpack-the-update = ไม่สามารถแตกไฟล์อัปเดตได้: { $error }
core-system-the-update-holds-no-application = การอัปเดตไม่มีแอปพลิเคชัน
core-system-could-not-move-the-current-gitcraft = ไม่สามารถย้าย GitCraft ปัจจุบันไปด้านข้างได้: { $error }
core-system-could-not-install-the-update = ไม่สามารถติดตั้งการปรับปรุงได้: { $error }
core-system-cannot-watch = ฉันไม่สามารถดู { $directory }: { $error }
core-system-workspace = พื้นที่ทำงาน
core-system-could-not-write-the-workspace = ไม่สามารถเขียนพื้นที่ทำงานได้: { $error }
core-system-the-workspace-file-is-larger-than = แฟ้มพื้นที่ทำงานมีขนาดใหญ่กว่า 1 MiB
core-system-could-not-read-the-workspace = ไม่สามารถอ่านพื้นที่ทำงานได้: { $error }
core-system-this-is-not-a-gitcraft-workspace = นี่ไม่ใช่แฟ้มพื้นที่ทำงานของ GitCraft
core-system-imported-workspace = พื้นที่ทำงานที่นำเข้า
core-system-the-workspace-file-is-larger-than-2 = ไฟล์พื้นที่ทำงานมีขนาดใหญ่กว่า 8 MiB
core-system-could-not-read-the-workspace-folders = ไม่สามารถอ่านโฟลเดอร์ของพื้นที่ทำงานได้: { $error }
core-system-folder-path-is-missing = ไม่มีพาธโฟลเดอร์
core-system-a-block-comment-in-the-workspace = คอมเมนต์บล็อกใน workspace ไม่สมบูรณ์
core-system-this-linked-worktree-is-no-longer = worktree ที่เชื่อมโยงนี้ไม่ได้ลงทะเบียนแล้ว
core-system-choose-a-worktree-folder-and-enter = เลือกโฟลเดอร์ worktree และป้อนชื่อ branch ที่ถูกต้อง
core-system-the-folder-already-has-a-worktree = โฟลเดอร์ { $path } มี worktree อยู่แล้ว
core-system-is-already-checked-out-at = { $branch } เช็คออกแล้วที่ { $path }
core-system-the-folder-already-contains-files-choose = โฟลเดอร์ { $path } มีแฟ้มอยู่แล้ว โปรดเลือกโฟลเดอร์ที่ว่างหรือโฟลด์ใหม่
core-system-could-not-use = ไม่สามารถใช้ { $path } ได้ { $error }
core-system-enter-a-valid-name-for-the = ป้อนชื่อสาขาใหม่ที่ถูกต้อง
core-system-the-branch-already-exists-choose-the = สาขา { $branch } มีอยู่แล้ว เลือกสาขาที่มีอยู่หรือป้อนชื่อใหม่
core-system-the-worktree-is-locked-disconnected-or = worktree ถูกล็อก ไม่เชื่อมต่อ หรือถูกย้าย รีเฟรชและตรวจสอบอีกครั้ง
core-system-could-not-remove-the-stale-worktree = ไม่สามารถลบการลงทะเบียน worktree ที่เก่าไปได้ { $error }
core-system-the-worktree-registry-is-outside-the = ทะเบียน worktree อยู่นอกคลังโค้ด
core-system-the-worktree-is-locked-or-its = worktree ถูกล็อกหรือลิงก์ Git ของมันมีการเปลี่ยนแปลง
core-system-the-worktree-registration-is-ambiguous-or = การลงทะเบียน worktree กำกวมหรือถูกเปลี่ยนเส้นทาง
core-system-gits-registration-for-this-folder-could = ไม่พบการลงทะเบียนของ Git สำหรับโฟลเดอร์นี้
core-system-the-worktree-was-reconnected-or-locked = worktree ถูกเชื่อมต่อใหม่หรือถูกล็อก รีเฟรชและลองอีกครั้ง
core-system-runtime-directory-not-private = ไดเรกทอรีเวลาทำงาน { $path } จำเป็นต้องเป็นของผู้ใช้ปัจจุบัน และมีสิทธิ์ 0700
core-system-storage-directory-changed = ไดเรกทอรีเก็บข้อมูล { $path } ถูกเปลี่ยนแปลง โปรดเริ่ม GitCraft ใหม่ก่อนที่จะบันทึกไปยังมัน
core-system-storage-entry-not-file = รายการเก็บข้อมูล { $path } ไม่ใช่แฟ้มปกติ
core-system-storage-entry-not-owned = รายการเก็บข้อมูล { $path } จำเป็นต้องเป็นของผู้ใช้ปัจจุบัน และไม่สามารถเขียนได้โดยผู้ใช้อื่นๆ
core-system-storage-record-invalid = เมทาดาต้าการจัดเก็บที่ { $path } ไม่ถูกต้องหรือไม่เข้ากัน ให้กู้คืนก่อนดำเนินการต่อ
core-system-storage-lock-not-owned = ล็อคพื้นที่เก็บข้อมูล { $path } ต้องเป็นของผู้ใช้ปัจจุบัน
core-system-storage-directory-not-owned = ไดเรกทอรีเก็บข้อมูล { $path } จำเป็นต้องเป็นของผู้ใช้ปัจจุบัน
core-system-migration-conflict = การย้ายข้อมูลที่บันทึกไว้ที่ { $path } ขัดแย้งกับโปรไฟล์นี้ กู้คืนตำแหน่งเดิมหรือกู้คืนโปรไฟล์ที่ไม่สมบูรณ์ด้วยตนเอง
core-system-migration-no-readable-preferences = โปรไฟล์เก่าที่เลือกไม่มีการตั้งค่าที่อ่านได้หรือข้อมูลสำรอง กู้คืนการตั้งค่าก่อนเริ่ม GitCraft
core-system-sample-path-not-utf8 = โฟลเดอร์ข้อมูล { $path } มีอักขระที่ GitCraft ไม่สามารถส่งไปยัง Git ได้ ดังนั้น โปรเจกต์ตัวอย่างจึงไม่สามารถสร้างได้ที่นี่
core-system-formatter-executable = เลือกตัวจัดรูปแบบที่เรียกใช้งานโดยใช้พาธสัมบูรณ์
core-system-formatter-input-limit = ตัวจัดรูปแบบภายนอกรองรับไฟล์สูงสุด 1 MiB
core-system-formatter-failed = ตัวจัดรูปแบบภายนอกล้มเหลว { $error }
core-system-formatter-invalid = ตัวจัดรูปแบบส่งคืนข้อความ UTF-8 ว่างหรือใช้ไม่ได้
core-system-formatter-output-limit = ตัวจัดรูปแบบเกินขีดจำกัดผลลัพธ์
core-system-duplicate-job = ปฏิบัติการ Git นี้กำลังทำงานอยู่แล้ว
