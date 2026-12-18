commands-select-a-commit-before-creating-a = Chọn một Commit trước khi tạo tag.
commands-git-signs-all-tags = Git ký tất cả thẻ
commands-git-signs-annotated-tags = Chữ ký tag chú thích Git
commands-git-tag-signing-is-off = Ký Git tag đã tắt
commands-gits-default-key = Chìa khóa mặc định của Git

commands-commit-signing-on-open =
    Commit { $sha }
    { $summary }

    Ký trên mở · { $signing }

commands-the-local-branch-is-no-longer = Chi nhánh địa phương { $name } không còn được sử dụng nữa.
commands-has-no-upstream-branch-configured = { $name } không có nhánh upstream được cấu hình.
commands-the-upstream-is-missing-locally-fetch = { $upstream } từ xa bị thiếu cục bộ. Tải về từ xa hoặc cập nhật upstream của Nhánh.
commands-unresolved-gitlink-conflict = Xung đột gitlink chưa được giải quyết
commands-no-checkout = Không checkout
commands-checkout-has-local-changes = Checkout có thay đổi cục bộ
commands-checkout-is-clean = Checkout sạch
commands-checkout-status-unavailable = Trạng thái checkout không khả dụng

commands-path-configured-url-recorded-in-parent =
    Đường dẫn { $file }
    URL đã cấu hình { $url }

    Được ghi lại trong HEAD cha { $recorded }
    Đã chọn để commit trong index cha { $staged }
    Đã checkout { $checked_out }
    { $status }

commands-submodule-details = Chi tiết mô- đun con
commands-leave-empty-to-inspect-only = Để trống để xem
commands-new-remote-url = URL mới từ xa
commands-close = Đóng
commands-review-url-change = Đánh giá thay đổi URL
commands-git-will-also-synchronize-the-remote = Git cũng sẽ đồng bộ hóa URL từ xa cho module con đã đăng ký này.
commands-git-will-use-the-new-url = Git sẽ sử dụng URL mới vào lần tiếp theo mô- đun con này được khởi động.

commands-gitmodules-submodule-url-current-new-the =
    { "." }gitmodules · submodule.{ $name }.url

    Hiện tại
    { $url }

    Mới
    { $new_url }

    { $sync }
    Phiên bản được ghi lại và tệp làm việc vẫn giữ nguyên.

commands-review-submodule-url-change = Xem lại thay đổi URL mô- đun con
commands-update-url = Cập nhật URL
commands-copied-to-clipboard = Sao chép vào clipboard

commands-name-already-exists =
    { $kind ->
        [branch] Nhánh { $name } đã tồn tại.
       *[tag] Tag { $name } đã tồn tại.
    }

