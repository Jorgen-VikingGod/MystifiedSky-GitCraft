# Simplified Chinese. A message missing here shows in English. See docs/TRANSLATING.md.

core-hosting-use-letters-numbers-hyphens-or-underscores = SSH 密钥名称只能使用字母、数字、连字符或下划线。
core-hosting-an-ssh-passphrase-cannot-contain-line = SSH 密码短语不能包含换行符或 NUL 字符。
core-hosting-already-exists = { $file } 已存在
core-hosting-could-not-generate-the-ssh-key = 无法生成 SSH 密钥。{ $message }
core-hosting-the-ssh-key-was-created-start = SSH 密钥已创建。请启动 SSH 代理以添加它。{ $error }
core-hosting-choose-an-ssh-public-key-file = 请选择 SSH 公钥文件（.pub）。
core-hosting-avatar-response = 头像服务返回了 { $status }。
core-hosting-the-picture-is-too-large = 图片太大。
# Where hosting accounts are connected. Use the translated Preferences window title and Integrations section name.
core-hosting-settings = 偏好设置 > 集成
core-hosting-unlock-your-login-keychain-and-allow = 请解锁登录钥匙串，并允许 GitCraft 访问它。
core-hosting-check-access-to-windows-credential-manager = 请检查对 Windows 凭据管理器的访问权限，并登录你的 Windows 会话。
core-hosting-start-and-unlock-a-secret-service = 请在桌面会话中启动并解锁 Secret Service 密钥环。
core-hosting-gitcraft-could-not-access-the-system = GitCraft 无法访问系统凭据存储。{ $advice }（{ $error }）
core-hosting-unknown-integration = 未知的集成
core-hosting-this-service = 此服务
core-hosting-enter-the-public-https-url-of = 请输入你的 Forgejo 实例的公共 HTTPS URL。
core-hosting-forgejo-did-not-accept-the-token = Forgejo 不接受该令牌。请在该实例的“设置 > 应用”中生成个人访问令牌。
core-hosting-the-address-did-not-return-a = 该地址没有返回 Forgejo 账户。请检查实例 URL，包括其代理路径。
core-hosting-connect-first-preferences-integrations = 请先连接 { $service }（{ core-hosting-settings }）。
core-hosting-the-integration-sign-in-was-refreshed = 集成登录已刷新。请重试该操作。
core-hosting-invalid-service-url = 服务 URL 无效
core-hosting-invalid-http-method = HTTP 方法无效
core-hosting-http-scheduler-closed = HTTP 调度器已关闭
core-hosting-the-hosting-service-redirected-this-authenticate = 托管服务重定向了此已认证的请求。请更新其配置的地址；凭据没有被转发。
core-hosting-the-service-did-not-accept-the = 服务不接受这些凭据。请在“{ core-hosting-settings }”中重新连接。
core-hosting-could-not-read-the-hosting-response = 无法读取托管服务的响应。
core-hosting-the-hosting-response-exceeded-its-10 = 托管服务的响应超出了 10 MB 的上限，请缩小查询范围。
# Added after an HTTP 403 error from a hosting service: "403: Forbidden - the token may be missing a permission".
core-hosting-the-token-may-be-missing-a = 令牌可能缺少某项权限
core-hosting-the-request-timed-out = 请求超时。
core-hosting-the-request-contains-an-invalid-address = 请求包含无效的地址或标头。
core-hosting-tls-verification-failed-check-the-server = TLS 验证失败。请检查服务器证书和系统信任存储。
core-hosting-dns-lookup-failed-check-the-server = DNS 查询失败。请检查服务器主机名。
core-hosting-the-proxy-connection-failed-check-the = 代理连接失败。请检查系统代理设置。
core-hosting-the-server-connection-failed-check-the = 服务器连接失败。请检查地址和网络连接。
core-hosting-the-server-response-could-not-be = 无法读取服务器响应。
core-hosting-the-service-is-rate-limited-until = 服务受到速率限制，直到 { $time }。请到时再试。
core-hosting-token-accepted = 令牌已接受
core-hosting-git-credential-manager-timed-out = Git Credential Manager 超时。
core-hosting-does-not-support-browser-sign-in = { $service } 不支持浏览器登录。请使用个人访问令牌。
core-hosting-git-credential-manager-is-unavailable-install = Git Credential Manager 不可用。请为你的平台安装它，或粘贴访问令牌。
core-hosting-the-sign-in-was-cancelled = 登录已取消。
core-hosting-the-github-cli-gh-isnt-installed = 没有安装 GitHub CLI（gh）。
core-hosting-the-github-cli-isnt-signed-in = GitHub CLI 没有登录（请运行 `gh auth login`）。
core-hosting-specify-a-connected-gitea-forgejo-or = 请指定一个已连接的 Gitea、Forgejo 或 Codeberg 服务。
core-hosting-choose-a-server-remote-for-this = 发起拉取请求前，请为此分支选择一个服务器上的远程。
core-hosting-the-upstream-must-point-to-a = 上游必须指向一个分支。
core-hosting-the-push-remote-is-not-a = 推送远程不是受支持的托管服务。
core-hosting-the-repository-service-returned-a-url = 仓库服务返回的 URL 不在配置的 Forgejo API 路径中。
core-hosting-enter-a-github-repository-as-owner = 请以“所有者/仓库”的形式输入 GitHub 仓库。
core-hosting-enter-the-name-of-an-existing = 请输入一个现有目标分支的名称。
core-hosting-enter-a-patch-filename-ending-in = 请输入以 .patch 结尾的补丁文件名，只能使用字母、数字、点、连字符或下划线。
core-hosting-choose-an-active-github-repository-with = 请选择一个可见性为私有的活跃 GitHub 仓库。
core-hosting-github-did-not-confirm-the-signed = GitHub 没有确认已登录的账户。
core-hosting-github-did-not-confirm-the-signed-2 = GitHub 没有确认已登录的账户名称。
core-hosting-github-did-not-confirm-the-repository = GitHub 没有确认仓库身份。
core-hosting-choose-a-private-repository-that-you = 请选择一个你拥有或管理、并且可以写入的私有仓库。
core-hosting-github-did-not-confirm-the-destination = GitHub 没有确认目标分支。
core-hosting-a-file-with-that-name-already = 目标分支上已存在同名文件。
core-hosting-the-signed-in-account-repository-or = 已登录的账户、仓库或分支顶端发生了变化。上传前请重新审阅补丁。
core-hosting-github-accepted-the-request-but-did = GitHub 接受了请求，但没有返回提交链接。重试前请检查目标分支。
core-hosting-connect-a-named-account-to-filter = 连接一个具名账户，才能按作者或审阅者筛选。
core-hosting-choose-a-commit-with-a-full = 请选择一个具有完整 Git 哈希的提交。
core-hosting-pipeline = 流水线 #{ $id }
core-hosting-this-hosting-service-does-not-publish = 此托管服务不通过 GitCraft 发布提交检查。
core-hosting-this-hosting-service-does-not-support = 此托管服务不支持检出拉取请求。
core-hosting-resolve-merge-conflicts-on-the-hosting = 请在托管服务上解决合并冲突。
core-hosting-the-hosting-service-is-checking-mergeability = 托管服务正在检查能否合并。请刷新以再次检查。
core-hosting-the-hosting-service-is-waiting-for = 托管服务正在等待必需的审阅或检查。
core-hosting-the-hosting-service-reports-that-this = 托管服务报告此拉取请求暂时无法合并。
core-hosting-the-merge-request-needs-approval = 此合并请求需要批准。
core-hosting-rebase-the-source-branch-before-merging = 合并前请先变基来源分支。
core-hosting-the-hosting-service-reports-an-unmet = 托管服务报告有未满足的合并要求。请在浏览器中查看。
core-hosting-the-hosting-service-reports-a-blocking = 托管服务报告有阻止合并的检查。请在浏览器中查看。
core-hosting-this-hosting-service-does-not-support-2 = 此托管服务不支持拉取请求。
core-hosting-draft-pull-requests-cannot-be-merged = 草稿拉取请求无法合并。
core-hosting-this-pull-request-is-closed = 此拉取请求已关闭。
core-hosting-the-pull-request-has-no-available = 此拉取请求没有可用的来源仓库或提交。请刷新它，或在浏览器中打开。
core-hosting-the-azure-repository-has-no-project = 此 Azure 仓库没有项目。
core-hosting-invalid-work-item-continuation = 工作项续传标记无效
core-hosting-the-service-returned-a-repeated-work = 服务返回了重复的工作项页面。
core-hosting-set-your-azure-devops-organization-or = 请在“{ core-hosting-settings }”中设置你的 Azure DevOps 组织或集合。
core-hosting-choose-an-issue-tracker = 选择议题跟踪器
core-hosting-this-repositorys-remote-isnt-on-a = 此仓库的远程不在已连接的服务上。
core-hosting-creating-issues-isnt-available-for-this = 此服务不支持创建议题。
core-hosting-not-supported-for-this-service = 此服务不支持
core-hosting-this-pull-request-already-has-a = 此拉取请求已有一个正在运行的合并请求。
core-hosting-stopped-waiting-for-the-rebase-the = 已停止等待变基。服务器可能仍会完成排队的变基；此操作没有发送合并。
core-hosting-the-server-rebase-is-still-running = 服务器上的变基仍在运行。合并前请刷新拉取请求。
core-hosting-the-merge-request-source-or-target = 变基期间合并请求的来源或目标发生了变化。合并前请刷新。
core-hosting-the-server-could-not-rebase-this = 服务器无法变基此合并请求：{ $error }
core-hosting-the-server-did-not-report-a = 服务器没有报告变基完成和来源提交。合并前请刷新。
core-hosting-a-custom-squash-message-requires-the = 自定义压缩说明需要使用“压缩”策略，且不能超过 64 KiB。
core-hosting-the-pull-request-source-is-invalid = 拉取请求的来源无效。合并前请刷新。
core-hosting-this-service-uses-its-configured-server = 此服务使用服务器上配置的默认合并策略。请刷新拉取请求并选择“服务器默认”。
core-hosting-the-server-did-not-confirm-the = 服务器没有确认合并。
core-hosting-choose-a-supported-merge-method = 请选择受支持的合并方式。
core-hosting-merge-cancelled-before-it-was-sent = 合并在发送前已取消。
core-hosting-the-server-has-not-confirmed-the = 服务器尚未确认合并。请刷新拉取请求查看其状态。
core-hosting-this-hosting-service-does-not-support-3 = 此托管服务不支持通过 GitCraft 审阅拉取请求。
# A team asked to review a pull request.
core-hosting-team-reviewer = 团队 { $team }
core-hosting-the-pull-request-must-be-open = 拉取请求必须处于打开状态才能提交审阅。
core-hosting-review-the-selected-line-message-or = 请检查所选的行、说明或审阅者名称，然后重试。
core-hosting-invalid-gitlab-endpoint = GitLab 端点无效。
core-hosting-gitlab-did-not-confirm-the-review = GitLab 没有确认审阅更新。
core-hosting-the-merge-request-must-be-open = 合并请求必须处于打开状态才能提交审阅。
core-hosting-the-review-decision-was-saved-the = 审阅结论已保存，但无法发布摘要评论：{ $error }
core-hosting-gitlab-did-not-return-an-available = GitLab 没有返回可用的差异版本。
core-hosting-the-file-is-no-longer-in = 该文件已不在差异中。
core-hosting-review-comparison-changed = 仓库或拉取请求的比较内容已更改。请在提交审查前先刷新审查内容。
core-hosting-the-pull-request-source-changed-after = 审阅后拉取请求的来源发生了变化。合并前请刷新。
core-hosting-the-hosting-service-has-not-confirmed = 托管服务尚未确认此拉取请求已合并。
core-hosting-the-merged-source-is-different-from = 合并的来源与审阅过的提交不同。删除前请检查该分支。
core-hosting-the-source-branch-cannot-be-safely = 无法安全地识别来源分支。
core-hosting-the-pull-request-is-no-longer = 此拉取请求在审阅过的仓库中已不再处于打开状态。
core-hosting-choose-a-different-existing-target-branch = 请在此仓库中选择另一个现有的目标分支。
core-hosting-the-source-commit-is-unavailable = 来源提交不可用。
core-hosting-the-current-base-commit-is-unavailable = 当前的基础提交不可用。
core-hosting-the-requested-base-commit-is-unavailable = 请求的基础提交不可用。
core-hosting-this-pull-request-cannot-be-retargeted = 无法在这里更改此拉取请求的目标。
core-hosting-the-source-or-a-base-branch = 审阅后来源分支或基础分支发生了变化。请重新审阅拉取请求。
core-hosting-a-connected-service-stopped-unexpectedly-other = 一个已连接的服务意外停止；其他结果仍可使用。
core-hosting-could-not-load-pipeline-details-for = { $service } 无法加载部分合并请求的流水线详情。
core-hosting-doesnt-host-repositories = { $service } 不托管仓库。
core-hosting-doesnt-accept-ssh-keys-from-other = { $service } 不接受来自其他应用的 SSH 密钥；请复制密钥并粘贴到它的页面上。
core-hosting-this-result-cursor-expired-refresh-the = 此结果游标已过期，请刷新集合。
core-hosting-the-collection-exceeded-its-two-minute = 集合超出了两分钟的时限，请刷新集合。
core-hosting-too-many-active-result-cursors-refresh = 活动的结果游标太多，请刷新或缩小集合范围。
core-hosting-this-provider-needs-a-composite-result = 此提供商需要复合结果游标。
core-hosting-the-collection-exceeded-its-two-minute-2 = 集合超出了两分钟的时限，请缩小查询范围。
core-hosting-the-service-exceeded-1000-result-pages = 服务的结果超过 1000 页，请缩小查询范围。
core-hosting-the-service-repeated-a-pagination-url = 服务重复返回了分页 URL，结果可能不完整。
core-hosting-the-collection-exceeded-its-64-mb = 集合超出了 64 MB 的上限，请缩小查询范围。
core-hosting-the-service-changed-its-pagination-format = 服务更改了分页格式。
core-hosting-the-service-returned-a-pagination-url = 服务返回的分页 URL 位于其他主机上；凭据没有被转发。
core-hosting-the-service-repeated-or-exceeded-its = 服务重复返回或超出了结果页数。
core-hosting-the-collection-exceeded-its-two-minute-3 = 集合超出了两分钟的时限，请刷新或缩小查询范围。
core-hosting-the-service-repeated-a-pagination-url-2 = 服务重复返回了分页 URL。
core-hosting-result-cursors-exceeded-their-memory-budget = 结果游标超出了内存上限，请刷新或缩小查询范围。
core-hosting-too-many-active-result-cursors-refresh-2 = 活动的结果游标太多，请在较早的游标过期后刷新集合。
core-hosting-configure-the-server-or-organization-in = 请在“{ core-hosting-settings }”中配置服务器或组织。
core-hosting-missing-hosting-account = 缺少托管账户
# Where to publish a repository: the personal account, listed with organizations.
core-hosting-personal-account = { $name }（个人）
core-hosting-missing-github-account = 缺少 GitHub 账户
core-hosting-missing-gitlab-account = 缺少 GitLab 账户
core-hosting-choose-a-supported-hosting-service = 请选择受支持的托管服务。
# A repository visibility choice.
core-hosting-inherited-from-the-project = 继承自项目
# A repository visibility choice.
core-hosting-private = 私有
# A repository visibility choice.
core-hosting-internal = 内部
# A repository visibility choice.
core-hosting-public = 公开
core-hosting-repository-names-may-contain-letters-numbers = 仓库名称可以包含字母、数字、连字符、下划线和点。
core-hosting-this-destination-does-not-support-the = 此目标不支持所选的仓库可见性。
core-hosting-this-destination-does-not-support-repository = 此目标不支持仓库描述。
core-hosting-choose-a-valid-organization = 请选择有效的组织。
core-hosting-choose-a-valid-gitlab-group = 请选择有效的 GitLab 群组。
core-hosting-the-service-created-the-repository-but = 服务已创建仓库，但没有返回克隆 URL。重试前请检查你的账户。
core-hosting-the-created-repository-returned-an-invalid = 创建的仓库返回了无效的 URL。重试前请检查你的账户。
core-hosting-the-created-repository-returned-an-unexpected = 创建的仓库返回了意外的 URL。重试前请检查你的账户。
core-hosting-the-created-repository-belongs-to-a = 创建的仓库属于另一个 Azure 集合。
core-hosting-the-created-repository-url-is-outside = 创建的仓库 URL 不在配置的 Forgejo 实例中。请检查 Forgejo 的公共 URL 设置。
core-hosting-enter-a-valid-remote-name = 请输入有效的远程名称。
core-hosting-the-checked-out-branch-or-commit = 当前检出的分支或提交发生了变化。发布前请关闭此面板并检查分支。
core-hosting-the-selected-account-workspace-or-project = 所选的账户、工作区或项目已不可用。
core-hosting-check-your-account-for-the-repository =
    { $error }
    重试前请在你的账户中检查该仓库；创建后可能会丢失响应。
# $visibility is public, internal or private.
core-hosting-the-service-created-but-did-not =
    { $visibility ->
        [public] 服务已创建 { $url }，但没有确认所请求的公开可见性。连接或推送前请检查该仓库的访问权限。
        [internal] 服务已创建 { $url }，但没有确认所请求的内部可见性。连接或推送前请检查该仓库的访问权限。
       *[private] 服务已创建 { $url }，但没有确认所请求的私有可见性。连接或推送前请检查该仓库的访问权限。
    }
core-hosting-that-remote-already-exists-choose-another = 该远程已存在。请换一个名称，或使用 URL 选项卡。
core-hosting-the-remote-url-changed-review-it = 远程 URL 已更改。推送前请检查。
core-hosting-the-branch-was-pushed-but-its = 分支已推送，但无法保存其上游：{ $message }
core-hosting-the-hosted-repository-was-created-at = 托管仓库已在 { $url } 创建，但设置没有完成。{ $error }
core-hosting-the-local-repository-was-created-publishing = 本地仓库已创建，但发布没有完成。{ $error }
