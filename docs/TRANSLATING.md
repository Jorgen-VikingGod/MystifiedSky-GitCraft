# Translating GitCraft

GitCraft's interface text lives in [Fluent](https://projectfluent.org/fluent/guide/) catalogs in [crates/gitcraft-l10n/locales](../crates/gitcraft-l10n/locales), one directory per language. English in `locales/en/` is the source text. A message that a language hasn't translated yet shows in English, so a partial translation is safe to ship.

Choose a language under **Preferences > UI Customization > Language**. **System language** uses the first of the system's preferred languages that GitCraft offers. Portuguese uses Brazilian Portuguese (`pt-BR`). Chinese uses Traditional characters for Taiwan, Hong Kong and Macau and Simplified characters elsewhere, unless the system names the script. Commit messages use the Spanish or French spelling dictionary when that interface language is selected and the English dictionary otherwise. Chinese, Japanese and Korean text is never marked.

The initial translations for `ar`, `cs`, `de`, `el`, `fa`, `hi`, `hu`, `id`, `it`, `ja`, `ko`, `nl`, `pl`, `pt-BR`, `ro`, `ru`, `sv`, `th`, `tr`, `uk` and `vi` are machine-assisted. Native speakers can help by checking Git terms and action labels against the English catalog in context. Run `gitcraft --help` to see all language codes, or try one without changing your preferences with `gitcraft --language pt-BR`.

Arabic and Persian use bidirectional text in the existing window layout. Fluent isolates embedded values such as branch names so that punctuation and numbers stay in order. Keep variables in logical reading order. Hindi, Thai, Japanese, Korean and Chinese rely on installed system fonts. On Linux, install Noto Sans Devanagari, Noto Sans Thai or Noto Sans CJK if those characters are missing.

## Where the text is

Each catalog file covers one area of the app:

| File | Text |
| --- | --- |
| `app.ftl` | The window frame, menus, toolbar, tabs, Start screen, notifications, updates and dates |
| `commands.ftl` | The command palette, keyboard shortcuts and context menus |
| `dialogs.ftl` | Shared dialogs: clone, create, open, patches |
| `graph.ftl` | The commit graph and its columns, filters and labels |
| `panels.ftl` | The left panel and the details panel, including the commit message |
| `repo.ftl` | A repository tab: actions and their results, file history and blame, interactive rebase and the merge tool |
| `diff.ftl` | Diffs, the file editor, find and replace |
| `hosting.ftl` | Pull requests, issues, reviews and the Launchpad |
| `workspaces.ftl` | Workspaces and Repository Management |
| `agents.ftl` | Coding agents, worktrees and the terminal |
| `ai.ftl` | AI commit messages, explanations and other AI helpers |
| `prefs.ftl` | Preferences, profiles and external tools |
| `core-git.ftl` | Results and errors of Git operations, from the back end |
| `core-hosting.ftl` | Results and errors from hosting services and accounts |
| `core-ai.ftl` | Errors from AI providers and coding agents |
| `core-system.ftl` | Errors from files, worktrees, updates, launching tools, terminals and settings |

## Add or change text in the code

