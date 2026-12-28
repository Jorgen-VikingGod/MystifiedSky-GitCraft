# GitCraft's zbus 5.19.0 backport

This is the MIT-licensed [crates.io release of zbus 5.19.0](https://crates.io/crates/zbus/5.19.0).
The archive comes from upstream commit 7518d73db4dbf830ec1c9c43865bf8aeae9a8ffd. Its SHA-256 is
5db4be7c075cb421e4b7ee645541604239bd243ba7c357511f4ff3a74b555907.

The only source change is in src/message/fields.rs. It adapts the behavior of the
[upstream zbus 6.9.0 fix](https://github.com/z-galaxy/zbus/pull/2251) to the 5.19 parser.
The decoder accepts additional header field codes and keeps the checks for recognized fields.

AccessKit, AT-SPI and Craft's Linux platform crate still use zbus 5.
GitCraft's synchronous credential store uses libdbus through dbus-secret-service.
Cargo's lockfile also contains zbus 4 through keyring's optional async backend.
CI checks the enabled dependency graph before allowing the exception for
[RUSTSEC-2026-0724](https://github.com/RustSec/advisory-db/blob/main/crates/zbus/RUSTSEC-2026-0724.md).

GitCraft maintainers can remove this directory, the Cargo patch and the audit
exception once the active dependencies use zbus 6.9.0 or newer and the dormant
zbus 4 entry is gone from Cargo.lock.
