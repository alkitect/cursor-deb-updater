#!/usr/bin/env bash
# Regression: the root install re-exec runs under sudo with env_reset, so HOME
# becomes /root and $HOME-based helper paths do not exist there. Helper lookup
# must anchor to the script path: <prefix>/bin/cursor-deb-updater finds helpers
# in <prefix>/share/cursor-deb-updater.
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/../.." && pwd)"
SCRIPT="$ROOT/scripts/cursor-deb-updater"
TMP="$(mktemp -d)"
trap 'rm -rf "$TMP"' EXIT

make_prefix() {
  local prefix="$1"
  mkdir -p "$prefix/bin" "$prefix/share/cursor-deb-updater"
  install -m0755 "$SCRIPT" "$prefix/bin/cursor-deb-updater"
  install -m0644 "$ROOT/scripts/lib/common.sh" "$prefix/share/cursor-deb-updater/common.sh"
  install -m0644 "$ROOT/scripts/lib/allowlist.sh" "$prefix/share/cursor-deb-updater/allowlist.sh"
  install -m0644 "$ROOT/scripts/lib/packaging-gate.sh" "$prefix/share/cursor-deb-updater/packaging-gate.sh"
}

# HOME points at a missing home, like sudo env_reset does for root.
run_verify_sudo() {
  env -u CURSOR_DEB_UPDATER_LIB_DIR -u XDG_DATA_HOME \
    HOME="$TMP/roothome" "$1/bin/cursor-deb-updater" --verify-sudo 2>&1
}

prefix="$TMP/prefix"
make_prefix "$prefix"

set +e
out="$(run_verify_sudo "$prefix")"
rc=$?
set -e
if [ "$rc" -ne 0 ]; then
  echo "test-root-lib-resolution: FAIL: --verify-sudo under foreign HOME exited $rc: $out" >&2
  exit 1
fi

# Control: without the share/ helpers the lookup must fail loudly, so this test
# cannot pass vacuously.
mv "$prefix/share/cursor-deb-updater" "$prefix/share/cursor-deb-updater.bak"
set +e
out_bad="$(run_verify_sudo "$prefix")"
rc_bad=$?
set -e
mv "$prefix/share/cursor-deb-updater.bak" "$prefix/share/cursor-deb-updater"

if [ "$rc_bad" -ne 1 ] || [[ "$out_bad" != *"lib helpers not found"* ]]; then
  echo "test-root-lib-resolution: control case did not fail as expected (rc=$rc_bad out=$out_bad)" >&2
  exit 1
fi

echo "test-root-lib-resolution: OK"