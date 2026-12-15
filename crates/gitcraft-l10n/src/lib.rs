//! GitCraft's interface text in the chosen language.
//!
//! Every message lives in a Fluent catalog under `locales/<language>/` (see
//! [Fluent's syntax guide](https://projectfluent.org/fluent/guide/)); English, in `locales/en/`,
//! is the source every other language translates. Code names a message by its id:
//!
//! ```ignore
//! ui.label(tr!("app-pull"));                                      // a &'static str
//! app.toast(true, tr!("core-git-deleted-branches", count = names.len()));  // a String
//! ```
//!
//! A message missing from the chosen language shows in English. Tables built at compile time
//! hold ids wrapped in [`msg!`] and look them up with [`text`] when drawn, so a change of
//! language shows on the next frame.
//!
//! This crate is the only one that uses Fluent; the rest of GitCraft sees [`tr!`], [`msg!`],
//! [`text`], [`format`] and [`Language`]. See `docs/TRANSLATING.md` for adding a message or a
//! language.

use fluent_bundle::concurrent::FluentBundle;
use fluent_bundle::{FluentArgs, FluentResource, FluentValue};
use std::borrow::Cow;
use std::collections::HashMap;
use std::sync::OnceLock;
use std::sync::atomic::{AtomicUsize, Ordering};

mod pseudo;

/// The catalogs, from `build.rs`: (language directory, [(file name, contents)]), sorted.
mod catalogs {
    include!(concat!(env!("OUT_DIR"), "/locales.rs"));
}

/// A plain message: `tr!("id")` is a `&'static str` in the current language. With arguments,
/// `tr!("id", name = value, …)` is a `String`; numbers given as arguments choose plural forms.
#[macro_export]
macro_rules! tr {
    ($id:literal $(,)?) => {
        $crate::text($id)
    };
    ($id:literal, $($name:ident = $value:expr),+ $(,)?) => {{
        #[allow(unused_imports)]
        use $crate::{NumberArg as _, TextArg as _};
        $crate::format($id, [$((stringify!($name), (&$crate::Value(&$value)).arg())),+])
    }};
}

/// A message id kept for later, in a table built at compile time: look it up with [`text`]
/// when it's drawn. Marking the id lets the catalog tests find it.
#[macro_export]
macro_rules! msg {
    ($id:literal) => {
        $id
    };
}

/// Whether some text contains a message made earlier, in any language loaded in this run,
/// whatever the values of the variables named after the id: `mentions!(error, "ai-settings")`
/// or `mentions!(line, "file-mode-changed", old, new)`. Code uses it to recognize its own
/// message, such as an error passed back from another thread, without comparing English text.
/// A variable that chooses a variant can't be matched this way.
#[macro_export]
macro_rules! mentions {
    ($text:expr, $id:literal $(, $name:ident)* $(,)?) => {
        $crate::mentions($text, $id, &[$(stringify!($name)),*])
    };
}

/// Whether some text is exactly a message without variables, in any language loaded in this
/// run: `is_message!(error, "core-git-set-an-upstream-branch-before-pulling")`. Unlike
/// [`mentions!`], a longer text that only contains the message, such as Git output quoting it,
/// doesn't match.
#[macro_export]
macro_rules! is_message {
    ($text:expr, $id:literal $(,)?) => {
        $crate::is_message($text, $id)
    };
}

// Keep the enum, catalog indices and Preferences list in the same order. English is
// the startup default (index zero). Pseudo is available only through --language.
macro_rules! languages {
    ($($language:ident => ($code:literal, $name:literal)),+ $(,)?) => {
        /// A language GitCraft's interface can be shown in.
        #[derive(Clone, Copy, Debug, PartialEq, Eq, Hash)]
        pub enum Language {
            $($language,)+
            /// Accented, expanded English for finding untranslated or clipped text.
            Pseudo,
        }

        impl Language {
            /// The languages Preferences offers, in the order it lists them.
            pub const OFFERED: &[Language] = &[$(Self::$language,)+];
            const ALL: &[Language] = &[$(Self::$language,)+ Self::Pseudo];

            /// The code saved in the language setting and used for the catalog directory.
            pub fn code(self) -> &'static str {
                match self {
                    $(Self::$language => $code,)+
                    Self::Pseudo => "pseudo",
                }
            }

            /// The language's name in its own language, as shown in Preferences.
            pub fn name(self) -> &'static str {
                match self {
                    $(Self::$language => $name,)+
                    Self::Pseudo => "Pseudo",
                }
            }
        }
    };
}

