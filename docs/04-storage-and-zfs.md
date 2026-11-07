<!-- Created by 11Hopem -->
# 04 — Storage Architecture & ZFS Configuration

Storage integrity is paramount for a self-hosted server. This document outlines ZFS pool layout, record size optimization, dataset separation, and automated health scrubbing.

---

## 1. Storage Pool Topology

```mermaid
graph TD
    subgraph Host ["Physical Storage Drives"]
        SSD1["NVMe 1 (512GB)"]
        SSD2["NVMe 2 (512GB)"]
        HDD1["HDD 1 (8TB CMR)"]
        HDD2["HDD 2 (8TB CMR)"]
        HDD3["HDD 3 (8TB CMR)"]
        HDD4["HDD 4 (8TB CMR)"]
    end

    subgraph Pools ["ZFS Storage Pools"]
        FastPool["rpool / fast-pool (Mirrored NVMe)"]
        DataPool["tank / data-pool (RAID-Z2 or Mirrored Pairs)"]
    end

    SSD1 & SSD2 --> FastPool
    HDD1 & HDD2 & HDD3 & HDD4 --> DataPool

    FastPool --> DS_Appdata["appdata (Docker Volumes)"]
    FastPool --> DS_DB["databases (Postgres, MariaDB)"]
    FastPool --> DS_VMs["virtual-machines (qcow2 / raw)"]

    DataPool --> DS_Media["media (Jellyfin, Movies, Music)"]
    DataPool --> DS_Photos["photos (Immich Raw Archives)"]
    DataPool --> DS_Backups["backups (PBS, Restic Repos)"]
```

---

## 2. Choosing Between Mirror vs RAID-Z2

| Configuration | Usable Capacity (4x 8TB) | Fault Tolerance | Rebuild (Resilver) Risk | Expansion Flexibility |
|---|---|---|---|---|
| **Mirrored Pairs (RAID 10)** | 16 TB (50%) | 1 drive per vdev (up to 2 total) | Low (Fast sequential read/write) | High (Add 2 drives anytime) |
| **RAID-Z2 (RAID 6)** | 16 TB (50%) | Any 2 drives simultaneously | High IOPS stress during resilver | Moderate |
| **RAID-Z1 (RAID 5)** | 24 TB (75%) | Only 1 drive | **High Risk:** Secondary failure kills entire pool | Low |

> [!TIP]
> For home servers with 2 to 4 drives, **Mirrored Pairs** provide the highest IOPS performance, lowest rebuild stress, and simplest expansion path. For 6+ large capacity drives, **RAID-Z2** is recommended.

---

## 3. Dataset Tunings & Record Sizes

Creating specialized ZFS datasets significantly improves I/O performance and compression efficiency:

```bash
# Enable modern zstd compression across all pools
zfs set compression=zstd tank

# Media dataset: Large recordsize for streaming sequential video files
zfs create -o recordsize=1M -o atime=off tank/media

# Photo archive dataset: High performance indexing
zfs create -o recordsize=256k -o atime=off tank/photos

# Database & SQLite dataset: Match page size to prevent write amplification
zfs create -o recordsize=16k -o logbias=latency tank/databases

# General Documents & Backups
zfs create -o recordsize=128k tank/backups
```

---

## 4. Maintenance & Automated Scrubbing
1. **ZFS Scrubbing:** Schedule bi-weekly or monthly data scrubbing (`zpool scrub tank`) to detect and heal silent bit rot from redundancy.
2. **SMART Long Tests:** Automate monthly SMART checks using `smartd` to preemptively detect drive degradation.
3. **Automated Snapshots (Sanoid):** Configure hourly/daily copy-on-write snapshots with 30-day retention for zero-cost rollback against accidental file deletions or ransomware.
