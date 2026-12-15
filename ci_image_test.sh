#!/usr/bin/env bash

set -euo pipefail

fail() {
  printf 'image test failed: %s\n' "$1" >&2
  exit 1
}

# Expected versions come from buildah.sh, so a version bump there is tested as built.
expected_version() {
  local name="$1" line pattern
  pattern="^${name}=\"([^\"]+)\"$"
  while IFS= read -r line; do
    if [[ "${line}" =~ ${pattern} ]]; then
      printf '%s' "${BASH_REMATCH[1]}"
      return 0
    fi
  done <buildah.sh
  fail "${name} is not set in buildah.sh"
}

[[ "$(id -u)" == "10001" ]] || fail "expected UID 10001, got $(id -u)"
[[ "$(id -g)" == "10001" ]] || fail "expected GID 10001, got $(id -g)"
[[ "${NODE_HOME}" == "/usr/local/node" ]] || fail "unexpected NODE_HOME"
test -x "${NODE_HOME}/bin/node" || fail "Node.js binary is missing"
node_version="$(expected_version NODE_VERSION)"
npm_version="$(expected_version NPM_VERSION)"
yarn_version="$(expected_version YARN_VERSION)"
[[ "$(node --version)" == "v${node_version}" ]] || fail "unexpected Node.js version, want ${node_version}"
[[ "$(npm --version)" == "${npm_version}" ]] || fail "unexpected npm version, want ${npm_version}"
npx --version >/dev/null
[[ "$(yarn --version)" == "${yarn_version}" ]] || fail "unexpected Yarn version, want ${yarn_version}"
[[ "$(yarnpkg --version)" == "${yarn_version}" ]] || fail "unexpected yarnpkg version, want ${yarn_version}"
node -e 'if (process.getuid() !== 10001) process.exit(1);'

# npm must still pack and install packages: its vendored tar, undici and glob are replaced
# in buildah.sh, and a version npm does not support breaks `npm ci` in consumer builds.
npm_test_dir="$(mktemp -d)"
mkdir -p "${npm_test_dir}/pkg" "${npm_test_dir}/app"
printf '%s\n' '{"name":"image-smoke-pkg","version":"1.0.0","main":"index.js"}' >"${npm_test_dir}/pkg/package.json"
printf '%s\n' 'module.exports = 42;' >"${npm_test_dir}/pkg/index.js"
export NPM_CONFIG_CACHE="${npm_test_dir}/cache" NPM_CONFIG_UPDATE_NOTIFIER=false
(cd "${npm_test_dir}/pkg" && npm pack --silent --pack-destination "${npm_test_dir}/app" >/dev/null) || fail "npm pack failed"
(cd "${npm_test_dir}/app" && npm init -y >/dev/null && npm install --offline --no-audit --no-fund ./image-smoke-pkg-1.0.0.tgz >/dev/null) || fail "npm install failed"
[[ "$(cd "${npm_test_dir}/app" && node -p 'require("image-smoke-pkg")')" == "42" ]] || fail "a package installed by npm does not load"
