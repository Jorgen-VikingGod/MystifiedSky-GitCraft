diff-unstaged = ยังไม่ได้เตรียม
diff-staged = เตรียมแล้ว
diff-working-folder = โฟลเดอร์ที่ใช้ทำงาน
diff-copy-previous-path = คัดลอกพาธก่อนหน้านี้
diff-previous-path = พาธก่อนหน้า
diff-copy-current-path = คัดลอกพาธปัจจุบัน
diff-current-path = พาธปัจจุบัน
diff-size-gib = { $size } GiB
diff-size-mib = { $size } MiB
diff-size-kib = { $size } KiB
diff-size-bytes = { $count } ไบต์
diff-cached-locally = แคชไว้ในเครื่อง
diff-download-required = ดาวน์โหลดที่จำเป็น
diff-git-lfs-status-unavailable = ไม่พร้อมใช้งาน Git LFS
diff-git-lfs-object = อ็อบเจกต์ Git LFS
diff-object = อ็อบเจกต์ { $oid }
diff-object-2 = อ็อบเจกต์ { $old } → { $oid }
diff-install-or-enable-git-lfs-to = ติดตั้งหรือเปิดใช้ Git LFS เพื่อเรียกคืนวัตถุที่เก็บไว้
diff-the-working-file-contains-a-pointer = แฟ้มที่กำลังทำงานอยู่ มีตัวชี ้ ไปยังตัวอื่น โปรดดาวน์โหลดสิ่งของก่อนที่จะเรียกคืนมัน
diff-gitcraft-could-not-verify-this-pointer = GitCraft ไม่สามารถตรวจสอบตัวชี้นี้กับไฟล์ที่เตรียมไว้และคอมมิตได้ ตรวจสอบเวอร์ชันเหล่านั้นและส่วนขยาย Git LFS ใดๆ
diff-restore-the-working-file-to-replace = เรียกคืนแฟ้มที่ทำงานอยู่ เพื่อแทนที่ตัวชี้นำของมันด้วยเนื้อหาที่เก็บไว้ในแคช
diff-download-this-revisions-object-to-the = ดาวน์โหลดวัตถุของรุ่นนี้ไปยังแคชภายในระบบ
diff-the-object-is-available-in-the = อ็อบเจกต์นี้มีอยู่ในแคชสำหรับ revision นี้
diff-download-object = ดาวน์โหลดวัตถุ
diff-restore-working-file = เรียกคืนแฟ้มที่ทำงานอยู่
diff-reveal-working-file = แสดงแฟ้มที่กำลังทำงาน
diff-file-exceeds-the-preview-limit = แฟ้มเกินขอบเขตการแสดงตัวอย่าง { $limit } ตัว
diff-binary-file = ไฟล์ไบนารี
diff-after = หลังจาก
diff-before = ก่อน
diff-load-preview-up-to-20-mib = โหลดตัวอย่าง (สูงสุด 20 MiB)
diff-the-file-no-longer-matches-the = แฟ้มไม่ตรงกับตัวอย่างการเข้ารหัสอีกต่อไป โปรดตรวจสอบรูปแบบอีกครั้งก่อนที่จะบันทึก
diff-encoding = การเข้ารหัส
diff-keep-current-encoding = เก็บการเข้ารหัสปัจจุบันไว้
diff-utf-8-with-bom = UTF-8 พร้อม BOM
diff-line-endings = การสิ้นสุดบรรทัด
diff-keep-normal-save-behavior = คงพฤติกรรมการบันทึกปกติ
diff-convert-all-to-lf = เปลี่ยนทั้งหมดเป็น LF
diff-convert-all-to-crlf = เปลี่ยนทั้งหมดเป็น CRLF

diff-only-the-line-endings-changed =
    มีเพียงการขึ้นบรรทัดใหม่เท่านั้นที่เปลี่ยนแปลง แต่ละบรรทัดแสดงเป็นเหมือนเดิม
    { $old ->
        [crlf] CRLF
        [lf] LF
       *[mixed] CRLF และ LF ผสมกัน
    } → { $new ->
        [crlf] CRLF
        [lf] LF
       *[mixed] CRLF และ LF ผสมกัน
    }

