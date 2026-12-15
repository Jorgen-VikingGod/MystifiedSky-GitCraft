panels-ai-notes = Ghi chú AI ({ $count })
panels-local-branches = Nhánh cục bộ
panels-remotes = Kho từ xa
panels-worktrees = Cây làm việc
panels-stashes = Thay đổi cất tạm
panels-patches = Bản vá
panels-pull-requests = Yêu cầu hợp nhất
panels-issues = Vấn đề
panels-teams-and-conflict-prevention = Nhóm và phòng ngừa xung đột
panels-tags = Thẻ
panels-submodules = Mô- đun con
panels-sidebar-sections = Các phần của thanh bên
panels-choose-which-sections-appear-and-set = Chọn các phần hiển thị và đặt thứ tự của chúng. Các cảnh báo đang hoạt động có thể đưa lại một phần.

panels-move-section =
    { $direction ->
        [up] Đưa { $section } lên.
       *[down] Đưa { $section } xuống.
    }

panels-reset-to-default = Đặt lại mặc định
panels-done = Xong
panels-collapse-panel-ctrl-j = Thu gọn Bảng điều khiển (Ctrl+J)
panels-agents = Đặc vụ
panels-list = Danh sách
panels-loading = Đang tải…
panels-viewing = Xem
panels-customize-sidebar-sections = Tùy chỉnh các phần thanh bên
panels-filter-ctrl-alt-f = Bộ lọc (Ctrl + Alt + f)
panels-clean-up-local-branches = Dọn dẹp nhánh cục bộ
panels-local-heading = Cục bộ
panels-add-a-remote = Thêm remote
panels-remote-heading = Từ xa
panels-fetch = Tải về { $remote }
panels-remote-details-for = Chi tiết từ xa cho { $remote }
panels-open-remote = Mở Remote: { $remote }
panels-hide-all-remote-branches = Ẩn tất cả { $remote } nhánh
panels-show-all-remote-branches = Hiển thị tất cả các nhánh { $remote }
panels-remove = Xoá { $remote }
panels-add-a-new-worktree = Thêm một worktree mới
panels-worktrees-heading = Cây làm việc
panels-main-worktree = worktree main
panels-open-worktree = Mở worktree
panels-lock-worktree = Khóa worktree
panels-unlock-worktree = Mở khóa worktree
panels-remove-worktree = Xóa worktree
panels-remove-worktree-and-delete-branch = Xóa worktree và xóa nhánh…
panels-gitflow-settings = Thiết lập Gitflow
panels-start-feature = Tính năng bắt đầu
panels-start-hotfix = Bắt đầu Hotfix
panels-start-release = Bắt đầu phát hành

panels-right-click-to-finish-gitflow =
    { $kind ->
        [feature] Nhấp chuột phải để hoàn tất tính năng này
        [release] Nhấp chuột phải để hoàn tất bản phát hành này
       *[hotfix] Nhấp chuột phải để hoàn tất bản sửa lỗi khẩn cấp này
    }