commands-create-branch-2 = Tạo nhánh
commands-create-branch-here = Tạo nhánh ở đây
commands-branch-name = Tên nhánh
commands-create-annotated-tag = Tạo tag chú thích
commands-create-tag-2 = Tạo thẻ
commands-reading-the-target-commit-and-tag = Đọc cài đặt ký tag của Commit mục tiêu.…
commands-annotation-message = Thông điệp chú thích
commands-annotation-message-optional = Tin nhắn chú thích (tùy chọn)
commands-tag-name = Tên tag
commands-enter-an-annotation-message = Nhập một thông điệp ghi chú.
commands-new-branch-name = Tên nhánh mới
commands-rename = Đổi tên { $name }
commands-rename-2 = Đổi tên
commands-create-branch-from-stash = Tạo nhánh từ stash
commands-stash-changes-and-keep-staged = Cất tạm và giữ các thay đổi đã chọn để commit
commands-stash-untracked-files-only-2 = Chỉ cất tạm các tệp chưa theo dõi
commands-stash-changes = Cất tạm thay đổi
commands-stash-title-optional = Tiêu đề stash (tùy chọn)
commands-set-an-upstream-branch-before-pulling = Thiết lập nhánh upstream trước khi pull.
commands-choose-the-remote-branch-this-local = Chọn nhánh từ xa mà nhánh cục bộ này sẽ pull từ.
commands-choose-upstream = Chọn upstream
commands-set-an-upstream-branch = Thiết lập nhánh gốc?
commands-compare-with-upstream = So sánh với upstream
commands-reading-the-local-and-upstream-branch = Đọc đầu của nhánh cục bộ và upstream.…
commands-fetch-a-remote-to-list-its = Tải về một remote để liệt kê các nhánh của nó.
commands-stop-tracking = Dừng theo dõi
commands-remote-branch-2 = Nhánh từ xa
commands-choose-an-upstream-for = Chọn nhánh gốc cho { $branch }.
commands-authors = Tác giả
commands-name-or-email-one-per-line = Tên hoặc thư điện tử, mỗi dòng một
commands-committer-date-from-utc = Ngày thực hiện từ (UTC)
commands-committer-date-through-utc = Ngày gửi đến (UTC)
commands-file-or-folder-path = Đường dẫn tập tin hoặc thư mục
commands-changes-containing = Thay đổi chứa
commands-added-or-removed-lines-matching-a = Đã thêm hoặc gỡ bỏ các dòng trùng với biểu thức chính quy
commands-added-or-removed-text = Đoạn đã thêm hoặc gỡ bỏ
commands-content-search = Tìm kiếm nội dung
commands-filter-commit-history = Lọc lịch sử Commit
commands-search-the-selected-branches-across-their = Tìm kiếm các nhánh đã chọn trong toàn bộ lịch sử của chúng. Nhập một tác giả mỗi dòng để tìm kiếm bất kỳ nhánh nào trong số chúng.
commands-save-filter = Lưu bộ lọc…
commands-enter-at-least-one-history-filter = Nhập ít nhất một bộ lọc lịch sử trước khi lưu.
commands-saved-filters = Bộ lọc đã lưu…
commands-apply-filters = Ứng dụng bộ lọc
commands-filter-name = Tên bộ lọc
commands-save-and-apply = Lưu và áp dụng
commands-save-history-filter = Lưu bộ lọc lịch sử
commands-enter-a-filter-name-of-1 = Nhập tên bộ lọc từ 1 đến 80 ký tự.
commands-that-name-already-exists-choose-another = Tên đó đã tồn tại. Hãy chọn tên khác hoặc gỡ bỏ bộ lọc đã lưu.
commands-saved-filter = Bộ lọc đã lưu
commands-filters-are-saved-for-this-repository = Các bộ lọc đã được lưu cho kho này.
commands-saved-history-filters = Lịch sử bộ lọc đã lưu
commands-delete-saved-filter = Xoá bộ lọc đã lưu
commands-apply-filter = Ứng dụng bộ lọc
commands-remote-details = Chi tiết từ xa· { $name }
commands-reading-remote-destinations = Đang đọc mục tiêu từ xa…
commands-fetch = Tải về
commands-tracking-branches = Các nhánh theo dõi
commands-no-local-branches-track-this-remote = Không có nhánh cục bộ nào theo dõi remote này.
commands-current = Hiện tại
commands-tracks = theo dõi
commands-missing-locally = Thiếu cục bộ
commands-edit-remote = Sửa từ xa
commands-fetch-url = URL Fetch
commands-name = Tên
commands-push-url = Đẩy URL
commands-use-gits-configured-default = Dùng cấu hình mặc định của Git
commands-save = Lưu
commands-enter-a-fetch-url = Nhập URL fetch.
commands-remove = Xóa { $name }?
commands-remove-2 = Gỡ bỏ
commands-the-remote-and-its-remote-tracking = Từ xa và các nhánh theo dõi từ xa của nó đã được gỡ bỏ khỏi kho này. Không có gì thay đổi trên máy chủ.
commands-create-a-new-branch-from = Tạo một nhánh mới từ { $start }
commands-create-this-as-a-new-branch = Tạo nó như một nhánh mới từ bản giao nhận đã kiểm tra
commands-folder-for-the-worktree = Thư mục cho worktree
commands-branch = Nhánh
commands-existing-branch-or-a-new-branch = nhánh hiện có, hoặc tên nhánh mới
commands-a-worktree-is-a-second-working = Worktree là một thư mục làm việc thứ hai cho cùng một kho mã, với nhánh đã được checkout riêng.
commands-create-worktree = Tạo Worktree
commands-checking-the-folder-and-branch = Đang kiểm tra thư mục và nhánh…
commands-worktree-already-exists = Worktree đã tồn tại
commands-edit-details = Sửa chi tiết
commands-open-worktree = Mở Worktree
commands-lock = Khoá
commands-lock-worktree = Khóa worktree
commands-message-optional = Thông điệp (tùy chọn):
commands-checking-the-folder-and-its-git = Kiểm tra thư mục và trạng thái Git của nó.…
commands-review-worktree-removal = Xem lại việc xóa worktree
commands-could-not-check-worktree = Không thể kiểm tra worktree

commands-this-worktree-is-locked-unlock-it =
    Worktree này đang bị khóa. Mở khóa nó từ menu Worktrees trước khi xóa.

    { $path }

commands-worktree-is-locked = Worktree đang bị khóa

commands-the-worktree-folder-is-missing-only =
    Thư mục worktree bị thiếu. Chỉ đăng ký cũ của nó sẽ bị xóa.

    { $path }

commands-the-git-link-is-missing-the =
    Liên kết Git bị thiếu. Thư mục và tập tin của nó sẽ được giữ lại.

    { $path }

commands-unresolved-conflicts = { " " }· Xung đột chưa được giải quyết

commands-staged-unstaged-untracked-deleting-these-changes =
    Đã chọn để commit { $staged } · Chưa chọn để commit { $unstaged } · Chưa theo dõi { $untracked }{ $conflicts }

    Xóa những thay đổi này yêu cầu xác nhận Force Remove riêng biệt.

commands-no-staged-unstaged-or-untracked-changes = Không có thay đổi đã chọn, chưa chọn hoặc chưa theo dõi. Thư mục và các tệp của nó, bao gồm cả các tệp bị bỏ qua, sẽ bị xóa.
commands-remove-registration = Xóa Registration
commands-remove-worktree = Xóa Worktree
commands-remove-worktree-2 = Xóa worktree?

commands-the-branch-will-be-kept =
    { $intro }

    Nhánh sẽ được giữ lại.

commands-also-delete-the-branch = Cũng xóa nhánh { $branch }
commands-also-delete-from-the-remote = Cũng xóa { $upstream } từ máy từ xa
commands-save-or-discard-open-editor-changes = Lưu hoặc loại bỏ các thay đổi trình soạn thảo đang mở trong worktree trước khi xóa nó.

commands-local-branch-will-also-be-deleted =
    { "" }

    Chi nhánh địa phương { $branch } cũng sẽ bị xóa.

commands-remote-branch-will-also-be-deleted = { " " }Nhánh từ xa { $remote_branch } cũng sẽ bị xóa.

commands-this-worktree-has-local-changes-force =
    Worktree này có thay đổi cục bộ. Xóa buộc sẽ xóa vĩnh viễn thư mục và tất cả các tệp tại:

    { $path }

    Các thay đổi đã chọn, thay đổi chưa chọn, tệp chưa theo dõi và tệp bị bỏ qua trong thư mục này sẽ bị mất. Commit hoặc sao lưu bất cứ thứ gì bạn muốn giữ lại trước khi tiếp tục.{ $branches }

