#!/usr/bin/env bash
# Install dotfiles from this repository into $HOME.
# Usage:
#   ./install.sh          # symlink files (existing files are backed up)
#   ./install.sh --copy   # copy files instead of symlinking
set -euo pipefail

REPO="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
MODE="link"
if [[ "${1:-}" == "--copy" ]]; then MODE="copy"; fi

BACKUP="$HOME/.dotfiles-backup/$(date +%Y%m%d-%H%M%S)"
backup_existing() {
  local target="$1"
  if [[ -e "$target" && ! -L "$target" ]]; then
    mkdir -p "$BACKUP/$(dirname "${target#$HOME/}")"
    mv "$target" "$BACKUP/${target#$HOME/}"
    echo "backed up: ${target#$HOME/} -> $BACKUP"
  elif [[ -L "$target" ]]; then
    rm -f "$target"
  fi
}

cd "$REPO"
while IFS= read -r -d '' src; do
  rel="${src#./}"
  case "$rel" in
    .git|.git/*|install.sh|README.md|.gitignore) continue ;;
  esac
  target="$HOME/$rel"
  mkdir -p "$(dirname "$target")"
  backup_existing "$target"
  if [[ "$MODE" == "link" ]]; then
    ln -s "$REPO/$rel" "$target"
    echo "linked: $rel"
  else
    cp -a "$src" "$target"
    echo "copied: $rel"
  fi
done < <(find . -mindepth 1 \( -type f -o -type l \) -print0)

echo "Done. Backups (if any) are in: $BACKUP"
