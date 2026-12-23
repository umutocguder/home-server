<!-- Created by 11Hopem -->
# home-server

Plan and Docker Compose files for a home server: private cloud, photos, media, home automation, monitoring and local AI. No router port is opened; access goes through Tailscale and a Cloudflare tunnel.

## Start

```bash
git clone https://github.com/umutocguder/home-server.git /opt/homelab
cd /opt/homelab/compose
cp .env.example .env            # fill in PUID, PGID, domain
cd core && docker compose up -d # start this one first
bash /opt/homelab/scripts/health_check.sh
```

Start the other stacks the same way, from their own folder.

| Stack (`compose/`) | Contents |
|---|---|
| `core` | Reverse proxy, AdGuard Home, Tailscale, Cloudflared, Portainer |
| `storage-cloud` | Nextcloud, Immich, PostgreSQL, Redis |
| `media` | Jellyfin, qBittorrent, Prowlarr, Sonarr, Radarr |
| `monitoring` | Prometheus, Grafana, Uptime Kuma |
| `home-automation` | Home Assistant, Mosquitto, Zigbee2MQTT |
| `ai-lab` | Ollama, Open WebUI |

## Guides (`docs/`)

Hardware, operating system, network, storage, security, backup and a step-by-step setup list, numbered `01` to `07`. Begin with `07-step-by-step-checklist.md`.

## Rules

- Ports 80, 443 and 22 stay closed on the router.
- SSH accepts keys only; root login is off.
- Backups follow 3-2-1: live data, local ZFS snapshots and database dumps (`scripts/backup_databases.sh`), encrypted cloud copy.

---
Created by [11Hopem](https://11hopem.com) · Copyright (c) 2026 11Hopem. All rights reserved.
