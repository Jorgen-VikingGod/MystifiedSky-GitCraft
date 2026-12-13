# Simplified Chinese. A message missing here shows in English. See docs/TRANSLATING.md.

# A heading over the AI's notes on a merge conflict, with how many there are.
panels-ai-notes = AI 备注（{ $count }）

panels-local-branches = 本地分支
panels-remotes = 远程
panels-worktrees = 工作树
panels-stashes = 贮藏
panels-patches = 补丁
panels-pull-requests = 拉取请求
panels-issues = 议题
panels-teams-and-conflict-prevention = 团队与冲突预防
panels-tags = 标签
panels-submodules = 子模块
panels-sidebar-sections = 侧边栏分区
panels-choose-which-sections-appear-and-set = 选择要显示的分区并设置其顺序。有活动警告时，隐藏的分区可能会重新显示。
panels-move-section =
    { $direction ->
        [up] 上移 { $section }
       *[down] 下移 { $section }
    }
panels-reset-to-default = 恢复默认
panels-done = 完成
panels-collapse-panel-ctrl-j = 折叠面板（Ctrl+J）
panels-agents = 代理
panels-list = 列表
panels-loading = 正在加载…
panels-viewing = 正在查看
panels-customize-sidebar-sections = 自定义侧边栏分区
panels-filter-ctrl-alt-f = 筛选（Ctrl + Alt + f）
panels-clean-up-local-branches = 清理本地分支
# A section heading in the left panel.
panels-local-heading = 本地
panels-add-a-remote = 添加远程
# A section heading in the left panel.
panels-remote-heading = 远程
panels-fetch = 获取 { $remote }
panels-remote-details-for = { $remote } 的远程详情
panels-open-remote = 打开远程：{ $remote }
panels-hide-all-remote-branches = 隐藏 { $remote } 的所有分支
panels-show-all-remote-branches = 显示 { $remote } 的所有分支
panels-remove = 移除 { $remote }
panels-add-a-new-worktree = 添加新工作树
# A section heading in the left panel.
panels-worktrees-heading = 工作树
panels-main-worktree = 主工作树
panels-open-worktree = 打开工作树
panels-lock-worktree = 锁定工作树
panels-unlock-worktree = 解锁工作树
panels-remove-worktree = 移除工作树
panels-remove-worktree-and-delete-branch = 移除工作树并删除分支…
panels-gitflow-settings = Gitflow 设置
panels-start-feature = 开始功能
panels-start-hotfix = 开始热修复
panels-start-release = 开始发布
panels-right-click-to-finish-gitflow =
    { $kind ->
        [feature] 右键点击以完成此功能
        [release] 右键点击以完成此发布
       *[hotfix] 右键点击以完成此热修复
    }
