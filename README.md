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
