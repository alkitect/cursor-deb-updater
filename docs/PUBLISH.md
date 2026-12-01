# Publish notes

Before tag: README must pass `./scripts/ci-check.sh`. See [CONTRIBUTING.md](../CONTRIBUTING.md).

README variant: D

First public tag: v0.1.0

Current tag: **v0.1.5**

Latest tag: **v0.1.5** (root re-exec finds helpers under sudo env_reset; install-phase logs to the desktop user)

**v0.1.0 scope:** glue + CI green + verify exits 0 in stub environment. **Not** a production soak for “DPI matches app menu after real update” — target that for **v1.0.0** on a machine with the official `.deb`.

Never copy another alkitect repo’s tag. Do not use `RC-BEFORE-1.0` unless intentionally shipping a 0.9.x RC.

```bash
./scripts/ci-check.sh
git tag -a v0.1.5 -m "v0.1.5"
git push origin main v0.1.5
gh release create v0.1.5 --title "v0.1.5" --notes-file - <<'EOF'
## 0.1.5

The root install re-exec now finds its helper libraries under `sudo` (`env_reset` sets `HOME=/root`), so app-grid launches with a pending update install and relaunch Grok Build instead of opening a terminal that exits instantly. Install-phase events log to the desktop user's `~/.config/cursor-deb-updater/updater.log`.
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
git submodule add -b v0.1.5 https://github.com/alkitect/cursor-deb-updater.git public/cursor-deb-updater
```

Pin submodule gitlink to tag `v0.1.5`, not `main`.