diff-preview = แสดงตัวอย่าง
diff-review-file-format = รูปแบบแฟ้มตรวจสอบ
diff-file-format-preview-unavailable = ไม่สามารถดูตัวอย่างรูปแบบไฟล์ได้

diff-file-format-summary =
    { $file }

    ตัวถอดรหัสคลังโค้ด · { $decoder }
    บรรทัดของ editor ใหม่ · { $editor_endings }

    บนดิสก์
    { $original_encoding } · { $original_lines } · { $original_bytes ->
       *[other] { $original_bytes } ไบต์
    }

    หลังบันทึก
    { $output_encoding } · { $output_lines } · { $output_bytes ->
       *[other] { $output_bytes } ไบต์
    }

diff-preview-file-format = รูปแบบแฟ้มตัวอย่าง
diff-save-reviewed-format = บันทึกรูปแบบที่ตรวจสอบแล้ว
diff-the-editor-changed-review-the-file = editor มีการเปลี่ยนแปลง ตรวจสอบรูปแบบไฟล์อีกครั้ง
diff-saved = บันทึก { $name }
diff-save-this-file-as-utf-8 = บันทึกไฟล์นี้เป็น UTF-8?
diff-the-current-encoding-cannot-represent-every = การเข้ารหัสปัจจุบันไม่สามารถแสดงอักขระทุกตัวอักษรได้ ไฟล์ต้นฉบับไม่เปลี่ยนแปลง ต้องการแปลงไฟล์นี้เป็น UTF-8 พร้อม byte-order mark เพื่อรักษาข้อความของคุณหรือไม่?
diff-save-as-utf-8 = บันทึกเป็น UTF-8
diff-some-bytes-could-not-be-decoded = ไม่สามารถถอดรหัสบางไบต์ได้ โปรดเลือกการเข้ารหัสของแหล่งเก็บข้อมูลที่ถูกต้องก่อนที่จะแก้ไข
diff-back-to-commit-details-esc = กลับไปที่รายละเอียดคอมมิต (Esc)
diff-back-to-comparison-esc = กลับไปยังการเปรียบเทียบ (Esc)
diff-back-to-working-changes-esc = กลับไปที่การเปลี่ยนแปลงที่กำลังทำงานอยู่ (Esc)
diff-unstage-file = ยกเลิกการเตรียมไฟล์
diff-stage-file = เตรียมไฟล์
diff-binary = ไบนารี
diff-previous-change = เปลี่ยนแปลงก่อนหน้านี้
diff-next-change = เปลี่ยนแปลงถัดไป
diff-previous-change-shortcut = เปลี่ยนแปลงก่อนหน้านี้ ({ $shortcut })
diff-next-change-shortcut = เปลี่ยนแปลงถัดไป ({ $shortcut })
diff-diff-view = มุมมอง Diff
diff-file-view = มุมมองแฟ้ม
diff-hunk-view = มุมมอง Hunk
diff-inline-view = มุมมองภายในบรรทัด
diff-split-view = แยกมุมมอง
diff-diff-display-settings = ตั้งค่าการแสดงผลแตกต่าง
diff-display = แสดงผล
diff-word-wrap = การตัดคำ
diff-moved-to-line = ย้ายไปที่บรรทัดที่ { $line }
diff-moved-from-line = ถูกย้ายจากบรรทัดที่ { $line }
diff-collapse-unchanged-lines = ปิดบรรทัดที่ยังไม่ได้เปลี่ยนแปลง
diff-show-hidden-unchanged-lines = แสดง { $count } บรรทัดที่ยังไม่ได้เปลี่ยนแปลง
diff-diff-options = ตัวเลือก Diff
diff-whitespace = ช่องว่าง
diff-show-all-whitespace-changes = แสดงการเปลี่ยนแปลงช่องว่างทั้งหมด
diff-ignore-whitespace-at-line-ends = ไม่สนใจช่องว่างที่ปลายบรรทัด
diff-ignore-changes-in-indentation-and-spacing = ละเว้นการเปลี่ยนแปลงการเยื้องและการเว้นวรรค
diff-ignore-all-whitespace = ละเลยช่องว่างทั้งหมด
diff-line-matching = การจับคู่บรรทัด
diff-algorithm-git-default = ค่าปริยายของ Git
diff-algorithm-myers = ไมเออร์ส
diff-algorithm-minimal = น้อยที่สุด
diff-algorithm-patience = Patience
diff-algorithm-histogram = ฮิสโตแกรม
diff-context-lines = บรรทัดบริบท
diff-reset-diff-options = ตัวเลือกการรีเซ็ต Diff
diff-preview-the-markdown = แสดงตัวอย่าง Markdown
diff-show-the-markdown-code = แสดงรหัส Markdown
diff-find-in-file = ค้นหาในแฟ้ม
diff-lfs-locked-by-you = LFS ถูกล็อคโดยคุณ
diff-another-user = ผู้ใช้รายอื่น
diff-lfs-locked-by = LFS ถูกล็อคโดย { $owner }
diff-could-not-verify-lfs-lock = ไม่สามารถตรวจสอบการล็อค LFS ได้
diff-checking-lfs-lock = กำลังตรวจสอบการล็อค LFS…
diff-lfs-read-only = อ่านได้เฉพาะ LFS
diff-lock-file = ล็อคแฟ้ม
diff-edit-in-working-directory = แก้ไขในไดเรกทอรีทำงาน
diff-edit-this-file = แก้ไขแฟ้มนี้
diff-edit-the-working-folder-copy-of = แก้ไขสำเนาโฟลเดอร์ทำงานของแฟ้มนี้
diff-save-changes = บันทึกการเปลี่ยนแปลง
diff-save-ctrl-s = บันทึก (Ctrl+S)
diff-cancel = ยกเลิก
diff-review-format = รูปแบบการตรวจสอบ…
diff-blame = บลาเม
diff-history = ประวัติ
diff-open-the-current-file-in-your = เปิดแฟ้มปัจจุบันในเครื่องมือแก้ไขที่คุณปรับแต่งไว้
diff-open-working-copy = เปิดสำเนาที่ใช้ทำงาน
diff-this-file-does-not-exist-in = ยังไม่มีการจัดเก็บแฟ้มนี้ในไดเรกทอรีที่ใช้ทำงาน
diff-loading = กำลังโหลด…
diff-this-diff-exceeded-the-hunk-limit = ข้อมูล diff เกินขอบเขตการแสดงผล แสดงการเปรียบเทียบเต็มที่ด้วยการกระทำระดับแฟ้ม
diff-find-in-modified = ค้นหาในที่แก้ไข
diff-find-in-original = ค้นหาในต้นฉบับ
diff-comparing = กำลังเปรียบเทียบ…
diff-loading-diff = กำลังโหลด diff…
diff-no-text-changes-to-show = ไม่มีข้อความที่เปลี่ยนแปลงที่จะแสดง
diff-show-unchanged-lines-above = แสดงบรรทัดที่ยังไม่ได้เปลี่ยนแปลง { $count } บรรทัด ด้านบน
diff-show-unchanged-lines-below = แสดงบรรทัดที่ยังไม่ได้เปลี่ยนอีก { $count } บรรทัด
diff-stage-hunk = เตรียมส่วน (Stage Hunk)
diff-stage-lines = เตรียม { $count } บรรทัด
diff-discard-hunk = ทิ้ง Hunk
diff-discard-lines = ลบ { $count } บรรทัด
diff-stash-hunk = เก็บชั่วคราวส่วน (Stash Hunk)
diff-stash-selected-lines = เก็บชั่วคราวบรรทัดที่เลือก
diff-unstage-hunk = ยกเลิกการเตรียมส่วน (Unstage Hunk)
diff-unstage-lines = ยกเลิกการเตรียม { $count } บรรทัด
diff-stash-lines = เก็บชั่วคราว { $count } บรรทัด
diff-select-all-changes-in-hunk = เลือกการเปลี่ยนแปลงทั้งหมดในส่วนใหญ่
diff-clear-line-selection = ล้างการเลือกบรรทัด
diff-copy-lines = คัดลอก { $count } บรรทัด
diff-copy-hunk = คัดลอกส่วน
diff-revert-hunk-in-working-tree = ย้อนกลับส่วนใน Working Tree
diff-revert-lines-in-working-tree = กลับค่า { $count } บรรทัดในต้นไม้ที่ทำงานอยู่
diff-apply-the-inverse-of-this-hunk = ใช้การเปลี่ยนแปลงตรงกันข้ามนี้กับ working directory ของคุณ
diff-discard-lines-confirm = ลบ { $count } บรรทัด?
diff-discard-this-hunk = ลบส่วนนี้?
diff-discard = ละทิ้งการเปลี่ยนแปลง
diff-these-changes-are-removed-from-the = การเปลี่ยนแปลงเหล่านี้จะถูกลบออกจากโฟลเดอร์ทำงาน คุณกู้คืนได้ด้วยคำสั่ง «{ app-undo }»

