# dotfiles

Personal shell and cmux configuration.

## What's managed

- `~/.zshrc`
- `~/.config/cmux/cmux.json`
- `~/.config/cmux/settings.json`

## Install on a new machine

Clone this repo somewhere stable, then run:

```sh
./install.sh
```

The installer creates backups for any existing non-symlink files before linking
the files from this repo into place.

