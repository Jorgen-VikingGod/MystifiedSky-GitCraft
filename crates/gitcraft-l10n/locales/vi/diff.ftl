diff-unstaged = Chưa chọn để commit
diff-staged = Đã chọn để commit
diff-working-folder = Thư mục làm việc
diff-copy-previous-path = Sao chép đường dẫn trước
diff-previous-path = Đường dẫn trước
diff-copy-current-path = Sao chép đường dẫn hiện tại
diff-current-path = Đường dẫn hiện tại
diff-size-gib = { $size } GiB
diff-size-mib = { $size } MiB
diff-size-kib = { $size } KiB
diff-size-bytes = { $count } byte
diff-cached-locally = Đã lưu tạm cục bộ
diff-download-required = Tải về bắt buộc
diff-git-lfs-status-unavailable = Trạng thái Git LFS không khả dụng
diff-git-lfs-object = Đối tượng Git LFS
diff-object = Đối tượng { $oid }
diff-object-2 = Đối tượng { $old } → { $oid }
diff-install-or-enable-git-lfs-to = Cài đặt hoặc bật Git LFS để phục hồi đối tượng lưu trữ.
diff-the-working-file-contains-a-pointer = Tập tin đang làm chứa một con trỏ. Tải về đối tượng trước khi khôi phục nó.
diff-gitcraft-could-not-verify-this-pointer = GitCraft không thể xác minh con trỏ này với tệp đã chọn để commit và đã commit. Kiểm tra các phiên bản đó và bất kỳ tiện ích mở rộng Git LFS nào.
diff-restore-the-working-file-to-replace = Phục hồi tập tin đang làm để thay thế con trỏ của nó với nội dung đã lưu trữ tạm.
diff-download-this-revisions-object-to-the = Tải về đối tượng của phiên bản này vào bộ nhớ tạm cục bộ.
diff-the-object-is-available-in-the = Đối tượng có sẵn trong bộ nhớ tạm cho phiên bản này.
diff-download-object = Tải về đối tượng
diff-restore-working-file = Khôi phục tệp làm việc
diff-reveal-working-file = Tập tin làm việc
diff-file-exceeds-the-preview-limit = Tập tin vượt quá giới hạn xem thử { $limit }
diff-binary-file = Tập tin nhị phân
diff-after = Sau
diff-before = Trước
diff-load-preview-up-to-20-mib = Tải xem thử (đến 20 MiB)
diff-the-file-no-longer-matches-the = Tập tin không còn phù hợp với xem thử mã hóa. Hãy xem lại định dạng trước khi lưu.
diff-encoding = Mã hóa
diff-keep-current-encoding = Giữ mã hóa hiện tại
diff-utf-8-with-bom = UTF-8 với BOM
diff-line-endings = Kết thúc dòng
diff-keep-normal-save-behavior = Giữ hành vi lưu bình thường
diff-convert-all-to-lf = Chuyển đổi tất cả thành LF
diff-convert-all-to-crlf = Chuyển đổi tất cả thành CRLF

diff-only-the-line-endings-changed =
    Chỉ có ký tự xuống dòng thay đổi. Mỗi dòng được hiển thị là không thay đổi.
    { $old ->
        [crlf] CRLF
        [lf] LF
       *[mixed] Trộn CRLF và LF
    } → { $new ->
        [crlf] CRLF
        [lf] LF
       *[mixed] Trộn CRLF và LF
    }

diff-preview = Xem thử
diff-review-file-format = Định dạng tập tin xem lại
diff-file-format-preview-unavailable = Không có bản xem trước định dạng tệp

diff-file-format-summary =
    { $file }

    Bộ giải mã kho mã · { $decoder }
    Dòng trình soạn thảo mới · { $editor_endings }

    Trên đĩa
    { $original_encoding } · { $original_lines } · { $original_bytes ->
       *[other] { $original_bytes } bytes
    }

    Sau khi lưu
    { $output_encoding } · { $output_lines } · { $output_bytes ->
       *[other] { $output_bytes } bytes
    }