diff-fold-line =
    { $action ->
        [unfold] ขยายบรรทัด { $line }
       *[fold] พับบรรทัด { $line }
    }

diff-go-to-sticky-line = ไปที่บรรทัดที่ { $line }
diff-fold-all = พับทั้งหมด
diff-unfold-all = กางทั้งหมด
diff-side-by-side = ข้างๆกัน
diff-swipe = แบบเลื่อน
diff-onion-skin = ออนเนียนสกิน
diff-difference = ความแตกต่าง
diff-image-view = รูปภาพ
diff-swipe-position = ตำแหน่งตัวเลื่อน
diff-swipe-how-to = ลากเพื่อย้ายเส้นแบ่ง กด Shift ค้างไว้แล้วลากเพื่อเลื่อนดู หรือโฟกัสที่เส้นแบ่งแล้วใช้ปุ่มลูกศร
diff-needs-both-versions = ต้องมีทั้งสองเวอร์ชัน
diff-fit = พอดี
diff-actual-size = ขนาดจริง
diff-show-one-image-pixel-per-screen = แสดงภาพหนึ่งพิกเซลต่อพิกเซลอักษรบนจอภาพ
diff-linked-zoom = ซูมลิงก์
diff-after-opacity = หลังจากความไม่โปร่งใส
diff-drag-to-pan-both-images = ลากเพื่อปรับขนาดภาพทั้งสองภาพ
diff-drag-to-pan = ลากเพื่อเลื่อน
diff-image-sensitivity = ความไว
diff-image-sensitivity-tip = พิกเซลต้องต่างกันเท่าใดจึงนับว่าเปลี่ยนแปลง ค่ายิ่งต่ำยิ่งเข้มงวด
diff-comparing-images = กำลังเปรียบเทียบรูปภาพ…
diff-image-pixels-changed = มีการเปลี่ยนแปลง { $count } พิกเซล ({ $percent } %)
diff-images-identical = รูปภาพทั้งสองเหมือนกัน
diff-image-different-sizes = รูปภาพมีขนาดไม่เท่ากัน ส่วนที่อยู่นอกบริเวณที่ซ้อนทับกันจะนับว่าเปลี่ยนแปลง
diff-image-compared-reduced = เปรียบเทียบด้วยขนาดที่เล็กลง
diff-could-not-compare-images = ไม่สามารถเปรียบเทียบรูปภาพเหล่านี้ได้: { $error }
diff-image-too-large = { $width } × { $height } พิกเซลใหญ่เกินกว่าจะแสดงผลได้
diff-no-image = ไม่มีรูปภาพ
diff-loading-image = กำลังโหลดภาพ…
diff-could-not-preview-this-image = ไม่สามารถแสดงตัวอย่างภาพนี้ได้
diff-json-syntax-error = ไวยากรณ์ JSON ผิดพลาด { $error }
diff-synchronize-scrolling = ซิงค์การเลื่อน
diff-resize-comparison-panes = ปรับขนาดแถบเปรียบเทียบ
diff-original = ต้นฉบับ
diff-modified = แก้ไขแล้ว
diff-cursor-undo = ยกเลิกเคอร์เซอร์
diff-cursor-redo = ทำซ้ำเคอร์เซอร์
diff-copy-with-syntax-highlighting = คัดลอกพร้อมการเน้นไวยากรณ์
diff-previous = ก่อนหน้า
diff-previous-match-shift-enter = ข้อความที่ตรงกันก่อนหน้านี้ (Shift+Enter)
diff-next = ต่อไป
diff-next-match-enter = ข้อความที่ตรงกับข้อความถัดไป (Enter)
diff-match-case = ตรงตามตัวพิมพ์
diff-word = คำ
diff-match-whole-word = ตรงตามคำ
diff-use-regular-expression = ใช้ regular expression
diff-invalid-regular-expression = regular expression ไม่ถูกต้อง
diff-no-matches = ไม่พบการจับคู่
diff-close-find = ปิดการค้นหา
diff-go-to-line-hint = บรรทัด (1- { $lines }) หรือบรรทัด:คอลัมน์
diff-enter-a-line-from-1-to = พิมพ์บรรทัดตั้งแต่ 1 ถึง { $lines }
diff-close-go-to-line = ปิด ไปยังบรรทัด
diff-open-a-text-file-to-go-to = เปิดแฟ้มข้อความเพื่อไปยังบรรทัด
diff-replace = แทนที่
diff-show-replacement-controls = แสดงตัวควบคุมการแทนที่
diff-replace-with = แทนที่ด้วย
diff-replace-match = แทนที่ที่ตรงกัน
diff-replace-all = แทนที่ทั้งหมด
diff-the-result-would-be-larger-than = ผลลัพธ์จะใหญ่กว่า 8 MiB ดังนั้นจึงไม่มีอะไรถูกแทนที่
diff-copy = คัดลอก
diff-select-all = เลือกทั้งหมด
diff-diff-overview = ภาพรวม diff
diff-minimap = แผนที่ย่อ
diff-minimap-status = ด้านซ้าย เครื่องหมายสีเขียวคือการเพิ่ม การทำเครื่องหมายสีน้ำเงินคือการแก้ไข และเครื่องหมายสีแดงคือการลบ เลนสองช่องทางทางขวาแสดงการเปลี่ยนแปลงที่เตรียมไว้ก่อน และการเปลี่ยนแปลงที่ยังไม่ได้เตรียมไว้เป็นลำดับที่สอง
diff-gutter-staged = การเปลี่ยนแปลงที่เตรียมไว้ คลิกขวาเพื่อยกเลิกการเตรียม hunk นั้น
diff-gutter-unstaged = การเปลี่ยนแปลงที่ยังไม่ได้เตรียม คลิกขวาเพื่อดำเนินการกับ hunk
diff-gutter-hunk = บล็อก { $number }
diff-more-unicode-characters-in-this-file = เพิ่มอักขระยูนิโคดในแฟ้มนี้ แสดงตัวอักษรที่ตรงกับ 1,000 ตัวแรก
diff-invisible-unicode-character-u = อักษรยูนิโคดรอยด์ที่มองไม่เห็น U+{ $code }
diff-unicode-character-u-resembles = อักขระยูนิโคดร U+{ $code } คล้ายกับ { $other }
diff-unicode-character-u-resembles-u = อักขระ Unicode U+{ $code } คล้ายกับ U+{ $other }
diff-outline = โครงร่าง
diff-filter-symbols = กรองคำประกาศและหัวข้อ
diff-outline-empty = ไม่พบคำประกาศหรือหัวข้อที่ตรงกัน
diff-outline-limit = แสดงผลการค้นหาจาก { $count } รายการแรก
diff-outline-entry = { $line }  { $label }
diff-search-every-line = ทุกบรรทัด
diff-search-deletions = บรรทัดที่ลบ
diff-search-additions = บรรทัดที่เพิ่ม
diff-search-context = บรรทัดที่ยังไม่ได้เปลี่ยนแปลง
diff-inline-blame = Blame แบบอินไลน์
diff-inline-blame-paused = การ blame แบบอินไลน์จะถูกระงับในขณะที่ไฟล์นี้มีการแก้ไขที่ยังไม่ได้บันทึก
diff-inline-blame-stale = คำว่า Blame ไม่ได้ตรงกับแฟ้มนี้อีกต่อไป โปรดปรับปรุงข้อมูล diff เพื่อลองใหม่อีกครั้ง
diff-json-compare = เปรียบเทียบค่า JSON
diff-json-invalid = เวอร์ชันทั้งสองต้องมี JSON ที่ถูกต้อง ใช้ diff ข้อความเพื่อตรวจสอบการเปลี่ยนแปลงเหล่านี้
diff-json-same = ค่า JSON ที่วิเคราะห์แล้ว ตรงกัน ตรวจสอบข้อความ diff ว่ามีกุญแจซ้ำกันหรือไม่ และความแตกต่างของความแม่นยำของตัวเลข
diff-json-shortened = ... เปิด diff ข้อความเพื่อตรวจสอบการเปลี่ยนแปลงที่เหลือ

