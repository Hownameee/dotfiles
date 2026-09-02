# Personal config files

Copy personal config files between this repo and this machine.

```bash
./sync.sh in             # machine -> repo
./sync.sh out            # repo -> machine (asks before copying)
./sync.sh in --dry-run   # show what would be copied
```

Edit [sync_items.conf](sync_items.conf) to choose what is copied:

```text
repo/path:~/.config/path
```

Directories are copied into the existing destination; files already there are
overwritten, but files removed from the source are not deleted from the
destination.

## Bash

`~/.bashrc` and `~/.bashrc.custom` are synced into `bashrc/`. Keep credentials
only in `~/.bashrc.credentials`; it is never synced. Your `.bashrc` should load
both files:

```bash
[ -r "$HOME/.bashrc.credentials" ] && . "$HOME/.bashrc.credentials"
[ -r "$HOME/.bashrc.custom" ] && . "$HOME/.bashrc.custom"
```

Files ending in `.credentials` are ignored by Git and skipped by `sync.sh`.