diff-preview-file-format = Định dạng xem thử tập tin
diff-save-reviewed-format = Lưu định dạng xem xét
diff-the-editor-changed-review-the-file = Bộ biên tập đã thay đổi. Xem lại định dạng tập tin.
diff-saved = Đã lưu { $name }
diff-save-this-file-as-utf-8 = Lưu tệp này dưới dạng UTF-8?
diff-the-current-encoding-cannot-represent-every = Mã hóa hiện tại không thể biểu diễn mọi ký tự. Tệp gốc không thay đổi. Chuyển đổi tệp này sang UTF-8 với dấu byte-order để bảo toàn văn bản của bạn?
diff-save-as-utf-8 = Lưu dưới dạng UTF-8
diff-some-bytes-could-not-be-decoded = Không thể giải mã một số byte. Hãy chọn mã hóa kho đúng trước khi sửa.
diff-back-to-commit-details-esc = Quay lại chi tiết Commit (Esc)
diff-back-to-comparison-esc = Quay lại so sánh (Esc)
diff-back-to-working-changes-esc = Quay lại các thay đổi đang làm việc (Esc)
diff-unstage-file = Bỏ chọn tệp
diff-stage-file = Chọn tệp để commit
diff-binary = Nhị phân
diff-previous-change = Thay đổi trước
diff-next-change = Thay đổi tiếp theo
diff-previous-change-shortcut = Thay đổi trước ({ $shortcut })
diff-next-change-shortcut = Thay đổi tiếp theo ({ $shortcut })
diff-diff-view = Xem Diff
diff-file-view = Xem tập tin
diff-hunk-view = Xem Hunk
diff-inline-view = Xem dòng
diff-split-view = Xem chia đôi
diff-diff-display-settings = Thiết lập hiển thị Diff
diff-display = Hiển thị
diff-word-wrap = Ngắt dòng từ
diff-moved-to-line = Đi tới dòng { $line }
diff-moved-from-line = Đi từ dòng { $line }
diff-collapse-unchanged-lines = Thu nhỏ các dòng chưa thay đổi
diff-show-hidden-unchanged-lines = Hiện { $count } dòng chưa thay đổi
diff-diff-options = Tùy chọn Diff
diff-whitespace = Khoảng trắng
diff-show-all-whitespace-changes = Hiện tất cả các thay đổi khoảng trống
diff-ignore-whitespace-at-line-ends = Bỏ qua khoảng trống ở cuối dòng
diff-ignore-changes-in-indentation-and-spacing = Bỏ qua thay đổi về lỗ và khoảng cách
diff-ignore-all-whitespace = Bỏ qua tất cả các khoảng trống
diff-line-matching = Khớp dòng
diff-algorithm-git-default = Mặc định Git
diff-algorithm-myers = Myers.
diff-algorithm-minimal = Tối thiểu
diff-algorithm-patience = Kiên nhẫn.
diff-algorithm-histogram = Biểu đồ
diff-context-lines = Các dòng ngữ cảnh
diff-reset-diff-options = Đặt lại tùy chọn Diff
diff-preview-the-markdown = Xem thử Markdown
diff-show-the-markdown-code = Hiện mã Markdown
diff-find-in-file = Tìm trong tập tin
diff-lfs-locked-by-you = LFS bị khóa bởi anh
diff-another-user = người dùng khác
diff-lfs-locked-by = LFS bị khóa bởi { $owner }
diff-could-not-verify-lfs-lock = Không thể xác nhận khóa LFS
diff-checking-lfs-lock = Đang kiểm tra khóa LFS…
diff-lfs-read-only = Chỉ đọc LFS
diff-lock-file = Khoá tập tin
diff-edit-in-working-directory = Sửa trong thư mục làm việc
diff-edit-this-file = Sửa tập tin này
diff-edit-the-working-folder-copy-of = Sửa bản sao thư mục làm việc của tập tin này
diff-save-changes = Lưu thay đổi
diff-save-ctrl-s = Lưu (Ctrl+S)
diff-cancel = Hủy
diff-review-format = Định dạng xem xét…
diff-blame = Blame
diff-history = Lịch sử
diff-open-the-current-file-in-your = Mở tập tin hiện tại trong trình biên tập cấu hình của bạn
diff-open-working-copy = Mở bản sao làm việc
diff-this-file-does-not-exist-in = Tập tin này không tồn tại trong thư mục làm việc.
diff-loading = Đang tải…
diff-this-diff-exceeded-the-hunk-limit = Diff này vượt quá giới hạn hunk. Hiển thị so sánh đầy đủ với các hành động cấp độ tệp.
diff-find-in-modified = Tìm trong Đã sửa đổi
diff-find-in-original = Tìm trong Bản gốc
diff-comparing = So sánh…
diff-loading-diff = Đang tải diff…
diff-no-text-changes-to-show = Không có thay đổi văn bản nào để hiển thị.
diff-show-unchanged-lines-above = Hiện { $count } dòng không thay đổi ở trên
diff-show-unchanged-lines-below = Hiện { $count } dòng không thay đổi
diff-stage-hunk = Đưa vào staging
diff-stage-lines = Stage { $count } Dòng
diff-discard-hunk = Loại bỏ Hunk
diff-discard-lines = Bỏ { $count } dòng
diff-stash-hunk = Cất tạm hunk
diff-stash-selected-lines = Stash các Dòng đã chọn
diff-unstage-hunk = Bỏ staging hunk
diff-unstage-lines = Unstage { $count } Dòng
diff-stash-lines = Stash { $count } Dòng
diff-select-all-changes-in-hunk = Chọn tất cả các thay đổi trong phần
diff-clear-line-selection = Xoá sự chọn
diff-copy-lines = Sao chép { $count } dòng
diff-copy-hunk = Sao chép Hunk
diff-revert-hunk-in-working-tree = Hoàn tác Hunk trong Working Tree
diff-revert-lines-in-working-tree = Hoàn tác thay đổi trên { $count } dòng trong cây làm việc
diff-apply-the-inverse-of-this-hunk = Ứng dụng giá trị ngược của phần này vào thư mục làm việc của bạn
diff-discard-lines-confirm = Loại bỏ { $count } dòng?
diff-discard-this-hunk = Loại bỏ hunk này?
diff-discard = Bỏ thay đổi
diff-these-changes-are-removed-from-the = Các thay đổi này bị xóa khỏi thư mục làm việc. Bạn có thể khôi phục bằng lệnh «{ app-undo }».

