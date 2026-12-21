# EC2 volume backup and restore

- `volume-backups.py` — creates a snapshot for every volume attached to instances (scheduled)
- `cleanup-snapshots.py` — deletes snapshots older than N days
- `restore-volume.py` — creates a volume from a snapshot and attaches it to an instance

```bash
python volume-backups.py
python cleanup-snapshots.py
python restore-volume.py
```
