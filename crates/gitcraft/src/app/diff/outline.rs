//! A document-local outline. These are declaration-shaped lines, not resolved symbols.
use super::{FileRevision, Ui};
use regex::Regex;
use std::sync::{LazyLock, mpsc};

#[derive(Default)]
pub struct Outline {
    pub open: bool,
    query: String,
    pending: Option<(FileRevision, mpsc::Receiver<Vec<Symbol>>)>,
    ready: Option<(FileRevision, Vec<Symbol>)>,
    filtered: Vec<usize>,
    filtered_query: Option<String>,
}

struct Symbol {
    line: usize,
    label: String,
    search: String,
}

const LIMIT: usize = 5000;

fn collect(file: &str, text: &str) -> Vec<Symbol> {
    static DECL: LazyLock<Regex> = LazyLock::new(|| {
        Regex::new(
        r"^(?:(?:pub(?:\([^)]*\))?|export|default|async|public|protected|private|static|abstract|unsafe|open|final|sealed|internal|partial|declare|override|virtual|extern|inline)\s+)*(?:(?:fn|def|function\*?|class|struct|enum|namespace|trait|mod|impl|type|interface|record|func|fun|extension|protocol|object|module|sub|union|const|let|var)\s+(?:<[^>]*>\s*|\([^)]*\)\s*)?[\w$]|(?:[\w:<>\[\]*&]+\s+)+[\w$]+\s*\([^;]*\)\s*(?:const\s*)?(?:\{|=>|$))"
    ).expect("outline declaration pattern")
    });
    let md = super::is_markdown(file);
    let mut fence = None;
    let mut symbols = Vec::new();
    for (line, raw) in text.lines().enumerate() {
        let s = raw.trim();
        if s.is_empty() || s.len() > 2048 {
            continue;
        }
        if md {
            if let Some(marker @ ('~' | '\x60')) = s.chars().next() {
                let rest = s.trim_start_matches(marker);
                let count = s.len() - rest.len();
                match fence {
                    Some((open, width)) if marker == open && count >= width && rest.is_empty() => {
                        fence = None
                    }
                    None if count >= 3 && (marker != '\x60' || !rest.contains(marker)) => {
                        fence = Some((marker, count))
                    }
                    _ => {}
                }
                continue;
            }
            let body = s.trim_start_matches('#');
            if fence.is_some()
                || !(1..=6).contains(&(s.len() - body.len()))
                || !body.starts_with(' ')
            {
                continue;
            }
        } else if !DECL.is_match(s) || s.starts_with("return ") || s.starts_with("else ") {
            continue;
        }
        let label = s.chars().take(160).collect::<String>();
        symbols.push(Symbol {
            line,
            search: label.to_lowercase(),
            label,
        });
        if symbols.len() == LIMIT {
            break;
        }
    }
    symbols
}

impl Outline {
    pub fn show(
        &mut self,
        ui: &mut Ui,
        file: &str,
        text: &str,
        revision: FileRevision,
    ) -> Option<usize> {
        if !self.open {
            return None;
        }
        ui.add(
            egui::TextEdit::singleline(&mut self.query)
                .hint_text(tr!("diff-filter-symbols"))
                .char_limit(128),
        );
        if let Some((key, rx)) = &self.pending {
            match rx.try_recv() {
                Ok(symbols) => {
                    if *key == revision {
                        self.ready = Some((revision, symbols));
                        self.filtered_query = None;
                    }
                    self.pending = None;
                }
                Err(mpsc::TryRecvError::Disconnected) => self.pending = None,
                Err(mpsc::TryRecvError::Empty) => {}
            }
        }
        let Some((_, symbols)) = self.ready.as_ref().filter(|(r, _)| *r == revision) else {
            if self.pending.is_none() {
                let (tx, rx) = mpsc::channel();
                self.pending = Some((revision, rx));
                let (file, source, ctx) = (file.to_owned(), text.to_owned(), ui.ctx().clone());
                std::thread::spawn(move || {
                    if tx.send(collect(&file, &source)).is_ok() {
                        ctx.request_repaint();
                    }
                });
            }
            ui.spinner();
            return None;
        };
        if self.filtered_query.as_ref() != Some(&self.query) {
            self.filtered_query = Some(self.query.clone());
            let query = self.query.to_lowercase();
            self.filtered = symbols
                .iter()
                .enumerate()
                .filter_map(|(i, s)| s.search.contains(&query).then_some(i))
                .collect();
        }
        if self.filtered.is_empty() {
            ui.label(tr!("diff-outline-empty"));
        }
        if symbols.len() == LIMIT {
            ui.label(tr!("diff-outline-limit", count = LIMIT));
        }
        let mut jump = None;
        egui::ScrollArea::vertical()
            .id_salt("outline")
            .max_height(140.0)
            .show_rows(
                ui,
                ui.spacing().interact_size.y,
                self.filtered.len(),
                |ui, range| {
                    for &index in &self.filtered[range] {
                        let symbol = &symbols[index];
                        if ui
                            .add(
                                egui::Button::new(tr!(
                                    "diff-outline-entry",
                                    line = symbol.line + 1,
                                    label = symbol.label.as_str()
                                ))
                                .truncate()
                                .frame(false),
                            )
                            .clicked()
                        {
                            jump = Some(symbol.line);
                        }
                    }
                },
            );
        jump
    }
}

#[cfg(test)]
mod tests {
    use super::*;
    #[test]
    fn outline_collects_only_headings_after_complete_closing_fences() {
        let text =
            "~~~~markdown\n~~~\n## Example\n~~~~ trailing\n## Still hidden\n~~~~~\n## Real\n";
        let symbols = collect("page.md", text);
        assert_eq!(symbols.len(), 1);
        assert_eq!(symbols[0].label, "## Real");
    }

    #[test]
    fn headless_outline_rechecks_filter_after_returning_to_cached_revision() {
        let ctx = egui::Context::default();
        let (tx, rx) = mpsc::channel();
        let base = (1, None);
        let draft = (1, Some(1));
        let text = "fn first() {}\nfn second() {}\n";
        let mut outline = Outline {
            open: true,
            ready: Some((base, collect("a.rs", text))),
            pending: Some((draft, rx)),
            query: "first".into(),
            ..Default::default()
        };
        for (revision, query) in [(base, "first"), (draft, "second"), (base, "second")] {
            outline.query = query.into();
            let mut out = ctx.run_ui(egui::RawInput::default(), |ui| {
                outline.show(ui, "a.rs", text, revision);
            });
            out.textures_delta.clear();
        }
        drop(tx);
        assert_eq!(outline.filtered, [1]);
    }

    #[test]
    fn outline_collects_declarations_in_source_order() {
        let text = "// fn skipped()\r\npub(crate) async fn greet() {\r\n  return greet()\r\n}\r\nclass Other {\n  public void Work() {\n  }\n}\n";
        assert_eq!(
            collect("app.rs", text)
                .iter()
                .map(|s| s.line)
                .collect::<Vec<_>>(),
            [1, 4, 5]
        );
        assert_eq!(
            collect("app.py", "async def greet(name):\n    print(name)").len(),
            1
        );
        assert_eq!(
            collect("page.md", "# title\n~~~\n## skip\n~~~\n## section\n").len(),
            2
        );
        assert_eq!(
            collect("many.rs", &"fn a() {}\n".repeat(LIMIT + 1)).len(),
            LIMIT
        );
    }
}