diff-fold-line =
    { $action ->
        [unfold] Mở ra dòng { $line }.
       *[fold] Xếp hàng { $line }.
    }

diff-go-to-sticky-line = Đi tới dòng { $line }
diff-fold-all = Gấp tất cả
diff-unfold-all = Mở rộng tất cả
diff-side-by-side = Kề cạnh nhau
# A picture comparison that slides the after picture over the before one behind a divider.
diff-swipe = Vuốt
# A picture comparison that fades the after picture over the before one.
diff-onion-skin = Onion skin
# A picture comparison that highlights the pixels the two versions disagree on.
diff-difference = Khác biệt
# The Image pane of a picture change, beside File and Diff.
diff-image-view = Hình ảnh
# What a screen reader calls the swipe divider, and how to move and pan it.
diff-swipe-position = Vị trí vuốt
diff-swipe-how-to = Kéo để di chuyển vạch chia, giữ Shift và kéo để di chuyển khung nhìn, hoặc đặt tiêu điểm vào đó rồi dùng các phím mũi tên.
# Why the Swipe, Onion skin and Difference modes are off when one version of the picture is missing.
diff-needs-both-versions = Cần cả hai phiên bản
diff-fit = Vừa vặn
diff-actual-size = Kích thước thực
diff-show-one-image-pixel-per-screen = Hiện một điểm ảnh trên mỗi điểm ảnh màn hình
diff-linked-zoom = Zoom liên kết
diff-after-opacity = Sau độ mờ
diff-drag-to-pan-both-images = Kéo để xoay cả hai hình ảnh
diff-drag-to-pan = Kéo để di chuyển
# How large a difference per colour channel still counts as unchanged in Difference mode.
diff-image-sensitivity = Độ nhạy
diff-image-sensitivity-tip = Điểm ảnh phải khác nhau đến mức nào mới được tính là đã thay đổi. Giá trị càng thấp càng nghiêm ngặt.
# Shown while the two versions of a picture are compared off the interface thread.
diff-comparing-images = Đang so sánh ảnh…
# How much of the picture changed: $count pixels of $percent per cent.
diff-image-pixels-changed = Đã thay đổi { $count } điểm ảnh ({ $percent } %)
diff-images-identical = Hai hình ảnh giống hệt nhau.
diff-image-different-sizes = Hai hình ảnh có kích thước khác nhau; vùng ngoài phần chồng lên nhau được tính là đã thay đổi.
diff-image-compared-reduced = Đã so sánh ở kích thước thu nhỏ.
diff-could-not-compare-images = Không thể so sánh các hình ảnh này: { $error }
# Shown when a picture's pixels are too many to compare pixel by pixel.
diff-image-too-large = { $width } × { $height } điểm ảnh quá lớn để hiển thị
diff-no-image = Không có hình ảnh
diff-loading-image = Đang tải ảnh…
diff-could-not-preview-this-image = Không thể xem thử hình ảnh này
diff-json-syntax-error = Lỗi cú pháp JSON. { $error }
diff-synchronize-scrolling = Đồng bộ cuộn
diff-resize-comparison-panes = Thay đổi kích thước hộp so sánh
diff-original = Nguyên bản
diff-modified = Đã sửa đổi
diff-cursor-undo = Hoàn tác con trỏ
diff-cursor-redo = Con trỏ làm lại
diff-copy-with-syntax-highlighting = Sao chép với tô sáng cú pháp
diff-previous = Trước
diff-previous-match-shift-enter = Trùng khớp trước (Shift+Enter)
diff-next = Tiếp theo
diff-next-match-enter = Trùng khớp tiếp theo (Enter)
diff-match-case = Khớp chữ hoa chữ thường
diff-word = Từ
diff-match-whole-word = Khớp toàn bộ từ
diff-use-regular-expression = Dùng biểu thức chính quy
diff-invalid-regular-expression = Biểu thức chính quy không hợp lệ
diff-no-matches = Không tìm thấy kết quả
diff-close-find = Đóng tìm
diff-go-to-line-hint = Đường (1–{ $lines }) hoặc đường:cột
diff-enter-a-line-from-1-to = Nhập một dòng từ 1 đến { $lines }
diff-close-go-to-line = Đóng Đi đến dòng
diff-open-a-text-file-to-go-to = Mở tập tin văn bản để đi đến một dòng
diff-replace = Thay thế
diff-show-replacement-controls = Hiện các điều khiển thay thế
diff-replace-with = Thay thế bằng
diff-replace-match = Thay thế Khớp
diff-replace-all = Thay thế tất cả
diff-the-result-would-be-larger-than = Kết quả sẽ lớn hơn 8 MiB, vì vậy không có gì được thay thế.
diff-copy = Sao chép
diff-select-all = Chọn tất cả
diff-diff-overview = Tổng quan Diff
diff-minimap = Bản đồ nhỏ
diff-minimap-status = Bên trái, dấu xanh là thêm mới, dấu xanh dương là chỉnh sửa và dấu đỏ là xóa. Hai làn bên phải hiển thị các thay đổi đã chọn để commit trước và các thay đổi chưa chọn để commit sau.
diff-gutter-staged = Thay đổi đã chọn để commit. Nhấp chuột phải để bỏ chọn hunk này.
diff-gutter-unstaged = Thay đổi chưa chọn để commit. Nhấp chuột phải để thực hiện hành động hunk.
diff-gutter-hunk = Đoạn { $number }
diff-more-unicode-characters-in-this-file = Nhiều ký tự Unicode hơn trong tệp này. Hiển thị 1000 kết quả đầu tiên.
diff-invisible-unicode-character-u = Ký tự vô hình Unicode U+{ $code }
diff-unicode-character-u-resembles = Ký tự Unicode U+{ $code } tương tự { $other }
diff-unicode-character-u-resembles-u = Ký tự Unicode U+{ $code } trông giống U+{ $other }
diff-outline = Dàn ý
diff-filter-symbols = Tuyên bố và tiêu đề bộ lọc
diff-outline-empty = Không có tuyên bố hay tiêu đề khớp.
diff-outline-limit = Hiển thị kết quả từ { $count } mục đầu tiên.
diff-outline-entry = { $line }  { $label }
diff-search-every-line = Tất cả Dòng
diff-search-deletions = Các Dòng đã xóa
diff-search-additions = Các Dòng đã thêm
diff-search-context = Các Dòng không thay đổi
diff-inline-blame = Blame trực tiếp
diff-inline-blame-paused = Blame nội tuyến bị tạm dừng trong khi tệp này có các chỉnh sửa chưa lưu.
diff-inline-blame-stale = Blame không còn khớp với tập tin này nữa. Cập nhật diff để thử lại.
diff-json-compare = So sánh giá trị JSON
diff-json-invalid = Cả hai phiên bản phải chứa JSON hợp lệ. Dùng diff văn bản để xem lại những thay đổi này.
diff-json-same = Các giá trị JSON đã phân tích khớp. Kiểm tra diff văn bản để tìm khóa sao chép và sự khác biệt trong độ chính xác số.
diff-json-shortened = ... Mở diff văn bản để xem các thay đổi còn lại.

