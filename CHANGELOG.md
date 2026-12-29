# Changelog

All notable changes to this project are documented here.

The format follows [Keep a Changelog](https://keepachangelog.com/en/1.1.0/),
and this project follows [Semantic Versioning](https://semver.org/).

## [Unreleased]

## [1.3.3] - 2026-12-29

### Security

- Replaced the `postcss-selector-parser` bundled in the npm CLI with `7.1.8`, fixing CVE-2026-144684 (quadratic-time parsing denial of service, fixed in 7.1.8). npm 12.2.3 vendors `7.1.6` through `@npmcli/query`, which declares `^7.0.0`, so the same major is kept.
- Removed the waiver for CVE-2026-144291 (`glob`): the advisory only covers `glob` 14.0.0 to 14.0.5, so the `glob` 13.x that npm bundles is not affected and the scan reports the waiver as stale.

## [1.3.2] - 2026-12-22

### Changed

- Updated [`brace-expansion`](https://github.com/juliangruber/brace-expansion) from [`5.1.4` to `5.1.6`](https://app.renovatebot.com/package-diff?name=brace-expansion&from=5.1.4&to=5.1.6)
- Updated [`grootan-devops/micro-root`](https://github.com/grootan-devops/micro-root) from [`1.2.3` to `1.2.4`](https://github.com/grootan-devops/micro-root/releases/tag/1.2.4)
- Updated [`ip-address`](https://github.com/beaugunderson/ip-address) from [`10.7.7` to `10.7.8`](https://app.renovatebot.com/package-diff?name=ip-address&from=10.7.7&to=10.7.8)
- Updated [`undici`](https://github.com/nodejs/undici) from [`6.29.1` to `6.29.2`](https://app.renovatebot.com/package-diff?name=undici&from=6.29.1&to=6.29.2)

## [1.3.1] - 2026-12-15

### Fixed

- npm could not install packages (`npm ci` failed in consumer image builds): 1.3.0 replaced the npm CLI's vendored `tar` and `undici` with majors npm 12.2.3 does not support (`tar` 8.1.8, `undici` 8.14.1). They are back on `tar` 7.5.24 and `undici` 6.29.1, and the Renovate annotations for `tar`, `undici` and `glob` only accept the major npm declares.
- The smoke test packs and installs a package with npm, so a broken npm fails the image build.

### Security

- `undici` 6.29.1 still fixes all eight `undici` CVEs. The 22 `tar` CVEs fixed only in `tar` 8.x are waived with reasons in `ignored-cves.yml` until npm supports `tar` 8.

## [1.3.0] - 2026-12-15

### Changed

- Updated [`brace-expansion`](https://github.com/juliangruber/brace-expansion) from [`5.0.12` to `5.1.4`](https://app.renovatebot.com/package-diff?name=brace-expansion&from=5.0.12&to=5.1.4)
- Updated [`grootan-devops/micro-root`](https://github.com/grootan-devops/micro-root) from [`1.0.0` to `1.2.3`](https://github.com/grootan-devops/micro-root/releases/tag/1.2.3)
- Updated [`ip-address`](https://github.com/beaugunderson/ip-address) from [`10.7.2` to `10.7.7`](https://app.renovatebot.com/package-diff?name=ip-address&from=10.7.2&to=10.7.7)
- Updated [`nodejs/node`](https://github.com/nodejs/node) from [`24.18.0` to `24.24.0`](https://github.com/nodejs/node/releases/tag/24.24.0)
- Updated [`npm`](https://github.com/npm/cli) from [`12.0.2` to `12.2.3`](https://app.renovatebot.com/package-diff?name=npm&from=12.0.2&to=12.2.3)
- Updated [`tar`](https://github.com/isaacs/node-tar) from [`7.5.22` to `8.1.8`](https://app.renovatebot.com/package-diff?name=tar&from=7.5.22&to=8.1.8)
- Updated [`undici`](https://github.com/nodejs/undici) from [`6.28.0` to `8.14.1`](https://app.renovatebot.com/package-diff?name=undici&from=6.28.0&to=8.14.1)
- Released as a minor version: Node.js stays on 24.x; only packages vendored by the npm CLI change major.

### Security

- Replaced the `glob` bundled in the npm CLI with `13.0.7`, fixing CVE-2026-118773.
- Waived CVE-2026-137196 and CVE-2026-144291 (`glob`, fixed in 14.0.6) and CVE-2026-118764 and CVE-2026-140006 (`minimatch`, fixed in 11.x): npm 12.2.3 declares `glob ^13.0.6` and `minimatch ^10.2.5`, so they stay until the bundled npm ships fixed versions.
- Removed the waivers for CVE-2026-19534, CVE-2026-85024, CVE-2026-18540 (`undici`) and CVE-2026-104844 (`postcss-selector-parser`), which this image no longer contains.

## [1.2.3] - 2026-12-03

### Fixed

- `ci_image_test.sh` reads the expected Node.js, npm and Yarn version from `buildah.sh` instead of a
  hard-coded value, so a version bump (such as a Renovate update) is smoke-tested as built
  rather than failing on the old version.

## [1.2.2] - 2026-12-03

### Fixed

- Pinned the Node.js Renovate annotation to the `24.x` series this image is named after, so
  Renovate only proposes 24 updates instead of the newest upstream release (such as 26).

## [1.2.1] - 2026-10-22

### Changed

- Switched the `micro-root` base image Renovate annotation from `gitlab-tags` to `github-tags`
  (`grootan-devops/micro-root`), so Renovate can track new base image releases again.

## [1.2.0] - 2026-10-22

### Changed

- Updated CI library to `1.6.0`
- Moved image test to ci library
- Accepted CVE-2026-19534, CVE-2026-85024, CVE-2026-18540 (undici) and CVE-2026-104844 (postcss-selector-parser) in `ignored-cves.yml`: all are in the npm CLI's vendored dependencies and are not reachable from application code; drop them once the bundled npm ships the patched versions.

## [1.1.1] - 2026-09-23

### Changed

- Use the fully qualified `docker.io/grootantech/micro-root` reference so Buildah does not require interactive short-name resolution.

## [1.1.0] - 2026-09-22

### Changed

- Pinned the GitHub Actions build, verification, and release workflows to `github-ci-library` 1.0.0.

## [1.0.0] - 2026-09-22

### Added

- Initial Node.js 24.18.0 Buildah image with npm 12.0.1 and Yarn 1.22.22,
  based on micro-root 1.5.1.
- GitHub Actions build, smoke-test, security-scan, and release workflows.
