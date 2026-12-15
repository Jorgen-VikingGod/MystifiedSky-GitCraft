# Traditional Chinese, as written in Taiwan. A message missing here shows in English. See docs/TRANSLATING.md.

core-ai-is-not-valid-json-so-gitcraft = { $file } 不是有效的 JSON，因此 GitCraft 沒有改動它。
core-ai-claude-codes-settings-are-not-an = Claude Code 的設定不是一個物件。
core-ai-claude-codes-hooks-are-not-an = Claude Code 的掛鉤不是一個物件。
core-ai-codex-already-runs-another-notify-program = Codex 已在執行另一個通知程式，因此 GitCraft 保留了它。
core-ai-untitled-session = （未命名工作階段）
core-ai-your-compatible-ai-server = 你的相容 AI 伺服器
# Where AI settings live. Use the translated Preferences window title and AI section name. Other AI messages include this one, and GitCraft offers a button to open the settings when an error mentions it.
core-ai-settings = 偏好設定 > AI
core-ai-choose-a-supported-provider-in-preferences = 請在「{ core-ai-settings }」中選擇受支援的提供商。
core-ai-set-the-api-endpoint-url-in = 請在「{ core-ai-settings }」中設定 API 端點 URL。
core-ai-enter-a-complete-http-or-https = 請在「{ core-ai-settings }」中輸入完整的 http:// 或 https:// 端點。
core-ai-use-an-http-or-https-endpoint = 請使用不含登入資訊或 #片段 的 HTTP 或 HTTPS 端點。API 金鑰請單獨儲存。
core-ai-set-a-default-model-in-preferences = 請在「{ core-ai-settings }」中設定預設模型，或為此功能單獨指定模型。
core-ai-expected-a-json-object = 應為 JSON 物件
core-ai-missing-field = 缺少欄位「{ $name }」
core-ai-unexpected-field = 意外的欄位「{ $name }」
core-ai-expected-an-array = 應為陣列
core-ai-expected-text = 應為文字
core-ai-expected-true-or-false = 應為 true 或 false
core-ai-returned-an-invalid-json-answer-try = { $name } 傳回了無效的 JSON 回答。請在「{ core-ai-settings }」中換一個模型或響應模式。
core-ai-returned-an-incomplete-answer-try-another = { $name } 傳回的回答不完整（{ $error }）。請換一個模型。
core-ai-ai-features-are-turned-off-preferences = AI 功能已關閉（{ core-ai-settings }）。
core-ai-add-your-api-key-in-preferences = 請在「{ core-ai-settings }」中新增你的 { $name } API 金鑰。
core-ai-the-model-declined-this-request = 模型拒絕了此請求。
core-ai-the-answer-was-cut-off-try = 回答被截斷了。請減少更改後重試。
core-ai-request-failed = 請求失敗
core-ai-redirected-the-request-update-the-endpoint = { $name } 重新導向了請求。請在「{ core-ai-settings }」中更新端點。
core-ai-the-ai-response-exceeded-its-10 = AI 響應超出了 10 MB 的上限。
core-ai-returned-an-invalid-api-response = { $name } 傳回了無效的 API 響應。
core-ai-rejected-the-size-of-the-request = { $name } 拒絕了此大小的請求。
core-ai-rejected-access-check-the-api-key = { $name } 拒絕存取。請在「{ core-ai-settings }」中檢查 API 金鑰和端點。
core-ai-is-busy-or-its-rate-limit = { $name } 正忙或已達到速率限制。請稍後重試。
# An error from an AI provider. $status is the HTTP status code; $message is the provider's own text.
core-ai-provider-error = { $provider } 錯誤 { $status }：{ $message }
core-ai-choose-a-response-mode-in-preferences = 請在「{ core-ai-settings }」中選擇響應模式。
core-ai-the-answer-was-cut-off-try-2 = 回答被截斷了。請減少更改，或提高伺服器的輸出上限。
core-ai-the-server-could-not-produce-a = 伺服器無法產生受支援的響應。請在「{ core-ai-settings }」中選擇響應模式。
core-ai-the-server-answered-but-did-not = 伺服器有響應，但沒有透過連線測試。
core-ai-connected-to-the-selected-model-answered = 已連線到 { $name }，所選模型已成功響應
core-ai-there-are-no-changes-to-describe = 沒有可描述的更改。
core-ai-provider-default = 提供商預設
core-ai-provider-model-instructions-first-request =
    提供商 · { $name }
    模型 · { $model }

    指令
    { $instructions }

    首個請求
    { $prompt }
