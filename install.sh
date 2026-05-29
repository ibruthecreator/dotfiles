#!/bin/sh
set -eu

DOTFILES_DIR=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)
BACKUP_DIR="$HOME/.dotfiles-backup/$(date +%Y%m%d-%H%M%S)"
ZSHRC_BLOCK_START="# >>> dotfiles zsh snippets >>>"
ZSHRC_BLOCK_END="# <<< dotfiles zsh snippets <<<"

link_file() {
  src=$1
  dest=$2

  mkdir -p "$(dirname "$dest")"

  if [ -L "$dest" ]; then
    rm "$dest"
  elif [ -e "$dest" ]; then
    mkdir -p "$BACKUP_DIR/$(dirname "${dest#$HOME/}")"
    mv "$dest" "$BACKUP_DIR/${dest#$HOME/}"
  fi

  ln -s "$src" "$dest"
  printf 'linked %s -> %s\n' "$dest" "$src"
}

install_zsh_snippets() {
  zshrc="$HOME/.zshrc"
  mkdir -p "$(dirname "$zshrc")"
  touch "$zshrc"

  if grep -Fq "$ZSHRC_BLOCK_START" "$zshrc"; then
    printf 'zsh snippets already installed in %s\n' "$zshrc"
    return
  fi

  {
    printf '\n%s\n' "$ZSHRC_BLOCK_START"
    printf '[ -f "%s/zsh/dotfiles.zsh" ] && source "%s/zsh/dotfiles.zsh"\n' "$DOTFILES_DIR" "$DOTFILES_DIR"
    printf '%s\n' "$ZSHRC_BLOCK_END"
  } >> "$zshrc"

  printf 'added zsh snippet loader to %s\n' "$zshrc"
}

install_zsh_snippets

link_file "$DOTFILES_DIR/.config/cmux/cmux.json" "$HOME/.config/cmux/cmux.json"
link_file "$DOTFILES_DIR/.config/cmux/settings.json" "$HOME/.config/cmux/settings.json"

if [ -d "$BACKUP_DIR" ]; then
  printf 'backups saved in %s\n' "$BACKUP_DIR"
fi