languages! {
    English => ("en", "English"),
    Indonesian => ("id", "Bahasa Indonesia"),
    Czech => ("cs", "Čeština"),
    German => ("de", "Deutsch"),
    Spanish => ("es", "Español"),
    French => ("fr", "Français"),
    Italian => ("it", "Italiano"),
    Hungarian => ("hu", "Magyar"),
    Dutch => ("nl", "Nederlands"),
    Polish => ("pl", "Polski"),
    BrazilianPortuguese => ("pt-BR", "Português (Brasil)"),
    Romanian => ("ro", "Română"),
    Swedish => ("sv", "Svenska"),
    Vietnamese => ("vi", "Tiếng Việt"),
    Turkish => ("tr", "Türkçe"),
    Greek => ("el", "Ελληνικά"),
    Russian => ("ru", "Русский"),
    Ukrainian => ("uk", "Українська"),
    Arabic => ("ar", "العربية"),
    Persian => ("fa", "فارسی"),
    Hindi => ("hi", "हिन्दी"),
    Thai => ("th", "ไทย"),
    Japanese => ("ja", "日本語"),
    SimplifiedChinese => ("zh-Hans", "简体中文"),
    TraditionalChinese => ("zh-Hant", "繁體中文"),
    Korean => ("ko", "한국어"),
}

impl Language {
    /// The language with this setting code (`en`, `es`, …), including `pseudo`.
    pub fn from_code(code: &str) -> Option<Language> {
        Language::ALL.iter().copied().find(|language| language.code().eq_ignore_ascii_case(code))
    }

    /// The offered language for a system language tag, BCP 47 (`es-MX`) or POSIX
    /// (`es_ES.UTF-8`), if GitCraft has one. Chinese follows the script when the tag names
    /// one, then the region: Taiwan, Hong Kong and Macau read Traditional characters, other
    /// regions Simplified.
    pub fn for_tag(tag: &str) -> Option<Language> {
        let tag = tag.split(['.', '@']).next()?.replace('_', "-").to_ascii_lowercase();
        let mut subtags = tag.split('-');
        let language = subtags.next()?;
        // Portuguese has one regional catalog. Older systems use "in" for Indonesian.
        if language == "pt" {
            return Some(Language::BrazilianPortuguese);
        }
        if language == "in" {
            return Some(Language::Indonesian);
        }
        if language == "zh" {
            // The script comes before the region in a tag, so the first match decides.
            // Windows also knows the old zh-CHS and zh-CHT.
            let traditional = subtags
                .find_map(|subtag| match subtag {
                    "hans" | "chs" | "cn" | "sg" | "my" => Some(false),
                    "hant" | "cht" | "tw" | "hk" | "mo" => Some(true),
                    _ => None,
                })
                .unwrap_or(false);
            return Some(if traditional { Language::TraditionalChinese } else { Language::SimplifiedChinese });
        }
        Language::OFFERED.iter().copied().find(|offered| offered.code() == language)
    }

    /// The directory under `locales/` its messages come from.
    fn directory(self) -> &'static str {
        match self {
            Language::Pseudo => "en",
            other => other.code(),
        }
    }

    fn index(self) -> usize {
        self as usize
    }
}

type Bundle = FluentBundle<&'static FluentResource>;

/// One language's messages: its bundle, English's for what it lacks, and every message
/// without arguments already formatted.
struct Catalog {
    language: Language,
    bundle: &'static Bundle,
    plain: HashMap<&'static str, &'static str>,
}

static CURRENT: AtomicUsize = AtomicUsize::new(0);
static CATALOGS: [OnceLock<Catalog>; Language::ALL.len()] = [const { OnceLock::new() }; Language::ALL.len()];

