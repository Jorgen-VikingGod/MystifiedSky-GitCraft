import { readFileSync } from 'node:fs';
import { pathToFileURL } from 'node:url';

function parseVersion(version) {
  return /^(?:0|[1-9]\d*)\.(?:0|[1-9]\d*)\.(?:0|[1-9]\d*)$/.test(version ?? '')
    ? version.split('.').map(Number)
    : null;
}

function compareVersions(a, b) {
  return a[0] - b[0] || a[1] - b[1] || a[2] - b[2];
}

function msiVersion([major, minor, patch]) {
  if (major > 255 || minor > 255 || patch > 65535) {
    throw new Error('Release version exceeds Windows MSI version limits. Set a new base version in Cargo.toml.');
  }
  return `${major}.${minor}.${patch}`;
}

export function nextReleaseVersion(baseVersion, releases) {
  const base = parseVersion(baseVersion);
  if (!base) throw new Error('Set a numeric base version in Cargo.toml ([workspace.package]).');

  let latest;
  for (const release of releases) {
    if (release.draft !== false || !release.tag_name.startsWith('v')) continue;
    const version = parseVersion(release.tag_name.slice(1));
    if (version && (!latest || compareVersions(version, latest) > 0)) latest = version;
  }

  if (!latest || compareVersions(base, latest) > 0) return msiVersion(base);

  const [major, minor, patch] = latest;
  if (major !== base[0] || minor !== base[1]) {
    throw new Error(`Base version ${baseVersion} is behind the published ${major}.${minor} series.`);
  }
  return msiVersion([major, minor, patch + 1]);
}

if (process.argv[1] && import.meta.url === pathToFileURL(process.argv[1]).href) {
  const cargo = readFileSync('Cargo.toml', 'utf8');
  const updates = readFileSync('crates/gitcraft-core/src/updates.rs', 'utf8');
  if (!/pub const PUBLIC_KEY: &str = "[^"]+";/.test(updates)) {
    throw new Error('Set the update public key in crates/gitcraft-core/src/updates.rs.');
  }
  const base = /^\[workspace\.package\]\r?\n(?:[^\[\r\n][^\r\n]*\r?\n)*?version = "([^"]+)"/m.exec(cargo)?.[1];
  console.log(nextReleaseVersion(base, JSON.parse(readFileSync(0, 'utf8'))));
}
