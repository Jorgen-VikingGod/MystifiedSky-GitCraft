# Spanish. A message missing here shows in English. See docs/TRANSLATING.md.

core-ai-is-not-valid-json-so-gitcraft = { $file } no es JSON válido, así que GitCraft no lo tocó.
core-ai-claude-codes-settings-are-not-an = La configuración de Claude Code no es un objeto.
core-ai-claude-codes-hooks-are-not-an = Los hooks de Claude Code no son un objeto.
core-ai-codex-already-runs-another-notify-program = Codex ya ejecuta otro programa de notificación, así que GitCraft lo dejó como estaba.

core-ai-untitled-session = (sesión sin título)

core-ai-your-compatible-ai-server = tu servidor de IA compatible
core-ai-settings = Preferencias > IA
core-ai-choose-a-supported-provider-in-preferences = Elige un proveedor compatible en { core-ai-settings }.
core-ai-set-the-api-endpoint-url-in = Indica la URL del endpoint de la API en { core-ai-settings }.
core-ai-enter-a-complete-http-or-https = Escribe un endpoint http:// o https:// completo en { core-ai-settings }.
core-ai-use-an-http-or-https-endpoint = Usa un endpoint HTTP o HTTPS sin datos de inicio de sesión ni #fragmento. Guarda la clave de API aparte.
core-ai-set-a-default-model-in-preferences = Elige un modelo predeterminado en { core-ai-settings } o un modelo específico para esta función.
core-ai-expected-a-json-object = Se esperaba un objeto JSON
core-ai-missing-field = Falta el campo '{ $name }'
core-ai-unexpected-field = Campo inesperado '{ $name }'
core-ai-expected-an-array = Se esperaba una lista
core-ai-expected-text = Se esperaba texto
core-ai-expected-true-or-false = Se esperaba true o false
core-ai-returned-an-invalid-json-answer-try = { $name } devolvió una respuesta JSON no válida. Prueba otro modelo u otro modo de respuesta en { core-ai-settings }.
core-ai-returned-an-incomplete-answer-try-another = { $name } devolvió una respuesta incompleta ({ $error }). Prueba otro modelo.
core-ai-ai-features-are-turned-off-preferences = Las funciones de IA están desactivadas ({ core-ai-settings }).
core-ai-add-your-api-key-in-preferences = Añade tu clave de API de { $name } en { core-ai-settings }.
core-ai-the-model-declined-this-request = El modelo rechazó esta solicitud.
core-ai-the-answer-was-cut-off-try = La respuesta se cortó. Prueba con menos cambios.
core-ai-request-failed = la solicitud falló
core-ai-redirected-the-request-update-the-endpoint = { $name } redirigió la solicitud. Actualiza el endpoint en { core-ai-settings }.
core-ai-the-ai-response-exceeded-its-10 = La respuesta de la IA superó su límite de 10 MB.
core-ai-returned-an-invalid-api-response = { $name } devolvió una respuesta de API no válida.
core-ai-rejected-the-size-of-the-request = { $name } rechazó el tamaño de la solicitud.
core-ai-rejected-access-check-the-api-key = { $name } denegó el acceso. Comprueba la clave de API y el endpoint en { core-ai-settings }.
core-ai-is-busy-or-its-rate-limit = { $name } está ocupado o se alcanzó su límite de solicitudes. Vuelve a intentarlo en un momento.
core-ai-provider-error = Error { $status } de { $provider }: { $message }
core-ai-choose-a-response-mode-in-preferences = Elige un modo de respuesta en { core-ai-settings }.
core-ai-the-answer-was-cut-off-try-2 = La respuesta se cortó. Prueba con menos cambios o aumenta el límite de salida de tu servidor.
core-ai-the-server-could-not-produce-a = El servidor no pudo generar una respuesta compatible. Elige un modo de respuesta en { core-ai-settings }.
core-ai-the-server-answered-but-did-not = El servidor respondió, pero no superó la prueba de conexión.
core-ai-connected-to-the-selected-model-answered = Conectado a { $name }: el modelo seleccionado respondió correctamente
core-ai-there-are-no-changes-to-describe = No hay cambios que describir.
core-ai-provider-default = Predeterminado del proveedor
core-ai-provider-model-instructions-first-request =
    Proveedor · { $name }
    Modelo · { $model }

    Instrucciones
    { $instructions }

    Primera solicitud
    { $prompt }
