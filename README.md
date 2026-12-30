# dotfiles

Personal dotfiles for **bolin** (Arch Linux / niri + DankMaterialShell setup).

The repository mirrors the `$HOME` directory layout, so files can be restored with
the included script.

## Contents

- **Shell**: `.bashrc`, `.bash_profile`, `.profile`, `.zshrc`, fish, starship
- **Terminal**: kitty (with themes), yazi, btop, lazydocker
- **Editor**: Neovim (LazyVim), VS Code user settings, Zed settings/theme, Kate tools
- **Desktop**: niri config + scripts, DankMaterialShell, fcitx5, GTK themes/settings, fontconfig, xsettingsd
- **KDE/Plasma**: kdeglobals, kwin, shortcuts, dolphin, kate, konsolerc, etc.
- **Other**: gitconfig, makepkg.conf, JetBrains vmoptions hook, opencode config

Secrets, caches, history and application data are intentionally excluded
(e.g. `.config/opencode/service.json`, KDE Connect keys, browser data, shell history).

## Restore

```bash
git clone <repo-url> ~/Repository/dotfiles
cd ~/Repository/dotfiles
./install.sh          # symlink into $HOME (backs up existing files)
# or
./install.sh --copy   # copy instead of symlink
```

Existing regular files are moved to `~/.dotfiles-backup/<timestamp>/` before being
replaced.
