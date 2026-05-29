# dotfiles

Personal shell and cmux configuration.

## What's managed

- zsh snippets for the prompt and `src` alias
- `~/.config/cmux/cmux.json`
- `~/.config/cmux/settings.json`

## Install on a new machine

Clone this repo somewhere stable, then run:

```sh
./install.sh
```

The installer appends a small marked block to `~/.zshrc` instead of replacing
the whole file. cmux files are symlinked into place, and the installer creates
backups for any existing non-symlink cmux files before linking them.