/// Show the interface in `language` from now on. Text drawn each frame follows at once; text
/// kept from before (an open dialog's title, a notification) keeps its language.
pub fn set_language(language: Language) {
    CURRENT.store(language.index(), Ordering::Relaxed);
}

/// The language the interface is shown in.
pub fn language() -> Language {
    Language::ALL[CURRENT.load(Ordering::Relaxed)]
}

/// A plain message in the current language, English if it has no translation. An id no catalog
/// has comes back as itself; the catalog tests keep that from shipping.
pub fn text(id: &'static str) -> &'static str {
    catalog(language()).plain.get(id).copied().unwrap_or(id)
}

/// A plain message in English whatever the interface language, so searches (the command
/// palette, Preferences) also find what people know from English guides.
pub fn english(id: &'static str) -> &'static str {
    catalog(Language::English).plain.get(id).copied().unwrap_or(id)
}

/// A message with arguments in the current language, English if it has no translation.
pub fn format(id: &'static str, args: impl IntoIterator<Item = (&'static str, Arg)>) -> String {
    let mut fluent_args = FluentArgs::new();
    for (name, Arg(value)) in args {
        fluent_args.set(name, value);
    }
    format_in(catalog(language()), id, &fluent_args)
}

/// A message with arguments in the catalog's language, English if it has no translation.
fn format_in(current: &Catalog, id: &'static str, args: &FluentArgs) -> String {
    for catalog in [current, catalog(Language::English)] {
        let Some(pattern) = catalog.bundle.get_message(id).and_then(|message| message.value()) else {
            continue;
        };
        let mut errors = Vec::new();
        let text = catalog.bundle.format_pattern(pattern, Some(args), &mut errors);
        debug_assert!(errors.is_empty(), "message {id}: {errors:?}");
        return mark(current.language, text).into_owned();
    }
    id.to_owned()
}

/// The catalogs to recognize a message in: the current language's, then any other loaded in
/// this run. The catalog a message was written from is always loaded.
fn loaded_catalogs() -> impl Iterator<Item = &'static Catalog> {
    let current = catalog(language());
    std::iter::once(current).chain(CATALOGS.iter().filter_map(OnceLock::get).filter(move |loaded| loaded.language != current.language))
}

/// What [`is_message!`] calls; use the macro, which the catalog tests check.
#[doc(hidden)]
pub fn is_message(text: &str, id: &'static str) -> bool {
    loaded_catalogs().any(|catalog| format_in(catalog, id, &FluentArgs::new()) == text)
}

/// What [`mentions!`] calls; use the macro, which the catalog tests check.
///
/// The text may come from before a change of language, such as a result another thread
/// formatted just as the person picked a new language, so every catalog loaded in this run is
/// tried, the current one first. The catalog a message was written from is always loaded.
#[doc(hidden)]
pub fn mentions(text: &str, id: &'static str, variables: &[&'static str]) -> bool {
    const SLOT: &str = "\u{1}";
    let mut args = FluentArgs::new();
    for name in variables {
        args.set(*name, FluentValue::from(SLOT));
    }
    loaded_catalogs().any(|catalog| {
        let message = format_in(catalog, id, &args);
        let message = message.strip_prefix('⟦').and_then(|message| message.strip_suffix('⟧')).unwrap_or(&message);
        let mut rest = text;
        let mut found = false;
        for part in message.split(SLOT).filter(|part| !part.trim().is_empty()) {
            let Some(at) = rest.find(part) else {
                return false;
            };
            rest = &rest[at + part.len()..];
            found = true;
        }
        found
    })
}

/// A value for a message argument: a number (which also picks the plural form) or text.
pub struct Arg(FluentValue<'static>);

/// What `tr!` wraps each argument in. Numbers become Fluent numbers through [`NumberArg`];
/// anything else that displays becomes text through [`TextArg`]. The method call in `tr!`
/// tries the number conversion first (it needs one reference fewer), so `count = files.len()`
/// selects plural forms while `name = branch` or `error = e` show as text, and nothing is
/// moved, as with `format!`.
#[doc(hidden)]
pub struct Value<'a, T: ?Sized>(pub &'a T);