Every string a person reads in the window goes through a catalog. Text written to the terminal stays in English (see [What stays in English](#what-stays-in-english)).

1. Add the English message to the catalog for the area, with a comment when the meaning isn't obvious from the text alone:

   ```ftl
   # Shown after deleting branches. $count is how many.
   core-git-deleted-branches =
       { $count ->
           [one] Deleted { $count } branch
          *[other] Deleted { $count } branches
       }
   ```

2. Use it in the code. `tr!` and `msg!` are available in every module of both crates.

   | Need | Write |
   | --- | --- |
   | Plain text | `tr!("panels-stash")`, a `&'static str` |
   | Text with values | `tr!("core-git-deleted-branches", count = names.len())`, a `String`. A number chooses the plural form. Anything else that implements `Display` is shown as text. |
   | A table built at compile time | Store `msg!("panels-stash")` and show it with `gitcraft_l10n::text(id)` when drawn, so a change of language shows on the next frame |
   | Search that also matches English | `gitcraft_l10n::english(id)` next to `text(id)` |
   | Recognizing a message made earlier | `gitcraft_l10n::mentions!(&error, "core-ai-settings")`, naming the message's variables after the id: `mentions!(&line, "core-system-file-mode-changed", old, new)`. Both match the message in any language loaded in this run, so a result made just before the language changed still matches |
   | Recognizing a whole message without variables | `gitcraft_l10n::is_message!(&error, "core-git-set-an-upstream-branch-before-pulling")`, which, unlike `mentions!`, doesn't match longer text that only contains it |

3. Run `cargo test --locked -p gitcraft-l10n -- --test-threads=1`. The tests check that every id the code uses is in the English catalog with the same variables, that every English message is used, that every message formats, and that no new English text was left in the code.

Name a message `<file>-<a few words of its English>`, such as `repo-push-rejected`. A message for a different meaning needs a new id even when the English is the same, because translations often differ, for example a noun and a verb. Fix a typo or reword the English without changing the meaning in place. Changing the meaning needs a new id, and the old message must be deleted from every language so translators see the new one as missing.

Write whole sentences. Don't build a sentence from pieces or insert an English word into a message. Pass a stable key and let the message choose the words:

```ftl
# $kind is the reference type: branch or tag.
core-git-enter-a-name =
    { $kind ->
        [branch] Enter a branch name.
       *[tag] Enter a tag name.
    }
```

Name variables for what they hold (`$branch`, `$count`, `$error`), not `$s` or `$value`, because translators see only the names. A phrase shared by several messages can be one message that the others include, as `{ core-ai-settings }` does for "Preferences > AI".

Leave room for longer text. Translations often run a third longer than English. When a place has a long and a short label, choose by measuring the text, as `widgets::section_head_fits` does, not by a width tuned for English. Let text that can't fit end in an ellipsis rather than run under the next control.

Never compare text that a person reads. Code that needs to know what happened compares an enum, an id or a key, or uses `mentions!` or `is_message!` on a message it made, because the text is different in every language. Output from Git is the exception: GitCraft runs Git in English and may match its wording.

## What stays in English

Some text must not be translated. The guard test reads [english-in-code.txt](../crates/gitcraft-l10n/english-in-code.txt) for these, grouped by file with the reason:

- Git's own wording: stash messages, the first commit's message and anything else GitCraft writes into a repository, plus the Git output it reads.
- AI prompts and the context sent with them. The models answer in the language of the request, and commit messages are repository data.
- Product, service and font names, such as GitHub Enterprise Server or Cascadia Code.
- Date format patterns such as `MM/DD/YYYY @ h:mm A`. Month and weekday names are translated in `app.ftl`.
- Terminal output: `--help`, command-line errors and logs.
- The diagnostics report, which maintainers read.

The guard flags a string literal outside test code when it reads as a sentence (a capital letter and two words), when it is passed straight to something that draws it (`RichText::new`, `.label`, `.button`, `.tip`, `widgets::button`, a dialog or a left panel section heading), even as one word, when it is a `format!` string with a word next to its values, such as `"{} files changed"`, or when the code picks it by count, as in `if count == 1 { "file" } else { "files" }`. Plurals belong in the message's variants. Text that reaches the window another way, such as through a variable or a table, is only found by looking: check new screens with `--language pseudo`.

If the guard test names a literal that people read in the window, move it into a catalog. If it is one of the cases above, add it to `english-in-code.txt` under the reason, as `file: start of the text`.

## Translate

1. Copy the English file you want to translate from `locales/en/` to `locales/<code>/`. A message you leave out shows in English.
2. Translate each message's text. Keep the id, the variables and the message references (`{ core-ai-settings }`) as they are. Translator comments explain what a message is for; you don't need to copy them.
3. Give each plural message the categories your language uses. Spanish uses `one`, `many` and `other`, French `one` and `other`, while Chinese uses only `other`. See the [CLDR plural rules](https://www.unicode.org/cldr/charts/latest/supplemental/language_plural_rules.html). Keep the `*` on the default variant, which covers a category you leave out, such as Spanish `many` for round millions. A translation may add a select that English doesn't need, when a count changes another word in your language: Spanish writes `1 preparado` but `2 preparados`, where English has `1 staged` and `2 staged`. When a count would change too many words, a label such as `preparados: { $staged }` avoids the agreement.
4. Keep Git's terms consistent within your language, and record the choices in a glossary comment at the top of your `app.ftl` so the next translator follows them.

### French

French writes about a fifth longer than English, so check the toolbar, the tabs, the left panel headings and Preferences for text that no longer fits. Address the reader as **vous** and write imperatives in that form (Choisissez, Ouvrez). The glossary at the top of `fr/app.ftl` records the Git terms; keep them consistent in every file.

- French uses `one` for 0 and 1 and `other` for the rest. Add `many` only for the round millions the [CLDR plural rules](https://www.unicode.org/cldr/charts/latest/supplemental/language_plural_rules.html) put there, and keep `*` on the default variant.
- French puts a space before `;`, `:`, `!` and `?`, and inside « guillemets ». Use a non-breaking space (U+00A0) so the punctuation never starts a line.
- Translate month and weekday names, but leave the date format patterns such as `MM/DD/YYYY` as they are.

### Chinese

`zh-Hans` (Simplified) and `zh-Hant` (Traditional, as written in Taiwan) are separate catalogs with their own glossaries at the top of `app.ftl`. The two differ in more than characters: Taiwan software uses its own terms, such as 儲存庫 for repository, 簽出 for check out, 重定基底 for rebase and 權杖 for token, distinguishes 套用 (apply) from 應用程式 (application), and writes a column as 欄 and a row as 列.

- A plural message needs no select: write `{ $count } 个文件`. When English words a count of one differently, a numeric variant such as `[1]` keeps that wording.
- Use full-width punctuation in sentences (，。：；？！（）) and a space between Chinese and Latin text or numbers.
- Quote with “ ” in Simplified Chinese and 「 」 in Traditional Chinese, including around a section name such as `“{ core-ai-settings }”`.
- Where English puts a space before a sentence that follows another (`{ " " }`), Chinese leaves it out.
- When you change a message in one script, change it in the other. [OpenCC](https://github.com/BYVoid/OpenCC)'s `s2twp` conversion gives a first draft of Traditional text from Simplified, but check its terms against the `zh-Hant` glossary before you keep it.

Check the result:

```powershell
cargo test --locked -p gitcraft-l10n -- --test-threads=1
cargo test --locked -p gitcraft-l10n translation_coverage -- --nocapture
cargo run --locked -- --language es
cargo run --locked -- --screenshot shot.png --language zh-Hant --shot-view palette
```

Look at long text in the narrowest places: the toolbar, the tabs, the left panel headings and Preferences. Report wording problems with the documentation or translation issue form.

## Add a language

1. Add an entry to `languages!` in [crates/gitcraft-l10n/src/lib.rs](../crates/gitcraft-l10n/src/lib.rs) with its code and its name in its own language. The order of entries determines the order in Preferences. Keep English first. `Language::for_tag` matches a system tag by its language subtag. Add rules there for a catalog with a region or script subtag.
2. Create `locales/<code>/` with at least one translated file.
3. Check the fonts. The bundled fonts cover Latin, Greek and Cyrillic. [fonts.rs](../crates/gitcraft/src/app/fonts.rs) adds the system's CJK fonts and orders the Han forms by the interface language.
4. Optionally add a spelling dictionary in [spelling.rs](../crates/gitcraft/src/app/right/spelling.rs). Put its licence beside it in `assets/dictionaries/`, list it in that folder's README, and add the licence files to both the packager `resources` and the RPM `assets` in [crates/gitcraft/Cargo.toml](../crates/gitcraft/Cargo.toml), so every installer ships them.

The catalog tests fail when a language directory isn't a language GitCraft knows, or when an offered language has no directory.

## Find untranslated text

Run with `--language pseudo` to show every catalog message accented, a third longer and in brackets: `⟦Ƥüüšĥ⟧`. Text that appears plain didn't come from a catalog. A missing closing bracket means the label is cut off.