panels-finish = Hoàn thành { $branch }
panels-stop-tracking = Dừng theo dõi { $pattern }
panels-another-user = Người dùng khác
panels-you = Bạn
panels-locked-by = Đã khóa bởi { $owner }
panels-unlock = Mở khóa { $file }
panels-force-unlock = Buộc mở khóa
panels-force-unlock-2 = Buộc mở khóa
panels-force-unlock-this-file = Buộc mở khóa tập tin này?
panels-remove-the-git-lfs-lock-on = Xóa khóa Git LFS trên { $file }?
panels-could-not-verify-git-lfs-locks = Không thể xác minh khóa Git LFS.
panels-no-patterns-tracked-yet-right-click = Chưa có mẫu được theo dõi. Nhấn phải vào một tập tin để theo dõi kiểu của nó với LFS.
panels-stashes-heading = Thay đổi cất tạm
panels-patches-heading = BẢN VÁ
panels-save-uncommitted-changes-as-a-patch = Lưu những thay đổi chưa thực hiện như một bản vá…
panels-apply-a-patch-file = Áp dụng tệp patch…
panels-share-a-private-patch = Chia sẻ bản vá riêng…
panels-teams-heading = Đội
panels-checking-for-conflicts = Kiểm tra xung đột…
panels-conflict-prevention-is-off-for-this = Ngăn ngừa xung đột đã tắt cho kho mã này.
panels-merge-target = Hợp nhất đích { $target }
panels-last-checked = Kiểm tra lần cuối { $time }
panels-no-conflicts-in-the-committed-changes = Không có xung đột trong các thay đổi đã commit.
panels-potential-conflicts-in-committed-changes-pick = Có khả năng xung đột trong các thay đổi đã thực hiện. Chọn một tập tin để so sánh cả hai gợi ý.
panels-compare = So sánh
panels-compare-with = So sánh { $file } với { $target }
panels-compare-2 = So sánh { $file }
panels-tags-heading = Thẻ
panels-add-submodule = Thêm mô- đun con
panels-submodules-heading = Mô- đun con
panels-this-submodule-is-in-sync-with = Mô- đun con này đồng bộ với kho của bạn.
panels-this-submodule-is-out-of-sync = Module con này không đồng bộ với kho mã của bạn.
panels-your-submodule-directory-has-not-been = Thư mục mô- đun con của bạn chưa được khởi tạo.
panels-this-submodule-has-a-conflict = Submodule này có xung đột.
panels-inspect-submodule = Kiểm tra submodule
panels-open-submodule = Mở mô- đun con: { $path }
panels-initialize = Khởi tạo { $path }
panels-update = Cập nhật { $path }
panels-delete-this-submodule = Xoá mô- đun con này
panels-remove-2 = Gỡ bỏ
panels-remove-local-changes-must-be-committed = Xóa { $path }? Các thay đổi cục bộ phải được commit, stash, hoặc sao lưu trước.
panels-remove-this-submodule = Xóa submodule này?
panels-upstream-gone = upstream đã mất
panels-hide-in-the-graph = Ẩn trong biểu đồ
panels-show-in-the-graph = Hiện trên đồ thị
panels-the-upstream-branch-no-longer-exists = Nhánh nguồn { $upstream } không còn tồn tại cục bộ. Tải về với pruning hoặc đặt một nhánh nguồn mới.
panels-checked-out = Đã checkout
panels-double-click-to-open-its-worktree = Nhấp đúp để mở cây làm việc của nó
panels-double-click-to-check-out-and = Nhấp đúp để checkout và fast-forward nhánh cục bộ nếu nó bị tụt lại.
panels-double-click-to-checkout = Nhấp đúp để chuyển sang

panels-hide-all =
    { $what ->
        [local] Ẩn tất cả nhánh cục bộ
        [remote] Ẩn tất cả remote
       *[tag] Ẩn tất cả các tag
    }

panels-show-all =
    { $what ->
        [local] Hiển thị tất cả nhánh cục bộ
        [remote] Hiển thị tất cả remote
       *[tag] Hiển thị tất cả các tag
    }

panels-local = Cục bộ
panels-remote = Từ xa
panels-pull-requests-2 = Yêu cầu hợp nhất
panels-teams = Đội
panels-expand-panel-ctrl-j = Mở rộng Bảng điều khiển (Ctrl+J)
panels-focus-section = Tập trung vào phần { $section }
panels-restore-sidebar-sections = Phục hồi các phần thanh bên
panels-no-matching-files = Không có tập tin tương ứng.
panels-this-folder-is-empty = Thư mục này rỗng.
panels-loading-files = Đang tải tập tin…
panels-all-changes = Tất cả thay đổi
panels-tracked-changes-only = Chỉ những thay đổi theo dõi
panels-keep-staged-changes = Giữ các thay đổi đã chọn để commit
panels-untracked-files-only = Chỉ các tệp chưa theo dõi
panels-include-staged-unstaged-and-untracked-files = Bao gồm các tệp đã chọn để commit, tệp chưa chọn để commit và tệp chưa được theo dõi.
panels-new-untracked-files-stay-in-the = Tập tin mới không theo dõi vẫn ở trong thư mục làm việc.
panels-stash-changes-and-new-files-while = Stash các thay đổi và tệp mới trong khi giữ các thay đổi đã chọn để commit ở nguyên vị trí.
panels-leave-tracked-edits-and-the-index = Để lại các sửa đổi theo dõi và chỉ mục ở vị trí.

