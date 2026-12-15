# Simplified Chinese. A message missing here shows in English. See docs/TRANSLATING.md.

core-ai-is-not-valid-json-so-gitcraft = { $file } 不是有效的 JSON，因此 GitCraft 没有改动它。
core-ai-claude-codes-settings-are-not-an = Claude Code 的设置不是一个对象。
core-ai-claude-codes-hooks-are-not-an = Claude Code 的钩子不是一个对象。
core-ai-codex-already-runs-another-notify-program = Codex 已在运行另一个通知程序，因此 GitCraft 保留了它。
core-ai-untitled-session = （未命名会话）
core-ai-your-compatible-ai-server = 你的兼容 AI 服务器
# Where AI settings live. Use the translated Preferences window title and AI section name. Other AI messages include this one, and GitCraft offers a button to open the settings when an error mentions it.
core-ai-settings = 偏好设置 > AI
core-ai-choose-a-supported-provider-in-preferences = 请在“{ core-ai-settings }”中选择受支持的提供商。
core-ai-set-the-api-endpoint-url-in = 请在“{ core-ai-settings }”中设置 API 端点 URL。
core-ai-enter-a-complete-http-or-https = 请在“{ core-ai-settings }”中输入完整的 http:// 或 https:// 端点。
core-ai-use-an-http-or-https-endpoint = 请使用不含登录信息或 #片段 的 HTTP 或 HTTPS 端点。API 密钥请单独保存。
core-ai-set-a-default-model-in-preferences = 请在“{ core-ai-settings }”中设置默认模型，或为此功能单独指定模型。
core-ai-expected-a-json-object = 应为 JSON 对象
core-ai-missing-field = 缺少字段“{ $name }”
core-ai-unexpected-field = 意外的字段“{ $name }”
core-ai-expected-an-array = 应为数组
core-ai-expected-text = 应为文本
core-ai-expected-true-or-false = 应为 true 或 false
core-ai-returned-an-invalid-json-answer-try = { $name } 返回了无效的 JSON 回答。请在“{ core-ai-settings }”中换一个模型或响应模式。
core-ai-returned-an-incomplete-answer-try-another = { $name } 返回的回答不完整（{ $error }）。请换一个模型。
core-ai-ai-features-are-turned-off-preferences = AI 功能已关闭（{ core-ai-settings }）。
core-ai-add-your-api-key-in-preferences = 请在“{ core-ai-settings }”中添加你的 { $name } API 密钥。
core-ai-the-model-declined-this-request = 模型拒绝了此请求。
core-ai-the-answer-was-cut-off-try = 回答被截断了。请减少更改后重试。
core-ai-request-failed = 请求失败
core-ai-redirected-the-request-update-the-endpoint = { $name } 重定向了请求。请在“{ core-ai-settings }”中更新端点。
core-ai-the-ai-response-exceeded-its-10 = AI 响应超出了 10 MB 的上限。
core-ai-returned-an-invalid-api-response = { $name } 返回了无效的 API 响应。
core-ai-rejected-the-size-of-the-request = { $name } 拒绝了此大小的请求。
core-ai-rejected-access-check-the-api-key = { $name } 拒绝访问。请在“{ core-ai-settings }”中检查 API 密钥和端点。
core-ai-is-busy-or-its-rate-limit = { $name } 正忙或已达到速率限制。请稍后重试。
# An error from an AI provider. $status is the HTTP status code; $message is the provider's own text.
core-ai-provider-error = { $provider } 错误 { $status }：{ $message }
core-ai-choose-a-response-mode-in-preferences = 请在“{ core-ai-settings }”中选择响应模式。
core-ai-the-answer-was-cut-off-try-2 = 回答被截断了。请减少更改，或提高服务器的输出上限。
core-ai-the-server-could-not-produce-a = 服务器无法生成受支持的响应。请在“{ core-ai-settings }”中选择响应模式。
core-ai-the-server-answered-but-did-not = 服务器有响应，但没有通过连接测试。
core-ai-connected-to-the-selected-model-answered = 已连接到 { $name }，所选模型已成功响应
core-ai-there-are-no-changes-to-describe = 没有可描述的更改。
core-ai-provider-default = 提供商默认
core-ai-provider-model-instructions-first-request =
    提供商 · { $name }
    模型 · { $model }

    指令
    { $instructions }

    首个请求
    { $prompt }
