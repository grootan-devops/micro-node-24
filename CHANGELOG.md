# Changelog

All notable changes to this project are documented here.

The format follows [Keep a Changelog](https://keepachangelog.com/en/1.1.0/),
and this project follows [Semantic Versioning](https://semver.org/).

## [Unreleased]

## [2.0.0] - 2026-12-08

### Changed

- Updated [`brace-expansion`](https://github.com/juliangruber/brace-expansion) from [`5.0.12` to `5.1.4`](https://app.renovatebot.com/package-diff?name=brace-expansion&from=5.0.12&to=5.1.4)
- Updated [`grootan-devops/micro-root`](https://github.com/grootan-devops/micro-root) from [`1.0.0` to `1.2.2`](https://github.com/grootan-devops/micro-root/releases/tag/1.2.2)
- Updated [`ip-address`](https://github.com/beaugunderson/ip-address) from [`10.7.2` to `10.7.7`](https://app.renovatebot.com/package-diff?name=ip-address&from=10.7.2&to=10.7.7)
- Updated [`nodejs/node`](https://github.com/nodejs/node) from [`24.18.0` to `24.23.0`](https://github.com/nodejs/node/releases/tag/24.23.0)
- Updated [`npm`](https://github.com/npm/cli) from [`12.0.2` to `12.2.3`](https://app.renovatebot.com/package-diff?name=npm&from=12.0.2&to=12.2.3)
- Updated [`tar`](https://github.com/isaacs/node-tar) from [`7.5.22` to `8.1.5`](https://app.renovatebot.com/package-diff?name=tar&from=7.5.22&to=8.1.5)
- Updated [`undici`](https://github.com/nodejs/undici) from [`6.28.0` to `8.14.1`](https://app.renovatebot.com/package-diff?name=undici&from=6.28.0&to=8.14.1)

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