panels-a-file-with-staged-and-unstaged =
    { "" }
    Một tệp có thay đổi đã chọn để commit và thay đổi chưa chọn để commit xuất hiện trong cả hai số đếm.

panels-discard-summary =
    { $count ->
       *[other] { $count } tệp bị ảnh hưởng
    }

    Đã chọn để commit  { $staged }
    Chưa chọn để commit  { $unstaged }
    Chưa theo dõi  { $untracked }{ $overlap }

    Để khôi phục tệp, hãy dùng «{ app-undo }» hoặc bản sao lưu các thay đổi đã loại bỏ trong mục Hành động.

panels-resolve-the-files-to-keep-the = Xử lý các tập tin để giữ lại các thay đổi đã áp dụng lại.
panels-stash-pop-stopped-on-conflicts = Stash pop dừng do xung đột
panels-stash-apply-stopped-on-conflicts = Stash apply dừng do xung đột
panels-resolve-the-files-on-the-new = Xử lý các tập tin trên nhánh mới.
panels-stash-branch-stopped-on-conflicts = Stash branch dừng do xung đột
panels-pull-completed-with-autostash-conflicts = Pull hoàn tất với xung đột autostash
panels-the-upstream-changes-are-on-the = Các thay đổi của nguồn gốc là trên nhánh. Xử lý các thay đổi cục bộ mà Git đã áp dụng lại.
panels-other-conflicts-remain = Các xung đột khác còn lại
panels-stash-conflicts-resolved = Đã giải quyết xung đột stash

panels-recovery-summary =
    { $scope ->
        [stash] Đường dẫn stash · { $unresolved } chưa giải quyết · { $staged } đã chọn · { $unstaged } chưa chọn
       *[conflict] Đường dẫn xung đột · { $unresolved } chưa giải quyết · { $staged } đã chọn · { $unstaged } chưa chọn
    }

panels-retained-stash = Stash được giữ lại · { $sha }· { $message }
panels-check-stashes-for-the-copy-git = Kiểm tra Stashes để tìm bản sao Git đã lưu sau xung đột.
panels-the-original-stash-is-absent-from = Stash gốc không có trong danh sách stash hiện tại.
panels-review-resolved-stash-paths = Xem lại { $count } đường dẫn đã giải quyết và bất kỳ thay đổi nào được áp dụng lại trước khi thực hiện hoặc xóa stash.
panels-review-stash = Xem Stash
panels-dismiss = Bỏ qua
panels-partially-staged = Đã chọn một phần
panels-partially-staged-2 = { $path } (Đã chọn một phần)

panels-partially-staged-this-file-has-staged =
    { "" }
    Một phần đã chọn · Tệp này có thay đổi đã chọn và chưa chọn.