diff-json-result =
    Mỗi đường dẫn hiển thị giá trị trước (-) và giá trị mới (+). Bộ xếp dùng vị trí. Chìa khóa sao chép dùng giá trị cuối cùng.

    { $changes }

diff-external-update = Tệp đã thay đổi bên ngoài GitCraft hoặc không thể được xác minh. Kiểm tra phiên bản đĩa trước khi lưu.
diff-copy-unsaved = Sao chép văn bản chưa lưu
diff-reload-working = Tải lại từ Ổ đĩa
diff-format-buffer = Định dạng bằng công cụ bên ngoài
diff-formatter-error = Định dạng thất bại
diff-formatter-unchanged = Trình định dạng trả về cùng văn bản.
diff-formatter-title = Xem thử văn bản định dạng
diff-formatter-review = Xem lại văn bản đã định dạng. Ứng dụng nó thay đổi bản thảo. Lưu riêng để ghi tập tin.
diff-formatter-apply = Ứng dụng lên bản thảo
diff-formatter-final-newline = có ký tự xuống dòng cuối
diff-formatter-no-final-newline = không có ký tự xuống dòng cuối
diff-formatter-endings = LF × { $lf }, CRLF × { $crlf }, { $final_break }
diff-formatter-endings-before = Kết thúc dòng hiện tại: { $details }
diff-formatter-endings-after = Đã định dạng kết thúc dòng: { $details }
diff-ignore-blank-lines = Bỏ qua thay đổi vào các dòng trống
diff-character-marks = Tô sáng các ký tự đã thay đổi trong từ
diff-recovery-found = GitCraft đã tìm thấy một bản thảo chưa lưu cho tập tin này. Phục hồi nó sẽ để tập tin trên đĩa không thay đổi.
diff-recovery-restore = Phục hồi bản thảo
diff-recovery-remove = Xoá bản thảo đã lưu
diff-recovery-unavailable = Bản sao lưu nháp không khả dụng. Một cửa sổ khác có thể đang chỉnh sửa tệp này, hoặc bản sao lưu không được ghi.
diff-recovery-conflict = Tập tin trên đĩa đã thay đổi. Sao chép văn bản dưới đây trước khi đóng bản thảo này. GitCraft sẽ giữ phiên bản trên đĩa.
diff-recovery-loading = Đang kiểm tra xem có bản thảo chưa lưu không…
diff-recovery-cleanup = GitCraft không thể gỡ bỏ bản sao lưu. Mở lại tập tin để xem xét bản thảo đã lưu hoặc thử xóa nó lại.
diff-recovery-retry = Thử lại Sao lưu Bản nháp
diff-structure-title = Cấu trúc thay đổi vào năm { $file }
diff-structure-limit = So sánh các tập tin lên đến 1 MiB mỗi phiên bản.
diff-compare-toml = So sánh giá trị TOML
diff-compare-json-lines = So sánh dòng JSON
diff-compare-blocks = So sánh tuyên bố
diff-json-lines-invalid = Mỗi dòng trong cả hai tập tin phải chứa một giá trị JSON.