core-ai-the-ai-returned-an-empty-commit = AI 返回了空的提交摘要。请重试，或在“{ core-ai-settings }”中选择其他模型。
core-ai-there-are-no-changes-to-stash = 没有可贮藏的更改。
core-ai-there-are-no-changes-to-tracked = 已跟踪的文件没有可解释的更改。
core-ai-has-no-changes-compared-with = 与 { $base } 相比，{ $branch } 没有更改。
core-ai-there-are-no-changes-to-compose = 没有可组合为提交的更改。
core-ai-there-are-no-tree-changes-to = 没有可重新组合为提交的文件树更改。
core-ai-has-no-changes-compared-with-2 = 与 { $target } 相比，{ $source } 没有更改。
core-ai-was-not-found-install-it-or = 未找到 { $name }。请安装它，或在“{ core-ai-settings }”中选择其可执行文件。
core-ai-run-codex-login-in-a-terminal = 请在终端中运行 `codex login` 并选择 ChatGPT，然后在“{ core-ai-settings }”中重试。
core-ai-run-claude-auth-login-in-a = 请在终端中使用同一个 Claude Code 文件夹运行 `claude auth login`，用你的 Claude 账户登录，然后在“{ core-ai-settings }”中重试。
core-ai-sign-in-with-github-in-preferences = 请在“{ core-ai-settings }”中用 GitHub 登录，或使用同一个 Copilot CLI 文件夹运行 `copilot login`，然后重试。
core-ai-choose-an-absolute-config-folder-in = 请在“{ core-ai-settings }”中选择配置文件夹的绝对路径。
core-ai-choose-an-absolute-executable-path-in = 请在“{ core-ai-settings }”中选择可执行文件的绝对路径。
core-ai-node-js-is-needed-to-run = 运行此 npm 安装需要 Node.js。请安装它，或选择独立的 CLI 可执行文件。
core-ai-choose-the-exe-file-in-preferences = 请在“{ core-ai-settings }”中选择 { $name } 的 .exe 文件。
core-ai-gitcraft-could-not-write-the-response = GitCraft 无法写入响应架构。
core-ai-update-github-copilot-cli-to-use = 请更新 GitHub Copilot CLI，才能在 GitCraft 中使用。
core-ai-could-not-prepare-a-temporary-folder = 无法为 Copilot 登录准备临时文件夹。
core-ai-github-copilot-sign-in-did-not = GitHub Copilot 登录未完成。请重试，或在终端中运行 `copilot login`。
core-ai-could-not-prepare-a-temporary-folder-2 = 无法为查找程序准备临时文件夹。
core-ai-found-a-program-but-it-did = 找到了一个程序，但它没有表明自己是 { $name }。请手动选择其可执行文件。
core-ai-could-not-prepare-a-temporary-folder-3 = 无法为列出模型准备临时文件夹。
core-ai-github-copilot-cli-did-not-return = GitHub Copilot CLI 没有返回模型列表。
core-ai-claude-code-did-not-return-a = Claude Code 没有返回模型列表。请更新 Claude Code，或手动输入模型 ID。
core-ai-codex-did-not-return-a-model = Codex 没有返回模型列表。
core-ai-could-not-separate-local-codex-aliases = 无法将本地 Codex 别名与 ChatGPT 模型区分开。请更新 Codex CLI，或手动输入模型 ID。
core-ai-the-codex-model-list-did-not = Codex 模型列表未能完成。请重新获取。
core-ai-could-not-start = 无法启动 { $name }。
core-ai-could-not-send-a-request-to = 无法向 { $name } 发送请求。
core-ai-did-not-answer-check-your-sign = { $name } 没有响应。请检查登录状态和 CLI 版本。
core-ai-github-copilot-requested-a-tool-during = GitHub Copilot 在纯文本请求中请求了工具。
core-ai-rejected-the-request-check-the-sign = { $name } 拒绝了请求。请检查登录状态、CLI 版本和所选模型。
core-ai-github-copilot-cli-did-not-start = GitHub Copilot CLI 没有启动会话。
core-ai-github-copilot-cli-could-not-configure = GitHub Copilot CLI 无法配置纯文本会话。
core-ai-github-copilot-did-not-return-a = GitHub Copilot 没有返回完整的结构化回答。请减少更改或换一个模型。
core-ai-gitcraft-could-not-create-a-temporary = GitCraft 无法为 AI 请求创建临时文件夹。
core-ai-codex-returned-an-unreadable-response = Codex 返回了无法读取的响应。
core-ai-claude-did-not-return-a-complete = Claude 没有返回完整的结构化回答。请减少更改或换一个模型。
core-ai-your-usage-limit-was-reached-try = 你的 { $name } 用量已达上限。请稍后重试，或在“{ core-ai-settings }”中选择其他提供商。
core-ai-update-to-use-it-with-gitcraft = 请更新 { $name } 以在 GitCraft 中使用，然后在“{ core-ai-settings }”中重试。
core-ai-could-not-finish-the-request-check = { $name } 无法完成请求。请在“{ core-ai-settings }”中检查登录状态和模型。
core-ai-gitcraft-could-not-start = GitCraft 无法启动 { $name }。
core-ai-timed-out-try-again-or-send = { $name } 超时。请重试，或发送较少的更改。
core-ai-gitcraft-could-not-wait-for = GitCraft 无法等待 { $name }。
core-ai-could-not-send-the-ai-prompt = 无法发送 AI 提示。
core-ai-the-ai-process-did-not-receive = AI 进程没有收到完整的提示。
core-ai-could-not-read-the-ai-response = 无法读取 AI 响应。
core-ai-the-ai-process-returned-too-much = AI 进程返回的输出过多。
core-ai-could-not-read-the-selected-changes = 无法读取所选更改作为 AI 上下文。
core-ai-the-ai-file-preview-expired-review = AI 文件预览已过期。发送前请重新审阅文件。
core-ai-invalid-ai-endpoint-url = AI 端点 URL 无效。
core-ai-could-not-locate-the-model-list = 找不到此端点的模型列表。
core-ai-save-your-api-key-first-then = 请先保存你的 { $name } API 密钥，再获取模型。
core-ai-redirected-the-model-request-set-the = { $name } 重定向了模型请求。请将端点设为最终地址。
core-ai-rejected-access-to-the-model-list = { $name } 拒绝访问模型列表。请检查已保存的 API 密钥。
core-ai-does-not-expose-a-model-list = { $name } 在此端点没有提供模型列表。你仍然可以手动输入模型 ID。
core-ai-returned-http-while-listing-models = { $name } 在列出模型时返回了 HTTP { $code }。
core-ai-returned-a-model-list-larger-than = { $name } 返回的模型列表超过 4 MB。
core-ai-did-not-return-a-readable-model = { $name } 没有返回可读取的模型列表。
core-ai-did-not-return-a-model-list = { $name } 没有返回模型列表。你可以手动输入模型 ID。
core-ai-the-model-list-did-not-include = 模型列表没有包含下一页。
core-ai-the-model-server-returned-the-same = 模型服务器两次返回了同一页。
core-ai-the-model-list-exceeded-the-page = 模型列表超出了页数限制。请手动输入模型 ID。
core-ai-could-not-read-codex-config = 无法读取 { $file } 中的 Codex 配置：{ $error }
core-ai-invalid-codex-config = { $file } 中的 Codex 配置不是有效的 TOML，GitCraft 未对其进行修改：{ $error }
