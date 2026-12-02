# Publish notes

Before tag: README must pass `./scripts/ci-check.sh`. See [CONTRIBUTING.md](../CONTRIBUTING.md).

README variant: D

First public tag: v0.1.0

Current tag: **v0.1.7**

Latest tag: **v0.1.7** (lock GitHub repo id `cursor-deb-updater`; no grok-build rename)

**v0.1.0 scope:** glue + CI green + verify exits 0 in stub environment. **Not** a production soak for “DPI matches app menu after real update” — target that for **v1.0.0** on a machine with the official `.deb`.

Never copy another alkitect repo’s tag. Do not use `RC-BEFORE-1.0` unless intentionally shipping a 0.9.x RC.

```bash
./scripts/ci-check.sh
git tag -a v0.1.7 -m "v0.1.7"
git push origin main v0.1.7
gh release create v0.1.7 --title "v0.1.7" --notes-file - <<'EOF'
## 0.1.7

Lock GitHub repo id as alkitect/cursor-deb-updater (no grok-build rename). Product/launcher prose stays Grok Build; package and CLI ids stay cursor / cursor-deb-updater.
EOF
```

Repo URL: `https://github.com/alkitect/cursor-deb-updater`

## Naming lock (2026-12-02)

**Keep** GitHub repo id **`alkitect/cursor-deb-updater`**, folder `public/cursor-deb-updater/`, and CLI/config ids (`cursor-deb-updater`, `~/.config/cursor-deb-updater/`). Do **not** rename to a `grok-build-*` repo for the Cursor → Grok Build brand pass.

**Why:** brand-only rebrand — product/launcher prose says Grok Build; the updater still targets the official **`cursor`** `.deb` / binary / `StartupWMClass`. Renaming the GitHub repo is optional polish later (redirects, submodule URL, pins), not required for correctness.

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
git submodule add -b v0.1.7 https://github.com/alkitect/cursor-deb-updater.git public/cursor-deb-updater
```

Pin submodule gitlink to tag `v0.1.7`, not `main`.
