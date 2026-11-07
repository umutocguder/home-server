#!/usr/bin/env bash
# Created by 11Hopem
# Copyright (c) 2026 11Hopem. All rights reserved.
# Licensed under 11Hopem Proprietary License.

# ==============================================================================
# Homelab Automated Database Cold/Hot Backup Script
# Dumps PostgreSQL and SQLite databases to an encrypted/compressed backup path.
# ==============================================================================

set -euo pipefail

BACKUP_ROOT="${BACKUP_DIR:-/tank/backups}/databases"
TIMESTAMP="$(date +%Y%m%d_%H%M%S)"
TARGET_DIR="${BACKUP_ROOT}/${TIMESTAMP}"

mkdir -p "${TARGET_DIR}"

echo "[+] Initiating database backup sequence to ${TARGET_DIR}..."

# 1. PostgreSQL multi-database dump
if docker ps --format '{{.Names}}' | grep -q "storage-postgres"; then
    echo "[+] Dumping PostgreSQL databases from storage-postgres..."
    docker exec storage-postgres pg_dumpall -U homelab | gzip > "${TARGET_DIR}/postgres_all_${TIMESTAMP}.sql.gz"
fi

# 2. Vaultwarden SQLite backup (if running)
if [ -f "${APPDATA_DIR:-/tank/appdata}/vaultwarden/db.sqlite3" ]; then
    echo "[+] Backing up Vaultwarden SQLite database safely..."
    sqlite3 "${APPDATA_DIR:-/tank/appdata}/vaultwarden/db.sqlite3" ".backup '${TARGET_DIR}/vaultwarden_${TIMESTAMP}.sqlite3'"
fi

# 3. Clean up older backups (keep last 14 days)
find "${BACKUP_ROOT}" -mindepth 1 -maxdepth 1 -type d -mtime +14 -exec rm -rf {} + 2>/dev/null || true

echo "[✓] Database backup completed successfully."