#[doc(hidden)]
pub trait NumberArg {
    fn arg(&self) -> Arg;
}

#[doc(hidden)]
pub trait TextArg {
    fn arg(&self) -> Arg;
}

impl<T: std::fmt::Display + ?Sized> TextArg for &Value<'_, T> {
    fn arg(&self) -> Arg {
        Arg(FluentValue::from(self.0.to_string()))
    }
}

macro_rules! number_args {
    ($($number:ty),*) => {$(
        impl NumberArg for Value<'_, $number> {
            fn arg(&self) -> Arg {
                Arg(FluentValue::from(*self.0))
            }
        }
        impl NumberArg for Value<'_, &$number> {
            fn arg(&self) -> Arg {
                Arg(FluentValue::from(**self.0))
            }
        }
    )*};
}

number_args!(u8, u16, u32, u64, usize, i8, i16, i32, i64, isize, f32, f64);

fn catalog(language: Language) -> &'static Catalog {
    CATALOGS[language.index()].get_or_init(|| build(language))
}

/// Parse the language's catalogs and format its plain messages, once per run.
fn build(language: Language) -> Catalog {
    let id: unic_langid::LanguageIdentifier = match language.directory() {
        "en" => "en".parse(),
        other => other.parse(),
    }
    .unwrap_or_default();
    let mut bundle: Bundle = FluentBundle::new_concurrent(vec![id]);
    // Keep embedded paths, branch names and numbers in order in right-to-left text.
    bundle.set_use_isolating(matches!(language, Language::Arabic | Language::Persian));
    if language == Language::Pseudo {
        bundle.set_transform(Some(pseudo::transform));
    }
    let resources = resources(language.directory());
    for resource in resources {
        // A message defined twice keeps its first definition; the catalog tests reject it.
        let _ = bundle.add_resource(resource);
    }
    let bundle: &'static Bundle = Box::leak(Box::new(bundle));
    let mut plain = match language {
        Language::English => HashMap::new(),
        _ => catalog(Language::English).plain.clone(),
    };
    for resource in resources {
        for entry in resource.entries() {
            let fluent_syntax::ast::Entry::Message(message) = entry else {
                continue;
            };
            let Some(pattern) = message.value.as_ref() else {
                continue;
            };
            let mut errors = Vec::new();
            let text = bundle.format_pattern(pattern, None, &mut errors);
            if errors.is_empty() {
                let text = match mark(language, text) {
                    Cow::Borrowed(text) => text,
                    Cow::Owned(text) => String::leak(text),
                };
                plain.insert(message.id.name, text);
            }
        }
    }
    Catalog { language, bundle, plain }
}

/// Parse only the selected catalog and its English fallback. Pseudo shares English's
/// resources, but builds its own bundle with a text transform.
fn resources(directory: &str) -> &'static [FluentResource] {
    static PARSED: [OnceLock<Vec<FluentResource>>; catalogs::LOCALES.len()] = [const { OnceLock::new() }; catalogs::LOCALES.len()];
    let Some((index, (_, files))) = catalogs::LOCALES.iter().enumerate().find(|(_, (name, _))| *name == directory) else {
        return &[];
    };
    PARSED[index].get_or_init(|| {
        files
            .iter()
            .map(|(_, source)| FluentResource::try_new((*source).to_owned()).unwrap_or_else(|(partial, _)| partial))
            .collect()
    })
}

/// Pseudo text marks where each message starts and ends.
fn mark(language: Language, text: Cow<'_, str>) -> Cow<'_, str> {
    match language {
        Language::Pseudo => Cow::Owned(format!("⟦{text}⟧")),
        _ => text,
    }
}

/// The message ids and source of every catalog file, for the tests.
#[cfg(test)]
fn catalog_files() -> &'static [(&'static str, &'static [(&'static str, &'static str)])] {
    catalogs::LOCALES
}

#[cfg(test)]
mod tests;
