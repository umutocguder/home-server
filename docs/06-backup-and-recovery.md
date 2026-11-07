<!-- Created by 11Hopem -->
# 06 — Backup Strategy & Disaster Recovery Runbook

A home server without a verified, automated backup strategy is an active risk. This guide defines an enterprise-grade 3-2-1 backup architecture with zero data loss tolerance.

---

## 1. The 3-2-1 Homelab Backup Architecture

```mermaid
graph TD
    subgraph Production ["Primary Home Server (Production)"]
        LiveDB["Live Appdata & Databases"]
        LiveMedia["Photos & Family Documents"]
    end

    subgraph Tier1 ["Local Tier (Rapid Recovery)"]
        ZFS_Snap["ZFS Hourly Local Snapshots"]
        LocalNAS["Secondary Backup Drive / Local NAS (PBS / Restic)"]
    end

    subgraph Tier2 ["Offsite Cloud Tier (Disaster Recovery)"]
        CloudB2["Encrypted Cloud Storage (Backblaze B2 / Hetzner Box)"]
    end

    LiveDB & LiveMedia -->|"Copy-on-write (Hourly)"| ZFS_Snap
    LiveDB & LiveMedia -->|"Nightly Deduplicated Encrypted Backup"| LocalNAS
    LocalNAS -->|"Weekly Encrypted Mirror"| CloudB2
```

---

## 2. Backup Tier Specifications

### 2.1 Tier 1: Local Rapid Recovery (RTO < 1 Hour)
- **Tool:** Proxmox Backup Server (PBS) or Restic / BorgBackup.
- **Frequency:** Every night at 03:00 AM.
- **Retention:** Keep last 7 daily, 4 weekly, and 6 monthly snapshots.
- **Data Target:** Separate physical disk or external USB drive formatted in ZFS/ext4, distinct from the primary OS and data pools.

### 2.2 Tier 2: Encrypted Offsite Disaster Recovery (RTO < 24 Hours)
- **Target:** Backblaze B2 (S3-compatible, ultra-low cost) or Hetzner Storage Box.
- **Encryption:** Client-side AES-256 encryption via Restic / Rclone prior to leaving the home network.
- **Scope:** Irreplaceable family photos, vaultwarden databases, documents, personal git repos, and container configurations (movies and replaceable media are excluded to minimize bandwidth and storage costs).

---

## 3. Database Cold vs Hot Dumping
Never backup live SQLite or PostgreSQL files directly while containers are writing.
Use automated pre-backup dump hooks:
```bash
# Example automated PostgreSQL dump before backup
docker exec -t postgres-db pg_dumpall -c -U postgres | gzip > /backups/databases/postgres_dump_$(date +%F).sql.gz

# SQLite safe vacuum backup
sqlite3 /appdata/vaultwarden/db.sqlite3 ".backup /backups/databases/vaultwarden_$(date +%F).sqlite3"
```

---

## 4. Disaster Recovery Runbook (Bare-Metal Rebuild)
If the server suffers total hardware destruction:
1. **Hardware Replacement:** Procure new machine / drives.
2. **Base OS Installation:** Install Proxmox VE or Debian 12 from standard bootable USB.
3. **Restore Restic / PBS Key:** Decrypt offsite configuration key from emergency offline USB drive.
4. **Pull Backup:** Execute `restic restore latest --target /` or restore VM/LXC from PBS.
5. **Start Stacks:** Run `docker compose up -d` across `compose/*`. All databases and state files resume immediately.
