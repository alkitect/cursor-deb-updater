# Publish notes

Before tag: README must pass `./scripts/ci-check.sh`. See [CONTRIBUTING.md](../CONTRIBUTING.md).

README variant: D

First public tag: v0.1.0

Current tag: **v0.1.6**

Latest tag: **v0.1.6** (relaunch prefers host Chromium-flag wrapper for Agents HiDPI; New Empty Window via `/usr/bin/cursor`; Grok Build brand on launcher)

**v0.1.0 scope:** glue + CI green + verify exits 0 in stub environment. **Not** a production soak for “DPI matches app menu after real update” — target that for **v1.0.0** on a machine with the official `.deb`.

Never copy another alkitect repo’s tag. Do not use `RC-BEFORE-1.0` unless intentionally shipping a 0.9.x RC.

```bash
./scripts/ci-check.sh
git tag -a v0.1.6 -m "v0.1.6"
git push origin main v0.1.6
gh release create v0.1.6 --title "v0.1.6" --notes-file - <<'EOF'
## 0.1.6

App-grid relaunch prefers a host Chromium-flag wrapper when present (Agents chrome HiDPI), otherwise `/usr/bin/cursor`. Integrated New Empty Window uses `/usr/bin/cursor --new-window`. Launcher Name is Grok Build while Cursor remains searchable.
EOF
```

Repo URL: `https://github.com/alkitect/cursor-deb-updater`

## GitHub About

| Field | Value |
|-------|--------|
| Description | Unofficial helper - update the official Grok Build (previously Cursor) Linux .deb and relaunch via the desktop session (not affiliated with Anysphere/SpaceXSI) |
| Website | _(empty — tip via README Ko-fi badge)_ |
| Topics | `cursor`, `linux`, `debian`, `ubuntu`, `deb`, `gnome`, `electron`, `updater` |

```bash
gh repo create cursor-deb-updater --public --source=. --remote=origin
gh repo edit alkitect/cursor-deb-updater \
  --description "Unofficial helper - update the official Grok Build (previously Cursor) Linux .deb and relaunch via the desktop session (not affiliated with Anysphere/SpaceXSI)" \
  --homepage "" \
  --add-topic cursor --add-topic linux --add-topic debian --add-topic ubuntu \
  --add-topic deb --add-topic gnome --add-topic electron --add-topic updater
```

Sidebar (manual if shown): Releases ✓ · Packages ✗ · Deployments ✗

## Linux monorepo submodule (human gate)

After GitHub is live:

```bash
cd /path/to/Linux
git submodule add -b v0.1.6 https://github.com/alkitect/cursor-deb-updater.git public/cursor-deb-updater
```

Pin submodule gitlink to tag `v0.1.6`, not `main`.
