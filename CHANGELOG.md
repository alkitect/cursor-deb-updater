# Changelog

All notable changes to this project will be documented in this file.

## 0.1.7 — 2026-12-02

- Docs: lock GitHub repo id as `alkitect/cursor-deb-updater` (no `grok-build-*` rename); brand text stays Grok Build while package/CLI ids remain `cursor` / `cursor-deb-updater`.

## 0.1.6 — 2026-12-02

- Fix: app-grid relaunch prefers a host Chromium-flag wrapper when present (needed for Agents chrome HiDPI); otherwise falls back to `/usr/bin/cursor`, then the Electron binary.
- Fix: integrated desktop "New Empty Window" action uses `/usr/bin/cursor --new-window` in the stock template (hosts with a flag wrapper may re-wrap that action locally).
- Docs/brand: desktop integrated launcher `Name=Grok Build` with Cursor still searchable (`GenericName`/`Comment`/`Keywords`; package/binary still `cursor`); user-facing updater messages and README follow the Cursor → Grok Build rename.

## 0.1.5 — 2026-10-04

- Fix: the root install re-exec under `sudo` could not find its helper libraries (`env_reset` sets `HOME=/root`), so app-grid launches with a pending update opened a terminal, failed instantly, and exited without starting Cursor. Helper lookup is now anchored to the script path (`<prefix>/bin/cursor-deb-updater` → `<prefix>/share/cursor-deb-updater`), with an optional `CURSOR_DEB_UPDATER_LIB_DIR` override.
- Fix: `verify-cursor-deb-updater` reports the helper-lookup failure distinctly instead of blaming a stale sudoers path.
- Change: the root install phase logs `install ok/fail` events under the desktop user's `~/.config/cursor-deb-updater/updater.log` instead of root's.
- Test: `scripts/test/test-root-lib-resolution.sh` simulates the sudo `HOME=/root` re-exec (with a control case); wired into `ci-check.sh`.

## 0.1.4 — 2026-10-02

- Fix: desktop entry installs the newer build before relaunch when passwordless sudo covers `~/.local/bin/cursor-deb-updater`; otherwise opens a terminal so sudo can prompt (still before Cursor starts).
- Fix: `verify-cursor-deb-updater` warns when a sudoers drop-in exists but `sudo -n` fails for the installed binary (stale path).
- Change: default ui-mode is `silent` (app-grid prefer in-place install); `terminal` remains for interactive sudo.

## 0.1.3 — 2026-10-02

- Fix: `UPDATE_CHANNEL=auto` compares aptrepo Candidate vs download API and installs from the newer source (apt on a version tie). Avoids staying on a stale aptrepo while the API already ships a newer `.deb`.
- Fix: parse `apt-cache policy` with POSIX `[[:space:]]` so mawk (Ubuntu default) returns Installed/Candidate.

## 0.1.2 — 2026-10-02

- Feat: prefer Anysphere aptrepo (`UPDATE_CHANNEL=auto|apt|api`) — `apt-cache policy` check, `apt-get install --only-upgrade cursor` install; download API kept as fallback.
- Feat: when relaunching, prefer an optional host Chromium-flag wrapper under `~/.local/bin` when present.
- Docs: README / IMPLEMENTATION / example.config for the apt-first channel.

## 0.1.1 — 2026-09-14

- Docs: portal README (explainer-first Quick start, dry-run/`pkill` callout, Issues help, Releases surface).
- Tip catch-up: launcher heal after update, CI tmp passwordless-sudo assert, hostname/username scrub, Ko-fi Support section.

## 0.1.0

- Initial public release: unofficial Cursor Linux `.deb` update glue
