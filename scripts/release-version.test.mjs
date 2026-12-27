import assert from 'node:assert/strict';
import test from 'node:test';
import { nextReleaseVersion } from './release-version.mjs';

test('failed runs and incomplete drafts leave the next version available', () => {
  const published = { tag_name: 'v0.1.80', draft: false };
  assert.equal(nextReleaseVersion('0.1.0', [published]), '0.1.81');
  assert.equal(nextReleaseVersion('0.1.0', [
    { tag_name: 'v0.1.81', draft: true },
    { tag_name: 'gitcraft-draft-52071510714-v0.1.81', draft: true },
    published,
  ]), '0.1.81');
});

test('published previews and stable releases share a numeric version sequence', () => {
  assert.equal(nextReleaseVersion('0.1.0', [
    { tag_name: 'v0.1.9', draft: false, prerelease: false },
    { tag_name: 'v0.1.100', draft: false, prerelease: true },
    { tag_name: 'v0.1.99', draft: false, prerelease: false },
    { tag_name: 'macos-dry-run', draft: false },
  ]), '0.1.101');
});

test('the base version starts the first release and can raise the version floor', () => {
  const releases = [{ tag_name: 'v0.1.80', draft: false }];
  assert.equal(nextReleaseVersion('0.1.0', []), '0.1.0');
  assert.equal(nextReleaseVersion('0.1.85', releases), '0.1.85');
  assert.equal(nextReleaseVersion('0.2.0', releases), '0.2.0');
  assert.throws(() => nextReleaseVersion('0.0.0', releases), /behind the published/);
});

test('release versions retain Windows MSI limits', () => {
  const releases = [{ tag_name: 'v0.1.65535', draft: false }];
  assert.throws(() => nextReleaseVersion('0.1.0', releases), /MSI version limits/);
  assert.throws(() => nextReleaseVersion('0.256.0', []), /MSI version limits/);
  assert.equal(nextReleaseVersion('0.2.0', releases), '0.2.0');
});
