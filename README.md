# Observer
A simple Torrent client.

# Usage
Once built, the executable can start and interact with the daemon. You simply tell it where the torrent files are stored, and it will recursively scan the directory, and install new torrents added.

```bash
observer start
observer set configuration torrent_folder=~/Torrents
observer set configuration output_folder=~/Downloads
```

There will also be a simple TUI interface for these settings, but using the command-line for a one setting change is expected. Any option listed in the TUI interface is the same name in snake case: **Torrent Folder** becomes **torrent_folder**.