commands-force-remove = Buộc xoá
commands-force-remove-worktree = Buộc xóa worktree?
commands-path = Đường dẫn
commands-remote-url = URL từ xa
commands-reading-revisions-and-working-tree = Đọc các phiên bản và cây làm việc.…
commands-initialize-gitflow = Khởi tạo Gitflow
commands-update-gitflow-config = Cập nhật cấu hình Gitflow
commands-main-master = Main/Master
commands-develop = Develop
commands-feature-prefix = Tiền tố tính năng
commands-release-prefix = Tiền tố phát hành
commands-hotfix-prefix = Trước chữ hotfix
commands-version-tag-prefix = Tiền tố Tag phiên bản
commands-changing-these-prefixes-will-cause-any = Thay đổi các tiền tố này sẽ khiến cho bất kỳ nhánh nào có trước đó với các tiền tố khác nhau sẽ bị Gitflow bỏ qua.

commands-gitflow-name =
    { $kind ->
        [feature] Tên tính năng
        [release] Phiên bản phát hành
       *[hotfix] Phiên bản hotfix
    }

commands-gitflow-start =
    { $kind ->
        [feature] Bắt đầu tính năng
        [release] Bắt đầu phát hành
       *[hotfix] Bắt đầu Hotfix
    }

commands-gitflow-finish-named =
    { $kind ->
        [feature] Hoàn thành tính năng· { $name }
        [release] Hoàn thành phát hành· { $name }
       *[hotfix] Hoàn thành hotfix· { $name }
    }

commands-delete-branch = Xoá nhánh
commands-tag-message = Thông điệp thẻ
commands-tag-message-2 = thông báo tag
commands-review-finish = Hoàn thành đánh giá
commands-gitflow-finish-unavailable = Gitflow finish không khả dụng
commands-review-gitflow-finish = Hoàn thành đánh giá Gitflow· { $name }

commands-source =
    Nguồn· { $branch }
    { $sha }

commands-previously-merged-into =
    { "" }

    Trước đây sáp nhập vào { $branch }

commands-merge-into =
    { "" }

    Hợp nhất vào { $branch }
    { $sha }

commands-gitflow-finish =
    { $kind ->
        [feature] Hoàn thành tính năng
        [release] Hoàn thành phát hành
       *[hotfix] Hoàn thành hotfix
    }

commands-reuse-tag-at =
    { "" }
    Tái sử dụng tag { $tag } tại { $existing }

commands-create-annotated-tag-on-the-merge =
    { "" }
    Tạo tag chú thích { $tag } trên kết quả hợp nhất.

commands-delete-the-source-branch-after-the =
    { "" }

    Xoá nhánh nguồn sau khi sáp nhập thành công.

commands-keep-the-source-branch =
    { "" }

    Giữ nhánh nguồn.

