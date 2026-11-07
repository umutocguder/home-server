# Created by 11Hopem
# Copyright (c) 2026 11Hopem. All rights reserved.
# Licensed under 11Hopem Proprietary License.

# AGENTS.md — home-server Architecture & Engineering Guidelines

This document specifies the architecture, deployment standards, configuration principles, and operational procedures for the `home-server` homelab infrastructure project.

---

## 1. Project Overview & Scope
- **Project Name:** `home-server`
- **Target Environment:** 24/7 Self-Hosted Bare Metal / Hypervisor Homelab
- **Architecture Philosophy:** Modular containerization (Docker Compose), Zero-Open-WAN-Ports security model, ZFS data integrity, and automated encrypted 3-2-1 backups.
- **Brand & Attribution:** Created by [11Hopem](https://11hopem.com).

---

## 2. Directory Architecture
```
home-server/
├── AGENTS.md                          # Engineering blueprint and agent instructions
├── CLAUDE.md                          # Points to @AGENTS.md
├── WORKLOG.md                         # AI Handoff Ready operational log
├── README.md                          # Rich 10-section documentation
├── .gitignore                         # Strict exclusion rules
├── assets/
│   └── images/logo.svg                # 1:1 Vector brand mark
├── compose/                           # Modular Docker Compose Stacks
│   ├── .env.example                   # Global environment variables template
│   ├── core/                          # Reverse Proxy, AdGuard Home, Tailscale, Cloudflared, Portainer
│   │   └── docker-compose.yml
│   ├── media/                         # Jellyfin (QuickSync), qBittorrent, Prowlarr, Sonarr, Radarr
│   │   └── docker-compose.yml
│   ├── storage-cloud/                 # Nextcloud, Immich, PostgreSQL, Redis
│   │   └── docker-compose.yml
│   ├── monitoring/                    # Prometheus, Grafana, Node Exporter, cAdvisor, Uptime Kuma
│   │   └── docker-compose.yml
│   ├── home-automation/               # Home Assistant Core, Mosquitto MQTT, Zigbee2MQTT
│   │   └── docker-compose.yml
│   └── ai-lab/                        # Ollama Local LLM runner, Open WebUI
│       └── docker-compose.yml
├── docs/                              # In-Depth Guides & Technical Specifications
│   ├── 01-hardware-guide.md           # Form factors, CPU/RAM sizing, storage, UPS
│   ├── 02-os-and-hypervisor.md        # Proxmox VE vs Debian 12 vs TrueNAS
│   ├── 03-networking-and-dns.md       # Zero port forwarding, Cloudflare, Tailscale, DNS
│   ├── 04-storage-and-zfs.md          # ZFS pools, datasets, record sizes, scrubbing
│   ├── 05-security-and-hardening.md   # SSH, UFW, Fail2ban, non-root containers
│   ├── 06-backup-and-recovery.md      # 3-2-1 strategy, automated database dumps
│   └── 07-step-by-step-checklist.md   # Step-by-step commissioning sequence
├── scripts/                           # Administrative automation utilities
│   ├── health_check.sh                # System diagnostics summary
│   ├── backup_databases.sh            # Safe database dumping
│   └── update_all_stacks.sh           # Automated container pull & recreate
└── .github/
    └── workflows/
        └── ci-cd.yml                  # GitHub Actions validation pipeline
```

---

## 3. Operational Standards
1. **Zero Open Router Ports:** Never forward ports 80, 443, or 22 on the consumer gateway. All ingress must pass through Cloudflare Tunnels (Zero Trust with Access policies) or Tailscale Mesh VPN.
2. **Deterministic File Storage:** All container persistent states reside inside `${APPDATA_DIR}` on mirrored NVMe storage, while mass media resides on ZFS HDD pools `${MEDIA_DIR}`.
3. **Database Safeguards:** Never copy running SQLite or Postgres database files directly; execute database vacuum/dumps via `scripts/backup_databases.sh`.
4. **100% English Technical Documentation:** All technical documents, compose files, comments, and scripts must strictly adhere to the zero-Turkish standard in code and technical specifications.