diff-json-lines-result =
    Số đường dẫn đầu tiên là chỉ mục bản ghi, bắt đầu từ zero. Các giá trị trước đó dùng - và các giá trị mới dùng +. Các khóa trùng lặp dùng giá trị cuối cùng.

    { $changes }

diff-toml-limit = Có quá nhiều mục TOML hoặc đường dẫn của chúng quá dài. Thay vào đó dùng diff văn bản.
diff-toml-invalid = Cả hai phiên bản phải chứa TOML hợp lệ.
diff-toml-same = Giá trị TOML đã phân tích khớp. Ghi chú và thứ tự khóa bị bỏ qua.

diff-toml-result =
    Mỗi đường dẫn hiển thị giá trị trước đó (-) và giá trị mới (+). Chỉ mục mảng bắt đầu từ zero.

    { $changes }

diff-structure-source-limit = So sánh tối đa 20000 dòng mỗi phiên bản với tối đa 2000 byte mỗi dòng.
diff-structure-no-blocks = Không nhận dạng được các khối có tên. Kiểm tra diff văn bản.
diff-structure-order = Trật tự tuyên bố đã thay đổi.
diff-structure-other = Văn bản hoặc bố cục bên ngoài khối nhận dạng đã thay đổi.
diff-structure-same-blocks = Các tuyên bố được nhận ra khớp. Kiểm tra diff văn bản để biết chi tiết.

diff-structure-blocks =
    Vùng dòng trước (-) và mới (+) cho các tuyên bố đã thay đổi. Đây là một tổng hợp nhận ra các khối có tên với dấu ngoặc mở trên dòng tuyên bố. Nó so sánh văn bản của chúng, bao gồm định dạng.

    { $changes }

diff-hunk-only-line-endings =
    Chỉ có ký tự kết thúc dòng thay đổi.
    { $old ->
        [crlf] CRLF
        [lf] LF
       *[mixed] Trộn CRLF và LF
    } → { $new ->
        [crlf] CRLF
        [lf] LF
       *[mixed] Trộn CRLF và LF
    }