panels-finish = 完成 { $branch }
panels-stop-tracking = 停止跟踪 { $pattern }
panels-another-user = 其他用户
panels-you = 你
panels-locked-by = 已由 { $owner } 锁定
panels-unlock = 解锁 { $file }
panels-force-unlock = 强制解锁
panels-force-unlock-2 = 强制解锁
panels-force-unlock-this-file = 强制解锁此文件？
panels-remove-the-git-lfs-lock-on = 移除 { $file } 上的 Git LFS 锁？
panels-could-not-verify-git-lfs-locks = 无法验证 Git LFS 锁。
panels-no-patterns-tracked-yet-right-click = 还没有跟踪任何模式。右键点击文件即可用 LFS 跟踪其类型。
# A section heading in the left panel.
panels-stashes-heading = 贮藏
# A section heading in the left panel.
panels-patches-heading = 补丁
panels-save-uncommitted-changes-as-a-patch = 将未提交的更改保存为补丁…
panels-apply-a-patch-file = 应用补丁文件…
panels-share-a-private-patch = 分享私有补丁…
# A section heading in the left panel.
panels-teams-heading = 团队
panels-checking-for-conflicts = 正在检查冲突…
panels-conflict-prevention-is-off-for-this = 此仓库已关闭冲突预防。
panels-merge-target = 合并目标  { $target }
panels-last-checked = 上次检查  { $time }
panels-no-conflicts-in-the-committed-changes = 已提交的更改中没有冲突。
panels-potential-conflicts-in-committed-changes-pick = 已提交的更改中可能存在冲突。选择一个文件来比较两端的版本。
panels-compare = 比较
panels-compare-with = 将 { $file } 与 { $target } 比较
panels-compare-2 = 比较 { $file }
# A section heading in the left panel.
panels-tags-heading = 标签
panels-add-submodule = 添加子模块
# A section heading in the left panel.
panels-submodules-heading = 子模块
panels-this-submodule-is-in-sync-with = 此子模块与你的仓库同步。
panels-this-submodule-is-out-of-sync = 此子模块与你的仓库不同步。
panels-your-submodule-directory-has-not-been = 你的子模块目录尚未初始化。
panels-this-submodule-has-a-conflict = 此子模块有冲突。
panels-inspect-submodule = 查看子模块
panels-open-submodule = 打开子模块：{ $path }
panels-initialize = 初始化 { $path }
panels-update = 更新 { $path }
panels-delete-this-submodule = 删除此子模块
panels-remove-2 = 移除
panels-remove-local-changes-must-be-committed = 移除 { $path }？本地更改必须先提交、贮藏或备份。
panels-remove-this-submodule = 移除此子模块？
panels-upstream-gone = 上游已不存在
panels-hide-in-the-graph = 在图表中隐藏
panels-show-in-the-graph = 在图表中显示
panels-the-upstream-branch-no-longer-exists = 上游分支 { $upstream } 在本地已不存在。请使用修剪选项获取，或设置新的上游。
panels-checked-out = 已检出
panels-double-click-to-open-its-worktree = 双击打开其工作树
panels-double-click-to-check-out-and = 双击检出；如果本地分支落后，会快进到最新
panels-double-click-to-checkout = 双击检出
panels-hide-all =
    { $what ->
        [local] 隐藏所有本地分支
        [remote] 隐藏所有远程
       *[tag] 隐藏所有标签
    }
panels-show-all =
    { $what ->
        [local] 显示所有本地分支
        [remote] 显示所有远程
       *[tag] 显示所有标签
    }
panels-local = 本地
panels-remote = 远程
panels-pull-requests-2 = 拉取请求
panels-teams = 团队
panels-expand-panel-ctrl-j = 展开面板（Ctrl+J）
panels-focus-section = 聚焦“{ $section }”分区
panels-restore-sidebar-sections = 恢复侧边栏分区

panels-no-matching-files = 没有匹配的文件。
panels-this-folder-is-empty = 此文件夹为空。
panels-loading-files = 正在加载文件…
panels-all-changes = 所有更改
panels-tracked-changes-only = 仅已跟踪的更改
panels-keep-staged-changes = 保留已暂存的更改
panels-untracked-files-only = 仅未跟踪的文件
panels-include-staged-unstaged-and-untracked-files = 包括已暂存、未暂存和未跟踪的文件。
panels-new-untracked-files-stay-in-the = 新的未跟踪文件保留在工作目录中。
panels-stash-changes-and-new-files-while = 贮藏更改和新文件，同时保留已暂存的更改。
panels-leave-tracked-edits-and-the-index = 保留已跟踪的修改和索引不变。
panels-a-file-with-staged-and-unstaged =
    { "" }
    同时有已暂存和未暂存更改的文件会在两处都计数。
# $overlap is empty or the note about files counted twice, on a line of its own.
panels-discard-summary =
    影响 { $count } 个文件

    已暂存  { $staged }
    未暂存  { $unstaged }
    未跟踪  { $untracked }{ $overlap }

    使用“撤销”或“操作”中的丢弃备份即可恢复文件。