commands-optimize-local-git-data-rebuild-the = Tối ưu hóa dữ liệu Git cục bộ, xây dựng lại biểu đồ commit, hoặc dọn dẹp các nhánh theo dõi từ xa cũ.
commands-run-garbage-collection = Chạy tập hợp rác
commands-run-git-garbage-collection = Chạy tập hợp rác Git?
commands-git-may-remove-unreachable-objects-according = Git có thể xóa các đối tượng không thể truy cập được theo thời hạn hết hạn đã cấu hình. Các nhánh được đặt tên, tag và mục stash vẫn khả dụng.
commands-run-maintenance = Chạy bảo trì
commands-write-commit-graph = Viết biểu đồ commit
commands-fetch-and-prune-remotes = Tải về và cắt tỉa remote
commands-add-a-remote-before-fetching-history = Thêm một máy từ xa trước khi lấy lịch sử.
commands-fetch-500-more-commits = Tải về thêm 500 commit
commands-fetch-all-history = Tải về toàn bộ lịch sử
commands-download-filtered-objects = Tải về đối tượng đã lọc
commands-this-repository-already-has-complete-history = Kho mã này đã có lịch sử hoàn chỉnh.
commands-choose-how-much-to-download-full = Chọn số lượng muốn tải về. Lịch sử đầy đủ hoặc các đối tượng đã lọc có thể lớn.
commands-no-discarded-changes-to-recover = Không có thay đổi bị loại bỏ để khôi phục.
commands-backup = Sao lưu
commands-recover-discarded-changes = Khôi phục thay đổi bị loại bỏ
commands-restores-the-files-and-staging-from = Khôi phục các tệp và trạng thái staging từ bản sao lưu này. Nếu các thay đổi hiện tại của bạn chồng chéo, Git có thể từ chối khôi phục hoặc báo cáo xung đột.
commands-restore = Phục hồi
commands-after = Sau
commands-before = Trước
commands-compare = So sánh
commands-compare-two-versions-of-a-series = So sánh hai phiên bản của một loạt các commit, chẳng hạn như trước và sau một rebase.
commands-no-commits-to-compare = Không có commit để so sánh.
commands-compare-commit-ranges-2 = So sánh phạm vi commit: { $before } → { $after }
commands-search-the-last-200-entries = Tìm kiếm 200 mục cuối
commands-pattern-for-example-psd-or-assets = Mẫu (ví dụ *.psd hoặc assets/**)
commands-track = Theo dõi
commands-track-with-git-lfs = Đi theo với Git LFS
commands-checking-the-local-cache = Đang kiểm tra bộ nhớ tạm cục bộ…
commands-git-lfs-cache = Bộ nhớ đệm Git LFS
commands-git-lfs-found-no-cached-objects = Git LFS không tìm thấy đối tượng đã lưu trong bộ nhớ đệm đủ điều kiện để dọn dẹp.

commands-git-lfs-found-cached-totaling-older =
    { $path }

    { $count ->
       *[other] Git LFS tìm thấy { $count } đối tượng được lưu vào tổng cộng { $size }.
    }
    Các phiên bản cũ hơn có thể cần tải lại các tệp này.

commands-has-no-git-lfs-batch-endpoint =
    { $estimate }

    { $remote } không có điểm cuối Git LFS theo lô để xác minh các bản sao lưu này. Có thể xem lại bộ nhớ đệm tại đây.

commands-before-clearing-the-cache-git-lfs =
    { $estimate }

    Trước khi xóa bộ nhớ đệm, Git LFS kiểm tra xem mọi ứng cử viên đã được sao lưu trên { $remote } hay chưa. Nếu xác minh thất bại, việc dọn dẹp sẽ dừng lại.

commands-review-git-lfs-cache-cleanup-2 = Xem lại dọn dẹp bộ nhớ tạm Git LFS
commands-verify-and-prune = Xác minh và cắt tỉa
commands-more-actions = Nhiều hành động hơn
commands-reset-to-this-commit = Đặt lại { $branch } về commit này
commands-soft-keep-all-changes = Mềm - giữ tất cả các thay đổi
commands-mixed-keep-working-copy-but-reset = Trộn lẫn - giữ bản sao làm việc nhưng đặt lại chỉ mục
commands-hard-discard-all-changes = Cứng - bỏ đi tất cả các thay đổi
commands-reset-to-this-commit-2 = Đặt lại { $branch } về commit này?
commands-hard-reset-throws-away-all-uncommitted = Đặt lại bằng chế độ hard sẽ bỏ tất cả thay đổi chưa commit. Hoàn tác có thể đưa nhánh về vị trí cũ nhưng không thể khôi phục những thay đổi đã bỏ.
commands-reset-hard = Đặt lại cứng
commands-fast-forward-to = Tiếp tục nhanh { $branch } đến { $to }.
commands-merge-into-2 = Hợp nhất { $branch } vào { $into }
commands-rebase-onto = Rebase { $branch } lên { $onto }
commands-push-2 = Đẩy { $branch }
commands-move-to-without-a-merge-commit = Di chuyển { $branch } đến { $to } mà không có commit hợp nhất.
commands-merge-into-git-fast-forwards-when = Hợp nhất { $branch } vào { $into }. Git fast-forward khi có thể.
commands-replay-s-commits-on-top-of = Lặp lại các commit của { $branch } trên { $onto }.
commands-send-to-its-configured-push-destination = Đẩy { $branch } đến đích đẩy đã cấu hình.
commands-runs-in = { " " }Chạy trong { $worktree }.
commands-checks-out-in-this-worktree = { " " }Checkout { $branch } trong worktree này.
commands-updates-the-current-worktree = { " " }Cập nhật worktree hiện tại.
commands-one-of-the-selected-refs-is = Một trong những tham chiếu đã chọn không còn tồn tại.
commands-one-of-the-selected-branches-changed = Một trong những nhánh đã chọn đã thay đổi. Xem lại các nhánh hiện tại và thử lại.
commands-check-out-or-first-to-merge = Kiểm tra { $target } hoặc { $source } trước để sáp nhập hoặc đổi cơ sở chúng.
commands-start-a-pull-request-from-into = Bắt đầu yêu cầu kéo từ { $source } sang { $into }
commands-open-the-pull-request-form-with = Mở biểu mẫu yêu cầu hợp nhất với các nhánh đã chọn này.
commands-branch-actions-2 = Hành động nhánh…
commands-checkout-2 = Chuyển sang { $name }
commands-open-worktree-for = Mở worktree cho { $name }
commands-squash-merge-into = Squash merge { $branch } vào { $into }
commands-interactive-rebase-onto = Interactive Rebase { $branch } lên { $onto }
commands-push-3 = Đẩy { $name }
commands-compare-with-upstream-2 = So sánh với nguồn gốc · { $upstream }
commands-pull-fast-forward-only = Kéo { $name } (chỉ chuyển nhanh)
commands-start-a-pull-request-from = Khởi động yêu cầu kéo từ { $name }
commands-the-hosting-service = dịch vụ lưu trữ
commands-view-pull-request-on = Xem yêu cầu kéo #{ $number } trên { $host }
commands-copy-link-for-pull-request = Sao chép liên kết đến yêu cầu kéo #{ $number }
commands-explain-branch-changes-preview = Giải thích thay đổi của nhánh bằng AI (xem trước)
commands-set-upstream-now-deleted = Thiết lập Upstream (hiện tại là { $upstream }, bị xoá)
commands-set-upstream-now = Thiết lập Upstream (hiện là { $upstream })
commands-create-worktree-from = Tạo worktree từ { $name }
commands-rename-commit = Đổi tên commit
commands-create-tag-here = Tạo tag tại đây
commands-remove-worktree-and-delete = Xóa worktree và xóa { $name }…
commands-delete = Xoá { $name }
commands-delete-2 = Xoá { $n }?
commands-delete-3 = Xóa
commands-the-branch-label-is-removed-you = Nhãn nhánh sẽ bị xóa. Bạn có thể dùng «{ app-undo }» để khôi phục nhãn sau khi xóa.
commands-delete-and = Xoá { $branch } và { $upstream }…
commands-delete-and-2 = Xoá { $branch } và { $upstream }?
commands-the-local-branch-is-removed-undo = Nhánh cục bộ được loại bỏ ({ app-undo } khôi phục nó) và { $upstream } được xóa trên máy chủ từ xa cho tất cả mọi người.
commands-delete-both = Xoá cả hai
commands-delete-from-the-remote = Xóa { $branch } khỏi remote?
commands-this-removes-the-branch-on-the = Điều này sẽ gỡ bỏ nhánh trên máy chủ từ xa cho mọi người.
commands-hide-in-the-graph = Ẩn trong biểu đồ
commands-show-in-the-graph = Hiện trên đồ thị
commands-solo = Đơn lẻ
commands-stop-soloing-this-branch = Dừng việc độc lập nhánh này
commands-pin-to-left = Ghim sang Trái
commands-unpin-from-left = Bỏ ghim khỏi Trái
commands-stop-soloing-all-branches = Dừng tất cả các nhánh đơn
commands-copy-branch-name = Sao chép tên nhánh
commands-copy-commit-sha = Sao chép sha commit
commands-copy-link-to-branch = Sao chép liên kết tới nhánh
commands-checkout-the-commit-at = Checkout commit tại { $name }
commands-stop-solo = Dừng Đơn lẻ
commands-show-annotation = Hiển thị chú thích
commands-this-tag-has-no-annotation = Tag này không có chú thích.
commands-push-to-remote = Đẩy { $name } lên remote
commands-delete-from-remote = Xóa { $name } khỏi remote
commands-delete-from = Xoá { $tag } khỏi { $remote }?
commands-delete-remote-tag = Xóa Tag Remote
commands-this-deletes-the-tag-on-the = Điều này xóa tag trên remote cho mọi người. Tag cục bộ của bạn được giữ lại.
commands-delete-locally = Xoá { $name } ở địa phương
commands-copy-tag-name = Sao chép tên thẻ
commands-copy-link-to-this-tag = Sao chép liên kết đến tag này
commands-cherry-pick-commit = Áp dụng commit đã chọn
commands-revert-commit = Đảo ngược commit
commands-relative-to-parent = Tương đối so với { $number } cha: { $sha }{ $summary }
commands-relative-to-parent-2 = { $action } liên quan đến cha mẹ { $number }?
commands-cherry-pick-merge-against-parent = Áp dụng các thay đổi của merge so với { $number } cha ({ $parent }).
commands-revert-merge-against-parent = Hoàn tác các thay đổi của merge so với { $number } cha ({ $parent }).
commands-cherry-pick = Cherry Pick
commands-revert = Revert
commands-bisect = Bisect
commands-mark-this-commit-good = Đánh dấu commit này là tốt
commands-mark-this-commit-bad = Đánh dấu commit này là xấu
commands-skip-this-commit = Bỏ qua commit này
commands-start-bisect-here-bad = Bắt đầu bi- cắt ở đây (tồi)
commands-known-good-commit-branch-or-tag = Commit, nhánh, hoặc tag đã biết là tốt
commands-start-bisect = Bắt đầu bisect
commands-squash-commits = Gộp { $count } commit
commands-cherry-pick-commits = Áp dụng thay đổi từ { $count } commit
commands-checkout-branch = Chuyển sang nhánh
commands-checkout-this-commit-detached-head = Checkout commit này (detached HEAD)
commands-this-commit = commit này
commands-create-worktree-from-2 = Tạo worktree từ
commands-create-annotated-tag-here = Tạo tag chú thích tại đây
commands-copy-commit-message = Sao chép thông điệp commit
commands-copy-link-to-this-commit = Sao chép liên kết tới bản giao nhận này
commands-create-fixup-commit-for-this-commit = Tạo commit fixup cho commit này
commands-commit-the-currently-staged-changes-as = Commit các thay đổi đã chọn để commit hiện tại như một fixup cho “{ $summary }”?
commands-create-fixup = Tạo Fixup
commands-create-fixup-commit = Tạo commit fixup
commands-rebase-onto-this-commit = Rebase { $branch } lên commit này
commands-edit-commit-history = Chỉnh sửa lịch sử commit
commands-create-patch-from-commit = Tạo patch từ commit
commands-share-a-private-patch = Chia sẻ bản vá riêng
commands-push-and-start-a-pull-request = Đẩy { $branch } và bắt đầu một yêu cầu hợp nhất
commands-compare-commit-against-working-directory = So sánh commit với thư mục làm việc
commands-copy-branch-name-2 = Sao chép tên nhánh: { $name }
commands-pin-to-left-2 = Ghim sang Trái: { $name }
commands-unpin-from-left-2 = Cởi kẹp { $name } từ trái
commands-solo-2 = Đơn lẻ: { $name }
commands-select-a-commit-on-the-checked = Chọn một bản giao trên nhánh đã kiểm tra
commands-interactive-rebase-children-of = Interactive Rebase { $count } con của { $sha }
commands-interactive-rebase-from-here = Interactive Rebase { $branch } từ đây
commands-recompose-commits-with-ai = Tái tạo { $count } commit từ đây với AI
commands-squash-into-the-commit-below = Squash vào commit bên dưới
commands-drop-commit = Xóa commit
commands-move-commit-up = Di chuyển commit lên
commands-move-commit-down = Di chuyển commit xuống
commands-apply-stash = Áp dụng Stash
commands-create-branch-from-stash-2 = Tạo nhánh từ stash…
commands-edit-stash-message = Chỉnh sửa tin nhắn stash
commands-stash-message = Tin nhắn stash
commands-delete-stash = Xóa Stash
commands-delete-this-stash = Xóa stash này?
commands-copy-stash-sha = Sao chép sha stash
commands-apply-stashed-file = Áp dụng tệp đã stash
commands-restore-file-from-this-commit = Phục hồi tập tin từ bản giao nhận này
commands-replace-in-the-working-folder-with = Thay thế { $file } trong thư mục làm việc bằng phiên bản của nó từ { $sha }? Các thay đổi hiện tại của nó được giữ như một bản sao lưu mà bạn có thể khôi phục từ Hành động.
commands-restore-this-file = Phục hồi tập tin này?
commands-unstage = Bỏ chọn
commands-stage = Chọn để commit
commands-stash-file = Stash tệp
commands-discard-changes = Bỏ bỏ thay đổi
commands-discard-unstaged-changes-to-the-rename = Loại bỏ các thay đổi chưa chọn để commit cho { $file }? Việc đổi tên sẽ vẫn ở trạng thái staged. Bạn có thể hoàn tác điều này.
commands-discard-all-changes-to-you-can = Loại bỏ mọi thay đổi trong { $file }? Bạn có thể hoàn tác thao tác này.
commands-discard = Bỏ thay đổi
commands-discard-changes-2 = Loại bỏ thay đổi?
commands-ignore-this-file = Bỏ qua tệp này
commands-ignore-all-files-in = Bỏ qua tất cả tập tin trong "{ $folder }"
commands-ignore-all-files-with-extension = Bỏ qua tất cả tập tin có phần mở rộng { $extension }
commands-ignore = Bỏ qua
commands-ignore-and-stop-tracking = Bỏ qua và dừng theo dõi
commands-track-files-with-git-lfs = Điền { $extension } tập tin với Git LFS
commands-create-patch-from-file-changes = Tạo bản vá từ thay đổi tập tin
commands-delete-file = Xóa tệp
commands-delete-file-2 = Xóa tệp
commands-delete-this-file = Xoá tập tin này?
commands-permanently-delete-from-the-working-directory = Xóa vĩnh viễn { $file } khỏi thư mục làm việc? Nội dung chưa chọn để commit hoặc chưa được theo dõi sẽ bị mất. Các thay đổi đã chọn để commit được giữ lại.
commands-lock-file = Khoá tập tin
commands-unlock-file = Mở khóa tập tin
commands-track-this-extension-and-require-a = Theo dõi phần mở rộng này và yêu cầu khóa
commands-git-lfs = Git LFS
commands-open-in-external-diff-tool = Mở trong công cụ so sánh bên ngoài
commands-open-in-external-merge-tool = Mở trong Công cụ Hợp nhất Bên ngoài
commands-copy-file-path = Sao chép đường dẫn tập tin
commands-stage-files = Tập tin Stage { $count }
commands-unstage-files = Tập tin Unstage { $count }
commands-stash-files = Tập tin Stash { $count }
commands-discard-changes-to-files = Bỏ bỏ những thay đổi cho { $count } tập tin
commands-discard-all-changes-to-files = Loại bỏ mọi thay đổi trong { $count } tệp? Bạn có thể hoàn tác thao tác này.
commands-delete-files = Xoá { $count } tập tin
commands-delete-these-files = Xoá những tập tin này?
commands-permanently-delete-files = Xoá vĩnh viễn { $count } tập tin khỏi thư mục làm việc?
commands-delete-files-2 = Xoá tập tin
commands-copy-file-paths = Sao chép đường dẫn tập tin
commands-copy-file-contents-to-clipboard = Sao chép nội dung tập tin vào bảng tạm
commands-open-in = Mở trong { $editor }
commands-open-file-in-default-program = Mở tập tin trong chương trình mặc định
commands-file-history-2 = Lịch sử tập tin
commands-containing-folder-history = Có lịch sử thư mục
commands-repo-actions = Hành động Kho mã
commands-navigation = Điều hướng
commands-command-palette = Bảng lệnh
commands-ui = UI
commands-fetch-all = Tải về tất cả
commands-pull = Kéo
commands-push = Đẩy
commands-create-branch = Tạo nhánh
commands-checkout = Chuyển sang
commands-switch-branch = đổi nhánh
commands-branch-actions = Hành động nhánh
commands-merge-rebase-fast-forward-compare-branches = merge rebase fast forward so sánh các nhánh kéo thả
commands-create-tag = Tạo thẻ
commands-stash = Cất tạm
commands-stash-and-keep-staged-changes = Cất tạm và giữ các thay đổi đã chọn để commit
commands-stash-untracked-files-only = Chỉ cất tạm các tệp chưa theo dõi
commands-pop-stash = Stash pop
commands-stage-all-changes = Chọn tất cả
commands-unstage-all-changes = Bỏ chọn tất cả
commands-discard-all-changes = Bỏ tất cả thay đổi
commands-reset-hard-all = reset hard đặt lại tất cả
commands-undo = Hoàn tác
commands-redo = Làm lại
commands-focus-commit-message = Tập trung vào tin nhắn commit
commands-view-working-directory-changes-wip = xem các thay đổi thư mục làm việc wip
commands-search-commits = Tìm commit
commands-review-commit-ai-context = Xem lại Ngữ cảnh Commit AI
commands-file-history = lịch sử tập tin
commands-history = Lịch sử
commands-blame = Blame
commands-open-repo-in-vs-code = Mở kho trong VS Code
commands-command-line-console = Bảng điều khiển dòng lệnh
commands-open-external-terminal = Mở trình điều khiển bên ngoài
commands-folder-explorer-finder = Trình tìm kiếm thư mục
commands-open-in-file-manager = Mở trong trình quản lý tập tin
commands-open-in-external-diff-merge-tool = Mở trong công cụ Diff/ Merge bên ngoài
commands-configure-gitflow = Cấu hình Gitflow
commands-configure-lfs = Cấu hình lfs
commands-initialize-lfs-on-this-repo = Bắt đầu LFS trên kho này
commands-prune-lfs-storage = lưu trữ lfs
commands-review-git-lfs-cache-cleanup = Đánh giá dọn dẹp bộ nhớ đệm Git LFS
commands-configure-commit-signing = Cấu hình Ký tên Commit
commands-gpg-ssh-accounts-identity = Danh tính tài khoản gpg ssh
commands-add-remote = Thêm kho từ xa
commands-set-upstream = Thiết lập Upstream
commands-add-a-new-worktree = Thêm một worktree mới
commands-add-submodule = Thêm mô- đun con
commands-compare-commit-ranges = So sánh phạm vi commit
commands-repository-maintenance = Bảo trì kho
commands-go-to-head = Đi đến HEAD
commands-go-to-line = Đi đến dòng
commands-next-change = Thay đổi tiếp theo
commands-previous-change = Thay đổi trước
commands-fetch-more-repository-history = Tải về lịch sử kho mã nhiều hơn
commands-recover-commits-from-reflog = Khôi phục commit từ reflog
commands-clean-up-local-branches = Dọn dẹp nhánh cục bộ
commands-github-gitlab-bitbucket-azure-jira-trello = github gitlab bitbucket azure jira trello kết nối
commands-integrations = Tích hợp
commands-sparse-checkout = Sparse Checkout
commands-new-tab = Thẻ mới
commands-close-tab = Đóng thẻ
commands-reopen-closed-tab = Mở lại thẻ đóng
commands-open-tabs-list = Mở danh sách thẻ
commands-jump-to-the-next-open-tab = Chuyển đến thẻ mở tiếp theo
commands-jump-to-the-previous-open-tab = Nhảy đến thẻ mở trước
commands-move-tab-left = Di chuyển thẻ sang trái
commands-reorder-rearrange = Sắp xếp lại
commands-move-tab-right = Di chuyển thẻ sang phải
commands-select-tab-1 = Chọn thẻ 1
commands-select-tab-2 = Chọn thẻ 2
commands-select-tab-3 = Chọn thẻ 3
commands-select-tab-4 = Chọn thẻ 4
commands-select-tab-5 = Chọn thẻ 5
commands-select-tab-6 = Chọn thẻ 6
commands-select-tab-7 = Chọn thẻ 7
commands-select-tab-8 = Chọn thẻ 8
commands-select-tab-9 = Chọn thẻ 9
commands-open-repo = Mở kho mã
commands-search-for-a-repository-to-open = Tìm kiếm kho để mở
commands-clone-repo = Nhân bản kho mã
commands-init-repo = Tạo kho mã
commands-initialize-create = Khởi tạo tạo
commands-open-workspaces = Mở không gian làm việc
commands-manage-workspaces = Quản lý không gian làm việc
commands-workspace-group-repositories-create-delete-expor = workspace group repositories tạo xóa xuất
commands-open-repo-management = Quản lý kho mở
commands-repositories-favorites-recent-fetch-all-pull = Kho mã yêu thích tải về gần đây tải về tất cả yêu cầu hợp nhất tất cả
commands-open-favorite-repo-1 = Mở Kho mã Yêu thích 1
commands-open-favorite-repo-2 = Mở Kho mã Yêu thích 2
commands-open-favorite-repo-3 = Mở Kho mã Yêu thích 3
commands-open-favorite-repo-4 = Mở Kho mã Yêu thích 4
commands-open-favorite-repo-5 = Mở Kho mã Yêu thích 5
commands-open-favorite-repo-6 = Mở Kho mã Yêu thích 6
commands-open-favorite-repo-7 = Mở Kho mã Yêu thích 7
commands-open-favorite-repo-8 = Mở Kho mã Yêu thích 8
commands-open-favorite-repo-9 = Mở Kho mã Yêu thích 9
commands-toggle-command-palette = Bật/ tắt bảng màu lệnh
commands-toggle-left-panel = Bật/ tắt thanh bên trái
commands-toggle-commit-details-panel = Bật/Tắt Bảng Chi tiết Commit
commands-in-app-terminal-command-line-console = trình điều khiển dòng lệnh trong ứng dụng
commands-toggle-terminal-panel = Bật/Tắt Bảng điều khiển Terminal
commands-new-terminal-tab = Thẻ mới của thiết bị cuối
commands-close-terminal-tab = Đóng thẻ Terminal
commands-next-terminal-tab = Thẻ đầu cuối tiếp theo
commands-previous-terminal-tab = Thẻ đầu cuối trước
commands-select-terminal-tab-1 = Chọn thẻ đầu cuối 1
commands-select-terminal-tab-2 = Chọn thẻ 2 của thiết bị cuối
commands-select-terminal-tab-3 = Chọn thẻ 3 của thiết bị cuối
commands-select-terminal-tab-4 = Chọn thẻ 4 của thiết bị cuối
commands-select-terminal-tab-5 = Chọn thẻ 5 của thiết bị cuối
commands-select-terminal-tab-6 = Chọn thẻ 6 của thiết bị cuối
commands-select-terminal-tab-7 = Chọn thẻ 7 của thiết bị cuối
commands-select-terminal-tab-8 = Chọn thẻ 8 của đầu cuối
commands-select-terminal-tab-9 = Chọn thẻ 9 của thiết bị cuối
commands-increase-zoom = Tăng độ phóng to
commands-decrease-zoom = Giảm độ phóng to
commands-reset-zoom = Đặt lại phóng to
commands-toggle-toolbar-labels = Bật/ tắt thẻ thanh công cụ
commands-toggle-menus-in-title-bar = Bật/ tắt thực đơn trong thanh tiêu đề
commands-switch-theme = Chuyển đổi Chủ đề
commands-switch-to-profile = Chuyển sang Hồ sơ
commands-keyboard-shortcuts = Phím tắt
commands-preferences-options = Tùy chọn preferences
commands-settings = Cài đặt
commands-activity-log = Nhật ký hoạt động
commands-logs = nhật ký
commands-filter-the-left-panel = Lọc thanh bên trái
commands-toggle-full-screen = Bật/Tắt Toàn màn hình
commands-global = Toàn cầu
commands-repository = Kho mã
commands-terminal = Thiết bị đầu cuối
commands-open-a-repository-first = Mở kho trước
commands-open-a-files-changes-first = Mở thay đổi của tập tin trước
commands-external-comparison-of-saved-commits-ranges = Không có sẵn so sánh bên ngoài các commit, phạm vi và stash đã lưu. Sử dụng diff trong ứng dụng cho lựa chọn này.
commands-there-is-no-favorite-repository = Không có kho mã yêu thích { $number }.
commands-editor-ide = trình soạn thảo { $group } ide
commands-open-repo-in = Mở Kho mã trong { $name }
commands-local-branch = nhánh cục bộ
commands-remote-branch = nhánh từ xa
commands-tag = Thẻ
commands-current-choice = hiện tại
commands-workspace = Không gian làm việc
commands-workspace-repositories = { $count } kho mã
commands-local = Cục bộ
commands-remote = Từ xa
commands-branches = Nhánh
commands-tags = Thẻ
commands-files = Tập tin
commands-search-for-commands-and-actions-e = Tìm lệnh và thao tác (ví dụ: Mở kho mã)
commands-search-for-a-branch-to-checkout = Tìm kiếm nhánh để checkout
commands-choose-the-source-branch = Chọn nhánh nguồn
commands-choose-the-target-branch-or-tag = Chọn nhánh hoặc tag đích
commands-search-for-a-file-to-view = Tìm tệp để xem lịch sử / blame của nó
commands-search-for-a-file-to-view-2 = Tìm tệp để xem ai đã làm gì (tức là blame của nó)
commands-search-for-a-theme-to-switch = Tìm một sắc thái để thay đổi
commands-search-for-a-profile-to-switch = Tìm một hồ sơ để chuyển sang
commands-search-for-a-workspace-to-open = Tìm kiếm một không gian làm việc để mở
commands-loading-files = Đang tải tập tin…
commands-no-matches = Không tìm thấy kết quả
commands-filter-shortcuts-f = Phím tắt lọc ({ $menu } + F)
commands-preview-default-for = Xem thử mặc định cho { $command }
commands-reset = Reset
commands-press-keys = Nhấn phím…
commands-click-then-press-the-new-keys = Nhấn, rồi nhấn các phím mới (Esc hủy, Backspace xóa)
commands-same-scope-conflict = Xung đột cùng phạm vi
commands-context-overlap = Trùng lặp ngữ cảnh
commands-available-throughout-gitcraft-including-its-text = Có sẵn trong GitCraft, bao gồm cả các trường văn bản.
commands-available-throughout-gitcraft-when-a-text = Có sẵn trong GitCraft khi một trường văn bản không có tập trung.
commands-requires-an-open-repository-editor-shortcuts = Cần một kho mở. Phím tắt của trình biên tập sẽ được ưu tiên khi bảng điều khiển của chúng xử lý phím.
commands-controls-the-built-in-terminal-for = Điều khiển thiết bị cuối trong kho lưu trữ đang hoạt động.

commands-also-assigned-to =
    { $scope }
    { $hint }

    Cũng được giao cho
    { $others }

commands-no-shortcut = Không có phím tắt
commands-default = Mặc định · { $shortcut }
commands-restore-default = Phục hồi mặc định
commands-cancel = Hủy
commands-default-also-assigned-to = Mặc định cũng được gán cho { $overlaps }
commands-built-in = Tích hợp sẵn
commands-select-a-graph-row = Chọn hàng đồ thị
commands-stage-or-unstage-the-file-in = Chọn hoặc bỏ chọn tệp trong diff
commands-save-file-edits = Lưu sửa đổi tập tin
commands-custom-shortcuts-need-ctrl-alt-or = Phím tắt tùy chỉnh cần Ctrl, Alt, hoặc phím sửa nền tảng (hoặc phím F).
commands-arrow-keys-or-j-k = ↑ / ↓ hoặc J / K
commands-home-end-keys = Home / End
commands-select-the-first-or-last-graph-row = Chọn hàng đầu tiên hoặc cuối cùng đã tải
commands-clear-the-graph-selection-or-close = Xoá sự chọn đồ thị hoặc đóng cửa sổ đang mở
commands-commit-from-the-summary-or-description = Commit từ tóm tắt hoặc mô tả

commands-discard-review-details =
    { $prompt }

    { $items }

commands-discard-inverse-preview =
    Sửa đổi sẽ được áp dụng cho { $file } (+ khôi phục một dòng, - gỡ bỏ một dòng)

    { $changes }

commands-discard-preview-limited = Xem thử đã bị rút ngắn. Hành động bao gồm toàn bộ phần chọn.
commands-select-the-line-in-the-file-editor = Chọn dòng trong trình biên tập tập tin, rồi tiếp theo
commands-insert-a-line-below-or-above-in-the = Chèn một dòng bên dưới hoặc trên trong trình biên tập tập tin
commands-indent-or-outdent-lines-in-the-file = Đóng hoặc mở các dòng trong trình biên tập tập tin
commands-expand-or-shrink-the-selection-in-the = Mở rộng hoặc thu nhỏ vùng chọn trong trình biên tập tập tin

commands-discard-inverse-with-mode =
    Việc loại bỏ các dòng này trong { $file } cũng đảo ngược sự thay đổi chế độ tập tin sau.
    { $mode }

    Các dòng cần khôi phục (+) hoặc gỡ bỏ (-)
    { $changes }