core-ai-the-ai-returned-an-empty-commit = La IA devolvió un resumen de commit vacío. Vuelve a intentarlo o elige otro modelo en { core-ai-settings }.
core-ai-there-are-no-changes-to-stash = No hay cambios que guardar en un stash.
core-ai-there-are-no-changes-to-tracked = No hay cambios en archivos con seguimiento que explicar.
core-ai-has-no-changes-compared-with = { $branch } no tiene cambios respecto a { $base }.
core-ai-there-are-no-changes-to-compose = No hay cambios que componer en commits.
core-ai-there-are-no-tree-changes-to = No hay cambios en el árbol que recomponer en commits.
core-ai-has-no-changes-compared-with-2 = { $source } no tiene cambios respecto a { $target }.

core-ai-was-not-found-install-it-or = No se encontró { $name }. Instálalo o elige su ejecutable en { core-ai-settings }.
core-ai-run-codex-login-in-a-terminal = Ejecuta `codex login` en una terminal y elige ChatGPT; luego vuelve a intentarlo en { core-ai-settings }.
core-ai-run-claude-auth-login-in-a = Ejecuta `claude auth login` en una terminal con la misma carpeta de Claude Code, inicia sesión con tu cuenta de Claude y luego vuelve a intentarlo en { core-ai-settings }.
core-ai-sign-in-with-github-in-preferences = Inicia sesión con GitHub en { core-ai-settings } o ejecuta `copilot login` con la misma carpeta de Copilot CLI, y luego vuelve a intentarlo.
core-ai-choose-an-absolute-config-folder-in = Elige una carpeta de configuración absoluta en { core-ai-settings }.
core-ai-choose-an-absolute-executable-path-in = Elige una ruta de ejecutable absoluta en { core-ai-settings }.
core-ai-node-js-is-needed-to-run = Se necesita Node.js para ejecutar esta instalación de npm. Instálalo o elige el ejecutable independiente de la CLI.
core-ai-choose-the-exe-file-in-preferences = Elige el archivo .exe de { $name } en { core-ai-settings }.
core-ai-gitcraft-could-not-write-the-response = GitCraft no pudo escribir el esquema de la respuesta.
core-ai-update-github-copilot-cli-to-use = Actualiza GitHub Copilot CLI para usarlo con GitCraft.
core-ai-could-not-prepare-a-temporary-folder = No se pudo preparar una carpeta temporal para iniciar sesión en Copilot.
core-ai-github-copilot-sign-in-did-not = El inicio de sesión en GitHub Copilot no terminó. Vuelve a intentarlo o ejecuta `copilot login` en una terminal.
core-ai-could-not-prepare-a-temporary-folder-2 = No se pudo preparar una carpeta temporal para la detección.
core-ai-found-a-program-but-it-did = Se encontró un programa, pero no se identificó como { $name }. Elige su ejecutable manualmente.
core-ai-could-not-prepare-a-temporary-folder-3 = No se pudo preparar una carpeta temporal para listar los modelos.
core-ai-github-copilot-cli-did-not-return = GitHub Copilot CLI no devolvió una lista de modelos.
core-ai-claude-code-did-not-return-a = Claude Code no devolvió una lista de modelos. Actualiza Claude Code o escribe un id de modelo manualmente.
core-ai-codex-did-not-return-a-model = Codex no devolvió una lista de modelos.
core-ai-could-not-separate-local-codex-aliases = No se pudieron separar los alias locales de Codex de los modelos de ChatGPT. Actualiza Codex CLI o escribe un id de modelo manualmente.
core-ai-the-codex-model-list-did-not = La lista de modelos de Codex no terminó. Vuelve a obtenerla.
core-ai-could-not-start = No se pudo iniciar { $name }.
core-ai-could-not-send-a-request-to = No se pudo enviar una solicitud a { $name }.
core-ai-did-not-answer-check-your-sign = { $name } no respondió. Comprueba tu inicio de sesión y la versión de la CLI.
core-ai-github-copilot-requested-a-tool-during = GitHub Copilot pidió una herramienta durante una solicitud solo de texto.
core-ai-rejected-the-request-check-the-sign = { $name } rechazó la solicitud. Comprueba el inicio de sesión, la versión de la CLI y el modelo seleccionado.
core-ai-github-copilot-cli-did-not-start = GitHub Copilot CLI no inició una sesión.
core-ai-github-copilot-cli-could-not-configure = GitHub Copilot CLI no pudo configurar una sesión solo de texto.
core-ai-github-copilot-did-not-return-a = GitHub Copilot no devolvió una respuesta estructurada completa. Prueba con menos cambios o con otro modelo.
core-ai-gitcraft-could-not-create-a-temporary = GitCraft no pudo crear una carpeta temporal para la solicitud de IA.
core-ai-codex-returned-an-unreadable-response = Codex devolvió una respuesta ilegible.
core-ai-claude-did-not-return-a-complete = Claude no devolvió una respuesta estructurada completa. Prueba con menos cambios o con otro modelo.
core-ai-your-usage-limit-was-reached-try = Se alcanzó tu límite de uso de { $name }. Vuelve a intentarlo más tarde o elige otro proveedor en { core-ai-settings }.
core-ai-update-to-use-it-with-gitcraft = Actualiza { $name } para usarlo con GitCraft y luego vuelve a intentarlo en { core-ai-settings }.
core-ai-could-not-finish-the-request-check = { $name } no pudo terminar la solicitud. Comprueba el inicio de sesión y el modelo en { core-ai-settings }.
core-ai-gitcraft-could-not-start = GitCraft no pudo iniciar { $name }.
core-ai-timed-out-try-again-or-send = Se agotó el tiempo de espera de { $name }. Vuelve a intentarlo o envía menos cambios.
core-ai-gitcraft-could-not-wait-for = GitCraft no pudo esperar a { $name }.
core-ai-could-not-send-the-ai-prompt = No se pudo enviar el prompt a la IA.
core-ai-the-ai-process-did-not-receive = El proceso de IA no recibió el prompt completo.
core-ai-could-not-read-the-ai-response = No se pudo leer la respuesta de la IA.
core-ai-the-ai-process-returned-too-much = El proceso de IA devolvió demasiada salida.

