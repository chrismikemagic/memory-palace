# Installing Obsidian and registering the memory folder as a vault

## CRITICAL: the hidden-folder wall

Claude's memory lives under ~/.claude, a hidden dot-folder, and Obsidian REFUSES to open vaults inside hidden folders (it fails silently: registry entry present, vault never opens, "Unable to find a vault" on the URI). ALWAYS create a visible symlink and register THAT as the vault path:

```bash
ln -sfn "<MEMORY_DIR>" "$HOME/Memory Palace"    # macOS/Linux
mklink /D "%USERPROFILE%\Memory Palace" "<MEMORY_DIR>"    # Windows, admin or dev-mode shell
```

Use "$HOME/Memory Palace" (or the user's preferred visible location) everywhere a vault path appears below. Verify success by checking that .obsidian/workspace.json appears inside MEMORY_DIR after Obsidian launches; registry entries alone prove nothing.

## 0. Install Obsidian (if missing)

Detect first: macOS check /Applications/Obsidian.app; Linux check `which obsidian` plus flatpak/snap lists; Windows check `winget list Obsidian` or the default install path.

- macOS: `brew install --cask obsidian` (if no Homebrew, download the dmg from obsidian.md/download and copy the app to /Applications)
- Windows: `winget install -e --id Obsidian.Obsidian`
- Linux: `flatpak install -y flathub md.obsidian.Obsidian` or `snap install obsidian --classic`; AppImage from obsidian.md/download as fallback

Launch it once after installing so it creates its app-data folder, then quit before writing the registry in step 2.

## Registering the vault

Try the friendly path first; fall back to direct registry writing.

## 1. URI (works when Obsidian already has a vault registry)

```bash
open "obsidian://open?path=<MEMORY_DIR>"        # macOS
xdg-open "obsidian://open?path=<MEMORY_DIR>"    # Linux
start "" "obsidian://open?path=<MEMORY_DIR>"    # Windows
```

Verify: the registry file gains an entry (see paths below). If it never appears, use method 2.

## 2. Direct registry write (fresh Obsidian installs)

Obsidian's vault registry (`obsidian.json`) lives at:
- macOS: `~/Library/Application Support/obsidian/obsidian.json`
- Linux: `~/.config/obsidian/obsidian.json` (or the flatpak/snap equivalent)
- Windows: `%APPDATA%\obsidian\obsidian.json`

Quit Obsidian first, then write:

```json
{"vaults":{"<16 hex chars>":{"path":"<ABSOLUTE MEMORY_DIR>","ts":<epoch ms>,"open":true}}}
```

If the file already exists, ADD the vault entry to the existing `vaults` object instead of overwriting. Relaunch Obsidian; it opens the vault directly. A first-open "trust author" prompt is normal.

## 3. Seed vault config

Inside MEMORY_DIR, create `.obsidian/app.json`:

```json
{"livePreview": true, "readableLineLength": true, "showUnsupportedFiles": false}
```

and `.obsidian/graph.json`:

```json
{"showTags": false, "showAttachments": false, "showOrphans": true}
```

Keep `.obsidian/workspace.json` out of git (.gitignore).