diff-json-result =
    พาธแต่ละพาธจะแสดงค่าก่อนหน้า (-) และค่าใหม่ (+) ค่าของแถวจะใช้ค่าตำแหน่ง ค่าของกุญแจสำเนาจะใช้ค่าสุดท้าย

    { $changes }

diff-external-update = ไฟล์ที่เปลี่ยนแปลงนอก GitCraft หรือไม่สามารถตรวจสอบได้ ตรวจสอบเวอร์ชันดิสก์ก่อนบันทึก
diff-copy-unsaved = คัดลอกข้อความที่ยังไม่ได้บันทึก
diff-reload-working = เรียกใหม่จากแผ่น
diff-format-buffer = รูปแบบด้วยเครื่องมือภายนอก
diff-formatter-error = การฟอร์แมตล้มเหลว
diff-formatter-unchanged = ตัวจัดรูปแบบคืนค่าข้อความเดียวกัน
diff-formatter-title = แสดงตัวอย่างข้อความที่ถูกจัดรูปแบบ
diff-formatter-review = ตรวจสอบข้อความที่ถูกจัดรูปแบบไว้ การปรับใช้มันจะเปลี่ยนแปลงร่าง โปรดบันทึกแยกกันเพื่อเขียนแฟ้ม
diff-formatter-apply = ใช้กับฉบับร่าง
diff-formatter-final-newline = มีขึ้นบรรทัดใหม่สุดท้าย
diff-formatter-no-final-newline = ไม่มีขึ้นบรรทัดใหม่สุดท้าย
diff-formatter-endings = LF × { $lf }, CRLF × { $crlf }, { $final_break }
diff-formatter-endings-before = จำนวนบรรทัดที่จบลงในปัจจุบัน: { $details }
diff-formatter-endings-after = จำนวนบรรทัดที่จบด้วยรูปแบบ: { $details }
diff-ignore-blank-lines = ไม่สนใจการเปลี่ยนแปลงบรรทัดว่าง
diff-character-marks = เน้นอักขระที่เปลี่ยนแปลงภายในคำ
diff-recovery-found = GitCraft พบแฟ้มร่างที่ยังไม่ได้บันทึกไว้สำหรับแฟ้มนี้ การเรียกคืนมันจะทำให้แฟ้มบนดิสก์ไม่ถูกเปลี่ยนแปลง
diff-recovery-restore = กู้คืนฉบับร่าง
diff-recovery-remove = ลบฉบับร่างที่บันทึกไว้
diff-recovery-unavailable = ไม่สามารถใช้ draft backup ได้ อาจมีหน้าต่างอื่นกำลังแก้ไขไฟล์นี้ หรือการสำรองข้อมูลไม่สามารถเขียนได้
diff-recovery-conflict = แฟ้มบนดิสก์ถูกเปลี่ยนแปลง โปรดคัดลอกข้อความด้านล่างก่อนปิดร่างนี้ GitCraft จะเก็บรุ่นบนดิสค์ไว้
diff-recovery-loading = กำลังตรวจสอบว่ามีร่างที่ยังไม่ได้บันทึกอยู่หรือไม่…
diff-recovery-cleanup = GitCraft ไม่สามารถลบแฟ้มสำรองข้อมูลได้ โปรดเปิดแฟ้มใหม่เพื่อตรวจสอบร่างที่บันทึกไว้ หรือลองลบมันอีกครั้ง
diff-recovery-retry = ลองสำรองฉบับร่าง
diff-structure-title = โครงสร้างเปลี่ยนไปในปี { $file }
diff-structure-limit = เปรียบเทียบไฟล์ได้สูงสุด 1 MiB ต่อเวอร์ชัน
diff-compare-toml = เปรียบเทียบค่า TOML
diff-compare-json-lines = เปรียบเทียบบรรทัด JSON
diff-compare-blocks = เปรียบเทียบการประกาศ
diff-json-lines-invalid = ทุกบรรทัดในทั้งสองแฟ้มต้องมีค่า JSON หนึ่งตัว

