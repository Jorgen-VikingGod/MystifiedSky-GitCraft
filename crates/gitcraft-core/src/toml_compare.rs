//! Canonical TOML paths for a read-only comparison. Preserve scalar types, empty
//! containers and array order. Bound repeated prefixes in deeply nested tables.
use std::collections::BTreeMap;
use toml_edit::{Item, TableLike, Value};

#[derive(Debug, PartialEq)]
pub enum Problem {
    Invalid,
    Limit,
}

#[derive(Default)]
struct Entries {
    map: BTreeMap<String, String>,
    bytes: usize,
}

impl Entries {
    fn add(&mut self, path: &str, value: String) -> Result<(), Problem> {
        self.bytes += path.len() + value.len();
        if self.bytes > 4 * 1024 * 1024 || self.map.len() >= 50_000 {
            return Err(Problem::Limit);
        }
        self.map.insert(path.to_owned(), value);
        Ok(())
    }

    fn table(&mut self, path: &str, table: &dyn TableLike) -> Result<(), Problem> {
        if table.is_empty() && !path.is_empty() {
            return self.add(path, "{}".into());
        }
        for (key, item) in table.iter() {
            let child = format!("{path}[{}]", serde_json::Value::String(key.into()));
            match item {
                Item::None => continue,
                Item::Table(t) => self.table(&child, t)?,
                Item::ArrayOfTables(rows) => {
                    for (i, t) in rows.iter().enumerate() {
                        self.table(&format!("{child}[{i}]"), t)?;
                    }
                }
                Item::Value(v) => self.value(&child, v)?,
            }
        }
        Ok(())
    }

    fn value(&mut self, path: &str, v: &Value) -> Result<(), Problem> {
        let scalar = match v {
            Value::String(s) => serde_json::Value::String(s.value().clone()).to_string(),
            Value::Integer(n) => n.value().to_string(),
            Value::Float(n) => format!("{:?}", n.value()),
            Value::Boolean(b) => b.value().to_string(),
            Value::Datetime(t) => t.value().to_string(),
            Value::InlineTable(t) => return self.table(path, t),
            Value::Array(a) if a.is_empty() => "[]".into(),
            Value::Array(a) => {
                for (i, value) in a.iter().enumerate() {
                    self.value(&format!("{path}[{i}]"), value)?;
                }
                return Ok(());
            }
        };
        self.add(path, scalar)
    }
}

pub fn entries(text: &str) -> Result<BTreeMap<String, String>, Problem> {
    if text.len() > 1024 * 1024 {
        return Err(Problem::Limit);
    }
    let doc = toml_edit::Document::parse(text).map_err(|_| Problem::Invalid)?;
    let mut out = Entries::default();
    out.table("", doc.as_table())?;
    Ok(out.map)
}

#[cfg(test)]
mod tests {
    use super::*;
    #[test]
    fn toml_paths_preserve_types_and_ignore_formatting() {
        assert_eq!(
            entries("a = { name='abc', n=1_000 }").unwrap(),
            entries("[a]\nn=1000 # note\nname=\"abc\"").unwrap()
        );
        for (a, b) in [
            ("k=1", "k=1.0"),
            ("k=[]", "k={}"),
            ("k=2000-02-02", "k='2000-02-02'"),
            ("'a.b'=1", "a.b=1"),
            ("a=[1,2]", "a=[2,1]"),
        ] {
            assert_ne!(entries(a).unwrap(), entries(b).unwrap());
        }
        assert_eq!(
            entries("[[item]]\nx=2").unwrap(),
            entries("item=[{x=2}]").unwrap()
        );
        assert_eq!(entries("a = "), Err(Problem::Invalid));
    }
    #[test]
    fn repeated_keys_are_bounded() {
        let text = format!(
            "[{}]\n{}",
            "a".repeat(8192),
            (0..600).map(|n| format!("x{n}=1\n")).collect::<String>()
        );
        assert_eq!(entries(&text), Err(Problem::Limit));
    }
}