panels-collapse-all = Thu gọn tất cả
panels-expand-all = Mở rộng tất cả
panels-file-changes-in-working-directory = { $count } thay đổi tập tin trong thư mục làm việc
panels-view-changes = Xem thay đổi
panels-back-to-history = Quay lại Lịch sử
panels-move-to-bottom = Di chuyển xuống dưới
panels-move-to-right = Chuyển sang phải
panels-recompose-with-ai = Tái tạo với AI
panels-sorted-by-path-click-to-sort = Sắp xếp theo đường dẫn (nhấp để sắp xếp bằng trạng thái)
panels-sorted-by-status-click-to-sort = Sắp xếp theo trạng thái (nhấp để sắp xếp bằng đường dẫn)
panels-path = Đường dẫn
panels-tree = Cây
panels-resolve-the-conflicts-or-abort-the = Giải quyết xung đột hoặc hủy thao tác trước khi loại bỏ thay đổi.
panels-checking-discard = Kiểm tra các thay đổi để loại bỏ…
panels-review-discard = Xem lại bỏ qua
panels-discard-all = Loại bỏ mọi thay đổi
panels-discard-all-changes = Bỏ bỏ tất cả các thay đổi?
panels-cannot-preview-discard = Không thể xem trước bỏ qua
panels-check-again = Kiểm tra lại
panels-close = Đóng
panels-pulled-branch = Nhánh đã kéo
panels-stashed-local-changes = Các thay đổi cục bộ đã cất tạm
panels-current-changes = Sửa đổi hiện tại
panels-stashed-changes = Thay đổi đã cất tạm
panels-discard-all-changes-2 = Bỏ tất cả thay đổi
panels-file-changes-on-branch = { $count } tập tin thay đổi
panels-compose-commits-with-ai = Soạn thảo commit với AI
panels-conflicts-in-progress = Xung đột đang diễn ra
panels-file-conflicts-were-found = Tìm thấy { $count } mâu thuẫn tập tin
panels-conflicted-files = Tập tin mâu thuẫn ({ $count })
panels-mark-all-resolved = Đánh dấu tất cả đã giải quyết
panels-current = Hiện tại
panels-incoming = Đến
panels-take-current = Dùng phiên bản hiện tại ({ $branch })
panels-take-incoming = Dùng phiên bản đến ({ $branch })
panels-open-in-the-merge-tool = Mở trong công cụ hợp nhất
panels-mark-resolved = Đánh dấu đã giải quyết
panels-filter-changed-files = Tập tin đã thay đổi
panels-clear = Xóa
panels-files-shown-of-total = { $label } ({ $shown } trong { $total })
panels-unstaged-files = Tệp chưa chọn để commit
panels-stage-all-including-hidden = Chọn tất cả các thay đổi, bao gồm các tệp bị ẩn bởi bộ lọc
panels-stage-all = Chọn tất cả
panels-stage-all-changes = Chọn tất cả
panels-no-unstaged-changes = Không có thay đổi chưa chọn để commit
panels-no-unstaged-files-match-the-filter = Không có tệp chưa chọn để commit khớp với bộ lọc
panels-working-directory-clean = Thư mục làm việc sạch
panels-stage-file = Chọn tệp để commit
panels-staged-files = Tệp đã chọn để commit
panels-unstage-all-including-hidden = Bỏ chọn tất cả các thay đổi, bao gồm các tệp bị ẩn bởi bộ lọc
panels-unstage-all = Bỏ chọn tất cả
panels-unstage-all-changes = Bỏ chọn tất cả
panels-unstage-file = Bỏ chọn tệp
panels-no-staged-files-match-the-filter = Không có tệp đã chọn để commit khớp với bộ lọc
panels-commit = Commit
panels-patch = Patch
panels-stash = Cất tạm
panels-amend-previous-commit-option = Sửa đổi commit trước
panels-generate-a-commit-message-with-ai = Tạo thông báo commit bằng AI
panels-review-ai-context = Xem lại Ngữ cảnh AI…
panels-could-not-generate-a-commit-message = Không thể tạo thông báo commit. { $error }
panels-copy-error = Lỗi sao chép
panels-ai-settings = Thiết lập AI
panels-share-your-uncommitted-changes-as-a = Chia sẻ các thay đổi chưa commit của bạn dưới dạng tệp .patch, không cần push nhánh. Các tệp chưa được theo dõi phải được stage trước. Bất kỳ ai cũng có thể áp dụng bằng GitCraft hoặc git apply.
panels-stash-title = Đặt tên stash
panels-name-the-stash-with-ai = Đặt tên stash bằng AI
panels-commit-options = Tùy chọn commit
panels-compose-with-ai = Tạo với AI
panels-split-your-changes-into-focused-commits = Chia các thay đổi của bạn thành các commit tập trung với AI
panels-explain-the-working-changes-with-ai = Giải thích những thay đổi làm việc với AI
panels-unavailable = Không khả dụng
panels-git-default-key = Chìa khóa mặc định của Git
panels-off = Tắt
panels-author = Tác giả · { $author }
panels-this-amend-keeps-as-the-author = Lệnh amend này giữ { $author } làm tác giả.
panels-signing = Đang ký · { $signing }