diff-json-lines-result =
    เลขพาธตัวแรกคือดัชนีของบันทึก เริ่มที่ศูนย์ ค่าก่อนหน้านี้ใช้ค่า - และค่าใหม่ใช้ค่า + กุญแจสำเนาใช้ค่าสุดท้าย

    { $changes }

diff-toml-limit = มีรายการ TOML มากเกินไป หรือพาธของมันยาวเกินไป ใช้ diff ข้อความแทน
diff-toml-invalid = ทั้งสองเวอร์ชันต้องมี TOML ที่ใช้ได้
diff-toml-same = ค่า TOML ที่วิเคราะห์แล้ว ตรงกัน คำอธิบายและลำดับกุญแจจะถูกละเลย

diff-toml-result =
    พาธแต่ละเส้นแสดงค่าก่อนหน้า (-) และค่าใหม่ (+) ดัชนีของแถวเริ่มต้นที่ศูนย์

    { $changes }

diff-structure-source-limit = เปรียบเทียบได้สูงสุด 20000 บรรทัดต่อเวอร์ชัน โดยมีขนาดไม่เกิน 2000 ไบต์ต่อบรรทัด
diff-structure-no-blocks = ไม่มีบล็อกที่มีชื่อถูกรับรู้ ตรวจสอบข้อความ diff
diff-structure-order = ลำดับของคำประกาศมีการเปลี่ยนแปลง
diff-structure-other = ข้อความหรือรูปแบบภายนอกบล็อกที่รู้จักได้ถูกเปลี่ยนแปลง
diff-structure-same-blocks = การแจ้งเตือนที่ถูกรับรู้จะตรงกัน ตรวจสอบข้อความ diff สำหรับรายละเอียด

diff-structure-blocks =
    ช่วงบรรทัดก่อนหน้า (-) และบรรทัดใหม่ (+) สำหรับการประกาศที่เปลี่ยนแปลง สรุปนี้จะจดจำบล็อกที่มีวงเล็บเปิดบนบรรทัดประกาศ เปรียบเทียบข้อความ รวมถึงการจัดรูปแบบ

    { $changes }

diff-hunk-only-line-endings =
    มีเพียงอักขระสิ้นสุดบรรทัดที่เปลี่ยนไป
    { $old ->
        [crlf] CRLF
        [lf] LF
       *[mixed] CRLF และ LF ผสมกัน
    } → { $new ->
        [crlf] CRLF
        [lf] LF
       *[mixed] CRLF และ LF ผสมกัน
    }