panels-resolve-the-files-to-keep-the = 解决这些文件即可保留重新应用的更改。
panels-stash-pop-stopped-on-conflicts = 弹出贮藏因冲突而停止
panels-stash-apply-stopped-on-conflicts = 应用贮藏因冲突而停止
panels-resolve-the-files-on-the-new = 请在新分支上解决这些文件。
panels-stash-branch-stopped-on-conflicts = 从贮藏创建分支因冲突而停止
panels-pull-completed-with-autostash-conflicts = 拉取已完成，但自动贮藏有冲突
panels-the-upstream-changes-are-on-the = 上游更改已在分支上。请解决 Git 重新应用的本地更改。
panels-other-conflicts-remain = 仍有其他冲突
panels-stash-conflicts-resolved = 贮藏冲突已解决
# While recovering from a conflict, how many of the paths are in each state. $scope is stash or conflict.
panels-recovery-summary =
    { $scope ->
        [stash] 贮藏路径 · { $unresolved } 个未解决 · { $staged } 个已暂存 · { $unstaged } 个未暂存
       *[conflict] 冲突路径 · { $unresolved } 个未解决 · { $staged } 个已暂存 · { $unstaged } 个未暂存
    }
panels-retained-stash = 保留的贮藏 · { $sha } · { $message }
panels-check-stashes-for-the-copy-git = 请在“贮藏”中查看 Git 在冲突后保存的副本。
panels-the-original-stash-is-absent-from = 当前贮藏列表中没有原来的贮藏。
panels-review-resolved-stash-paths = 提交或删除贮藏前，请先审阅 { $count } 个已解决的路径以及其他重新应用的更改。
panels-review-stash = 审阅贮藏
panels-dismiss = 忽略
panels-partially-staged = 部分暂存
panels-partially-staged-2 = { $path }（部分暂存）
panels-partially-staged-this-file-has-staged =
    { "" }
    部分暂存 · 此文件同时有已暂存和未暂存的更改。
panels-collapse-all = 全部折叠
panels-expand-all = 全部展开
panels-file-changes-in-working-directory = 工作目录中有 { $count } 处文件更改
panels-view-changes = 查看更改
panels-back-to-history = 返回历史
panels-move-to-bottom = 移到底部
panels-move-to-right = 移到右侧
panels-recompose-with-ai = 用 AI 重新组合
panels-sorted-by-path-click-to-sort = 按路径排序（点击改为按状态排序）
panels-sorted-by-status-click-to-sort = 按状态排序（点击改为按路径排序）
panels-path = 路径
panels-tree = 树
panels-resolve-the-conflicts-or-abort-the = 丢弃更改前，请先解决冲突或中止操作。
panels-checking-discard = 正在检查要丢弃的更改…
panels-review-discard = 审阅丢弃
panels-discard-all = 全部丢弃
panels-discard-all-changes = 丢弃所有更改？
panels-cannot-preview-discard = 无法预览丢弃
panels-check-again = 再次检查
panels-close = 关闭
panels-pulled-branch = 拉取的分支
panels-stashed-local-changes = 已贮藏的本地更改
panels-current-changes = 当前更改
panels-stashed-changes = 已贮藏的更改
panels-discard-all-changes-2 = 丢弃所有更改
# The branch name is drawn right after this text.
panels-file-changes-on-branch = { $count } 处文件更改，位于
panels-compose-commits-with-ai = 用 AI 组合提交
panels-conflicts-in-progress = 冲突处理中
panels-file-conflicts-were-found = 发现 { $count } 个文件冲突
panels-conflicted-files = 冲突文件（{ $count }）
panels-mark-all-resolved = 全部标记为已解决
panels-current = 当前
panels-incoming = 传入
panels-take-current = 采用当前（{ $branch }）
panels-take-incoming = 采用传入（{ $branch }）
panels-open-in-the-merge-tool = 在合并工具中打开
panels-mark-resolved = 标记为已解决
panels-filter-changed-files = 筛选已更改的文件
panels-clear = 清除
# A file list heading while a filter hides some files.
panels-files-shown-of-total = { $label }（{ $shown }/{ $total }）
panels-unstaged-files = 未暂存的文件
panels-stage-all-including-hidden = 暂存所有更改，包括被筛选隐藏的文件
panels-stage-all = 全部暂存
panels-stage-all-changes = 暂存所有更改
panels-no-unstaged-changes = 没有未暂存的更改
panels-no-unstaged-files-match-the-filter = 没有与筛选条件匹配的未暂存文件
panels-working-directory-clean = 工作目录是干净的
panels-stage-file = 暂存文件
panels-staged-files = 已暂存的文件
panels-unstage-all-including-hidden = 取消暂存所有更改，包括被筛选隐藏的文件
panels-unstage-all = 全部取消暂存
panels-unstage-all-changes = 取消暂存所有更改
panels-unstage-file = 取消暂存文件
panels-no-staged-files-match-the-filter = 没有与筛选条件匹配的已暂存文件
panels-commit = 提交
panels-patch = 补丁
panels-stash = 贮藏
# A check box above the commit message box. The commit button then reads Amend Previous Commit.
panels-amend-previous-commit-option = 修补上一个提交
panels-generate-a-commit-message-with-ai = 用 AI 生成提交说明
panels-review-ai-context = 审阅 AI 上下文…
panels-could-not-generate-a-commit-message = 无法生成提交说明。{ $error }
panels-copy-error = 复制错误
panels-ai-settings = AI 设置
panels-share-your-uncommitted-changes-as-a = 将未提交的更改分享为 .patch 文件，无需推送分支。未跟踪的文件必须先暂存。任何人都可以用 GitCraft 或 git apply 应用它。
panels-stash-title = 贮藏标题
panels-name-the-stash-with-ai = 用 AI 为贮藏命名
panels-commit-options = 提交选项
panels-compose-with-ai = 用 AI 组合
panels-split-your-changes-into-focused-commits = 用 AI 将你的更改拆分为目的明确的提交
panels-explain-the-working-changes-with-ai = 用 AI 解释工作区更改
panels-unavailable = 不可用
panels-git-default-key = Git 默认密钥
panels-off = 关闭
panels-author = 作者 · { $author }
panels-this-amend-keeps-as-the-author = 此次修补保留 { $author } 为作者。
panels-signing = 签名 · { $signing }
panels-effective-git-signing-configuration-for-this =
    此工作树当前生效的 Git 签名配置
    { $signing }