panels-effective-git-signing-configuration-for-this =
    Cấu hình ký Git hiệu quả cho cây làm việc này
    { $signing }

panels-reading-git-identity = Đang đọc danh tính Git…
panels-push-after-committing = Đẩy sau khi gửi
panels-co-authors = Đồng tác giả:
panels-adds-a-co-authored-by-line = Thêm một dòng Co-authored-by cho mỗi người (phân tách nhiều tên bằng dấu phẩy)
panels-name-email = Tên <email>, …
panels-skip-git-hooks = Bỏ qua các móc Git
panels-add-a-signed-off-by-trailer = Thêm trailer Signed-off-by bằng danh tính Git của bạn
panels-sign-off-dco = Thêm xác nhận nguồn gốc (DCO, Signed-off-by)
panels-amend-message-only = Chỉ sửa chữa tin nhắn
panels-staged-unstaged-stay = { $staged } đã chọn · { $unstaged } chưa chọn giữ nguyên
panels-commit-includes-the-staged-changes-unstaged = Commit bao gồm các thay đổi đã chọn. Các chỉnh sửa chưa chọn và các tệp chưa được theo dõi vẫn ở trong thư mục làm việc.
panels-scope = Phạm vi
panels-waiting-for-git = Đang chờ Git
panels-no-tracked-changes-for-a-patch = Không có thay đổi theo dõi cho một bản vá
panels-save-patch = Lưu Patch
panels-no-changes-in-this-scope = Không thay đổi trong phạm vi này
panels-stash-changes-to-files = Cất tạm thay đổi vào { $count } tệp
panels-resolve-conflicts-to-commit = Giải quyết { $count } xung đột để commit
panels-commit-and-merge = Commit và Hợp nhất
panels-no-changes-to-commit = Không có thay đổi để commit
panels-stage-files-to-commit = Chọn tệp để commit
panels-type-a-message-to-commit = Nhập thông báo để commit
panels-amend-previous-commit = Sửa đổi commit trước
panels-amend-previous-commit-and-push = Sửa đổi commit trước và Đẩy
panels-commit-changes-to-files = Commit thay đổi vào { $count } tệp
panels-commit-changes-to-files-and-push = Commit thay đổi vào { $count } tệp và Đẩy
panels-wait-for-the-running-commit-to = Chờ commit đang chạy hoàn tất trước khi commit lại.
panels-resolve-and-stage-every-conflicted-file = Giải quyết và chọn (stage) mọi tệp xung đột trước khi commit.
panels-amend-a-published-commit = Sửa đổi một bản giao nhận đã công bố?
panels-this-commit-is-already-on-its = Commit này đã có trên nhánh nguồn của nó. Chỉnh sửa lại nó sẽ thay đổi ID của nó và có thể yêu cầu force push.
panels-amend-commit = Sửa commit
panels-filter-visible-files = Lọc tệp hiển thị
panels-retry-folder-load = Thử tải lại thư mục
panels-submodule-at = Submodule tại { $commit }
panels-this-path-contains-bytes-outside-utf = Đường dẫn này chứa byte ngoài UTF-8 và không thể mở.
panels-loading-commit = Đang tải commit…
panels-commit-label = Commit:
panels-copy-commit-sha = Sao chép sha commit
panels-close-esc = Đóng (Esc)
panels-explain-this-commit-with-ai = Giải thích commit này bằng AI
panels-verified-signature = Chữ ký xác thực
panels-bad-signature = Chữ ký lỗi
panels-valid-signature-unknown-trust = Chữ ký hợp lệ, không tin cậy
panels-expired-signature = Chữ ký đã hết hạn
panels-signature-key-expired = Khóa ký đã hết hạn
panels-signature-key-revoked = Chìa khóa ký đã bị hủy bỏ
panels-signature-could-not-be-checked = Không thể kiểm tra chữ ký
panels-authored-date = được viết bởi { $date }
panels-based-on = Dựa trên
panels-parent = Cha
panels-more-parents = +{ $count } nữa
panels-compare-with-2 = So sánh với
panels-parent-2 = Cha { $number } · { $sha }
panels-delete-reviewed-stash = Xóa Stash đã xem xét
panels-delete-the-saved-copy-after-reviewing = Xoá bản sao lưu sau khi xem lại tập tin của nó
panels-resolve-the-conflicts-first = Giải quyết xung đột trước
panels-modified-count = { $count } đã sửa đổi
panels-added-count = + { $count } đã thêm
panels-deleted-count = − { $count } đã xóa
panels-files = Tập tin
panels-include-unchanged-files = Gồm các tập tin chưa thay đổi
panels-browse-every-file-in-this-commit = Duyệt qua mọi tệp trong Commit này, bao gồm cả các tệp nó không thay đổi
panels-loading-files-2 = Đang tải tập tin…
panels-no-file-changes-to-show = Không có thay đổi tập tin nào để hiển thị.
panels-the-stash-or-conflict-state-changed = Trạng thái stash hoặc xung đột đã thay đổi. Xem lại trước khi xóa.
panels-delete-the-saved-stash-after-reviewing = Xóa stash đã lưu { $sha } ({ $message }) sau khi xem lại các tệp đã áp dụng lại?
panels-delete-reviewed-stash-2 = Xóa stash đã xem xét?
panels-delete-stash = Xóa Stash
panels-resolve-the-current-conflicts-before-deleting = Giải quyết các xung đột hiện tại trước khi xóa stash đã lưu.
panels-compare-with-upstream = So sánh với upstream
panels-viewing-diff-between-a-commit-and = Xem diff giữa một giao và WIP
panels-combined-changes = Thay đổi kết hợp
panels-viewing-diff-between-2-commits = Xem diff giữa 2 commit
panels-close-comparison-esc = Đóng so sánh (Esc)
panels-from = Từ
panels-to = Hai
panels-working-directory = Thư mục làm việc
panels-copy = Bản sao { $sha }.
panels-the-upstream-is-a-local-branch = Phía trên là một nhánh địa phương.
panels-comparison-uses-a-snapshot-of-fetch = So sánh sử dụng ảnh chụp nhanh của { $remote }. Trạng thái fetch khi được yêu cầu: { $status }
panels-swap-endpoints = Chuyển đổi điểm cuối
panels-files-changed = { $count } tập tin đã thay đổi
panels-clear-selection-esc = Xóa lựa chọn (Esc)
panels-selected-commit-actions = Hành động của commit đã chọn
panels-interactive-rebase = Rebase tương tác
panels-drop-commits = Xóa { $count } commit
panels-commits-selected = Đã chọn { $count } commit
panels-select-consecutive-commits-to-see-their = Chọn các Commit liên tiếp để xem các thay đổi kết hợp của chúng.
panels-commit-summary = Tóm tắt commit
panels-description = Mô tả
panels-no-spelling-suggestions = Không có gợi ý chính tả