core-ai-could-not-read-the-selected-changes = No se pudieron leer los cambios seleccionados para el contexto de IA.
core-ai-the-ai-file-preview-expired-review = La vista previa de archivos para la IA caducó. Vuelve a revisar los archivos antes de enviarlos.

core-ai-invalid-ai-endpoint-url = URL del endpoint de IA no válida.
core-ai-could-not-locate-the-model-list = No se encontró la lista de modelos de este endpoint.
core-ai-save-your-api-key-first-then = Guarda primero tu clave de API de { $name } y luego obtén los modelos.
core-ai-redirected-the-model-request-set-the = { $name } redirigió la solicitud de modelos. Usa la dirección final como endpoint.
core-ai-rejected-access-to-the-model-list = { $name } denegó el acceso a la lista de modelos. Comprueba la clave de API guardada.
core-ai-does-not-expose-a-model-list = { $name } no ofrece una lista de modelos en este endpoint. Aun así puedes escribir un id de modelo manualmente.
core-ai-returned-http-while-listing-models = { $name } devolvió HTTP { $code } al listar los modelos.
core-ai-returned-a-model-list-larger-than = { $name } devolvió una lista de modelos de más de 4 MB.
core-ai-did-not-return-a-readable-model = { $name } no devolvió una lista de modelos legible.
core-ai-did-not-return-a-model-list = { $name } no devolvió una lista de modelos. Puedes escribir un id de modelo manualmente.
core-ai-the-model-list-did-not-include = La lista de modelos no incluía su página siguiente.
core-ai-the-model-server-returned-the-same = El servidor de modelos devolvió la misma página dos veces.
core-ai-the-model-list-exceeded-the-page = La lista de modelos superó el límite de páginas. Escribe un id de modelo manualmente.
core-ai-could-not-read-codex-config = No se pudo leer la configuración de Codex en { $file }: { $error }
core-ai-invalid-codex-config = La configuración de Codex en { $file } no contiene TOML válido, por lo que GitCraft no la modificó: { $error }