panels-reading-git-identity = 正在读取 Git 身份…
panels-push-after-committing = 提交后推送
panels-co-authors = 共同作者：
panels-adds-a-co-authored-by-line = 为每个人添加一行 Co-authored-by（多人之间用逗号分隔）
panels-name-email = 姓名 <邮箱>, …
panels-skip-git-hooks = 跳过 Git 钩子
panels-add-a-signed-off-by-trailer = 使用你的 Git 身份添加 Signed-off-by 尾注
panels-sign-off-dco = 签署（DCO）
panels-amend-message-only = 仅修补说明
panels-staged-unstaged-stay = 提交 { $staged } 个已暂存 · 保留 { $unstaged } 个未暂存
panels-commit-includes-the-staged-changes-unstaged = 提交包含已暂存的更改。未暂存的修改和未跟踪的文件保留在工作目录中。
panels-scope = 范围
panels-waiting-for-git = 正在等待 Git
panels-no-tracked-changes-for-a-patch = 没有可生成补丁的已跟踪更改
panels-save-patch = 保存补丁
panels-no-changes-in-this-scope = 此范围内没有更改
panels-stash-changes-to-files = 贮藏 { $count } 个文件的更改
panels-resolve-conflicts-to-commit = 解决 { $count } 个冲突后才能提交
panels-commit-and-merge = 提交并合并
panels-no-changes-to-commit = 没有要提交的更改
panels-stage-files-to-commit = 请暂存要提交的文件
panels-type-a-message-to-commit = 请输入提交说明
panels-amend-previous-commit = 修补上一个提交
panels-amend-previous-commit-and-push = 修补上一个提交并推送
panels-commit-changes-to-files = 提交 { $count } 个文件的更改
panels-commit-changes-to-files-and-push = 提交 { $count } 个文件的更改并推送
panels-wait-for-the-running-commit-to = 请等待正在进行的提交完成后再提交。
panels-resolve-and-stage-every-conflicted-file = 提交前请解决并暂存每个冲突文件。
panels-amend-a-published-commit = 修补已发布的提交？
panels-this-commit-is-already-on-its = 此提交已在其上游分支上。修补会更改它的 ID，可能需要强制推送。
panels-amend-commit = 修补提交
panels-filter-visible-files = 筛选可见文件
panels-retry-folder-load = 重新加载文件夹
panels-submodule-at = 子模块位于 { $commit }
panels-this-path-contains-bytes-outside-utf = 此路径包含 UTF-8 以外的字节，无法打开。
panels-loading-commit = 正在加载提交…
# At the top of the commit details, before the short commit SHA.
panels-commit-label = 提交：
panels-copy-commit-sha = 复制提交 SHA
panels-close-esc = 关闭（Esc）
panels-explain-this-commit-with-ai = 用 AI 解释此提交
panels-verified-signature = 已验证的签名
panels-bad-signature = 签名无效
panels-valid-signature-unknown-trust = 签名有效，信任未知
panels-expired-signature = 签名已过期
panels-signature-key-expired = 签名密钥已过期
panels-signature-key-revoked = 签名密钥已吊销
panels-signature-could-not-be-checked = 无法检查签名
# In the commit details, when the commit was written. $date is a formatted date and time.
panels-authored-date = 编写于 { $date }
panels-based-on = 基于
panels-parent = 父提交
# A menu with the other parents of a merge commit.
panels-more-parents = 还有 { $count } 个
panels-compare-with-2 = 比较对象
panels-parent-2 = 父提交 { $number } · { $sha }
panels-delete-reviewed-stash = 删除已审阅的贮藏
panels-delete-the-saved-copy-after-reviewing = 审阅文件后删除保存的副本
panels-resolve-the-conflicts-first = 请先解决冲突
# How many files a commit modified.
panels-modified-count = { $count } 个已修改
# How many files a commit added.
panels-added-count = + { $count } 个已添加
# How many files a commit deleted.
panels-deleted-count = − { $count } 个已删除
panels-files = 文件
panels-include-unchanged-files = 包括未更改的文件
panels-browse-every-file-in-this-commit = 浏览此提交中的所有文件，包括它没有更改的文件
panels-loading-files-2 = 正在加载文件...
panels-no-file-changes-to-show = 没有可显示的文件更改。
panels-the-stash-or-conflict-state-changed = 贮藏或冲突状态已变化。删除前请重新审阅。
panels-delete-the-saved-stash-after-reviewing = 审阅重新应用的文件后，删除保存的贮藏 { $sha }（{ $message }）？
panels-delete-reviewed-stash-2 = 删除已审阅的贮藏？
panels-delete-stash = 删除贮藏
panels-resolve-the-current-conflicts-before-deleting = 删除保存的贮藏前，请先解决当前冲突。
panels-compare-with-upstream = 与上游比较
panels-viewing-diff-between-a-commit-and = 正在查看提交与进行中工作之间的差异
panels-combined-changes = 合并后的更改
panels-viewing-diff-between-2-commits = 正在查看 2 个提交之间的差异
panels-close-comparison-esc = 关闭比较（Esc）
panels-from = 从
panels-to = 到
panels-working-directory = 工作目录
panels-copy = 复制 { $sha }
panels-the-upstream-is-a-local-branch = 上游是一个本地分支。
panels-comparison-uses-a-snapshot-of-fetch = 比较使用的是 { $remote } 的快照。请求时的获取状态：{ $status }
panels-swap-endpoints = 交换两端
# How many files differ between two compared commits.
panels-files-changed = { $count } 个文件已更改
panels-clear-selection-esc = 清除选择（Esc）
panels-selected-commit-actions = 所选提交的操作
panels-interactive-rebase = 交互式变基
panels-drop-commits = 丢弃 { $count } 个提交
panels-commits-selected = 已选择 { $count } 个提交
panels-select-consecutive-commits-to-see-their = 选择连续的提交以查看它们合并后的更改。

panels-commit-summary = 提交摘要
panels-description = 描述
panels-no-spelling-suggestions = 没有拼写建议