core-ai-the-ai-returned-an-empty-commit = AI 傳回了空的提交摘要。請重試，或在「{ core-ai-settings }」中選擇其他模型。
core-ai-there-are-no-changes-to-stash = 沒有可貯藏的更改。
core-ai-there-are-no-changes-to-tracked = 已追蹤的檔案沒有可解釋的更改。
core-ai-has-no-changes-compared-with = 與 { $base } 相比，{ $branch } 沒有更改。
core-ai-there-are-no-changes-to-compose = 沒有可組合為提交的更改。
core-ai-there-are-no-tree-changes-to = 沒有可重新組合為提交的檔案樹更改。
core-ai-has-no-changes-compared-with-2 = 與 { $target } 相比，{ $source } 沒有更改。
core-ai-was-not-found-install-it-or = 未找到 { $name }。請安裝它，或在「{ core-ai-settings }」中選擇其可執行檔案。
core-ai-run-codex-login-in-a-terminal = 請在終端機中執行 `codex login` 並選擇 ChatGPT，然後在「{ core-ai-settings }」中重試。
core-ai-run-claude-auth-login-in-a = 請在終端機中使用同一個 Claude Code 資料夾執行 `claude auth login`，用你的 Claude 帳戶登入，然後在「{ core-ai-settings }」中重試。
core-ai-sign-in-with-github-in-preferences = 請在「{ core-ai-settings }」中用 GitHub 登入，或使用同一個 Copilot CLI 資料夾執行 `copilot login`，然後重試。
core-ai-choose-an-absolute-config-folder-in = 請在「{ core-ai-settings }」中選擇設定資料夾的絕對路徑。
core-ai-choose-an-absolute-executable-path-in = 請在「{ core-ai-settings }」中選擇可執行檔案的絕對路徑。
core-ai-node-js-is-needed-to-run = 執行此 npm 安裝需要 Node.js。請安裝它，或選擇獨立的 CLI 可執行檔案。
core-ai-choose-the-exe-file-in-preferences = 請在「{ core-ai-settings }」中選擇 { $name } 的 .exe 檔案。
core-ai-gitcraft-could-not-write-the-response = GitCraft 無法寫入響應架構。
core-ai-update-github-copilot-cli-to-use = 請更新 GitHub Copilot CLI，才能在 GitCraft 中使用。
core-ai-could-not-prepare-a-temporary-folder = 無法為 Copilot 登入準備臨時資料夾。
core-ai-github-copilot-sign-in-did-not = GitHub Copilot 登入未完成。請重試，或在終端機中執行 `copilot login`。
core-ai-could-not-prepare-a-temporary-folder-2 = 無法為查詢程式準備臨時資料夾。
core-ai-found-a-program-but-it-did = 找到了一個程式，但它沒有表明自己是 { $name }。請手動選擇其可執行檔案。
core-ai-could-not-prepare-a-temporary-folder-3 = 無法為列出模型準備臨時資料夾。
core-ai-github-copilot-cli-did-not-return = GitHub Copilot CLI 沒有傳回模型列表。
core-ai-claude-code-did-not-return-a = Claude Code 沒有傳回模型列表。請更新 Claude Code，或手動輸入模型 ID。
core-ai-codex-did-not-return-a-model = Codex 沒有傳回模型列表。
core-ai-could-not-separate-local-codex-aliases = 無法將本地 Codex 別名與 ChatGPT 模型區分開。請更新 Codex CLI，或手動輸入模型 ID。
core-ai-the-codex-model-list-did-not = Codex 模型列表未能完成。請重新取得。
core-ai-could-not-start = 無法啟動 { $name }。
core-ai-could-not-send-a-request-to = 無法向 { $name } 傳送請求。
core-ai-did-not-answer-check-your-sign = { $name } 沒有響應。請檢查登入狀態和 CLI 版本。
core-ai-github-copilot-requested-a-tool-during = GitHub Copilot 在純文字請求中請求了工具。
core-ai-rejected-the-request-check-the-sign = { $name } 拒絕了請求。請檢查登入狀態、CLI 版本和所選模型。
core-ai-github-copilot-cli-did-not-start = GitHub Copilot CLI 沒有啟動工作階段。
core-ai-github-copilot-cli-could-not-configure = GitHub Copilot CLI 無法設定純文字工作階段。
core-ai-github-copilot-did-not-return-a = GitHub Copilot 沒有傳回完整的結構化回答。請減少更改或換一個模型。
core-ai-gitcraft-could-not-create-a-temporary = GitCraft 無法為 AI 請求建立臨時資料夾。
core-ai-codex-returned-an-unreadable-response = Codex 傳回了無法讀取的響應。
core-ai-claude-did-not-return-a-complete = Claude 沒有傳回完整的結構化回答。請減少更改或換一個模型。
core-ai-your-usage-limit-was-reached-try = 你的 { $name } 用量已達上限。請稍後重試，或在「{ core-ai-settings }」中選擇其他提供商。
core-ai-update-to-use-it-with-gitcraft = 請更新 { $name } 以在 GitCraft 中使用，然後在「{ core-ai-settings }」中重試。
core-ai-could-not-finish-the-request-check = { $name } 無法完成請求。請在「{ core-ai-settings }」中檢查登入狀態和模型。
core-ai-gitcraft-could-not-start = GitCraft 無法啟動 { $name }。
core-ai-timed-out-try-again-or-send = { $name } 超時。請重試，或傳送較少的更改。
core-ai-gitcraft-could-not-wait-for = GitCraft 無法等待 { $name }。
core-ai-could-not-send-the-ai-prompt = 無法傳送 AI 提示。
core-ai-the-ai-process-did-not-receive = AI 程序沒有收到完整的提示。
core-ai-could-not-read-the-ai-response = 無法讀取 AI 響應。
core-ai-the-ai-process-returned-too-much = AI 程序傳回的輸出過多。
core-ai-could-not-read-the-selected-changes = 無法讀取所選更改作為 AI 上下文。
core-ai-the-ai-file-preview-expired-review = AI 檔案預覽已過期。傳送前請重新審閱檔案。
core-ai-invalid-ai-endpoint-url = AI 端點 URL 無效。
core-ai-could-not-locate-the-model-list = 找不到此端點的模型列表。
core-ai-save-your-api-key-first-then = 請先儲存你的 { $name } API 金鑰，再取得模型。
core-ai-redirected-the-model-request-set-the = { $name } 重新導向了模型請求。請將端點設為最終位址。
core-ai-rejected-access-to-the-model-list = { $name } 拒絕存取模型列表。請檢查已儲存的 API 金鑰。
core-ai-does-not-expose-a-model-list = { $name } 在此端點沒有提供模型列表。你仍然可以手動輸入模型 ID。
core-ai-returned-http-while-listing-models = { $name } 在列出模型時傳回了 HTTP { $code }。
core-ai-returned-a-model-list-larger-than = { $name } 傳回的模型列表超過 4 MB。
core-ai-did-not-return-a-readable-model = { $name } 沒有傳回可讀取的模型列表。
core-ai-did-not-return-a-model-list = { $name } 沒有傳回模型列表。你可以手動輸入模型 ID。
core-ai-the-model-list-did-not-include = 模型列表沒有包含下一頁。
core-ai-the-model-server-returned-the-same = 模型伺服器兩次傳回了同一頁。
core-ai-the-model-list-exceeded-the-page = 模型列表超出了頁數限制。請手動輸入模型 ID。
core-ai-could-not-read-codex-config = 無法讀取 { $file } 中的 Codex 設定：{ $error }
core-ai-invalid-codex-config = { $file } 中的 Codex 設定不是有效的 TOML，GitCraft 未加以修改：{ $error }
