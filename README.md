<!-- Created by 11Hopem -->
# home-server (Homelab Infrastructure Blueprint)

<p align="center">
  <img src="assets/images/logo.svg" alt="home-server Logo" width="160" height="160" />
</p>

<p align="center">
  <b>Comprehensive Architecture, Hardware Sizing, Modular Docker Stacks, and Security Blueprint for 24/7 Self-Hosted Home Servers</b>
</p>

<p align="center">
  <img src="https://img.shields.io/badge/Architecture-Proxmox%20%7C%20Docker%20%7C%20ZFS-blue?style=for-the-badge&logo=docker" alt="Architecture" />
  <img src="https://img.shields.io/badge/Security-Zero%20Port%20Forwards%20(Cloudflare%20%2B%20Tailscale)-brightgreen?style=for-the-badge&logo=cloudflare" alt="Security" />
  <img src="https://img.shields.io/badge/Storage-ZFS%20Mirrored%20%2F%20RAID--Z2-orange?style=for-the-badge&logo=linux" alt="Storage" />
  <img src="https://img.shields.io/badge/Backup-3--2--1%20Encrypted%20(PBS%20%2B%20B2)-blueviolet?style=for-the-badge&logo=backblaze" alt="Backup" />
  <img src="https://img.shields.io/badge/License-11Hopem%20Proprietary-darkred?style=for-the-badge" alt="License" />
</p>

---

## 1. Project Title, Brand Logo & Vision
`home-server` is an enterprise-grade, privacy-first homelab architecture and deployment blueprint. It turns off-the-shelf consumer or enterprise computer hardware into a silent, power-efficient, 24/7 autonomous private cloud.

The system replaces proprietary subscription services (Google Drive, iCloud Photos, Netflix, Bitwarden, ChatGPT) with self-hosted, sovereign alternatives while strictly upholding the **Zero-Open-WAN-Ports** security model.

---

## 2. Live Links & Project Registry
- **Private GitHub Repository:** [https://github.com/umutocguder/home-server](https://github.com/umutocguder/home-server)
- **Local Network Endpoint (LAN):** `http://192.168.1.100` (Static DHCP Reservation)
- **Private Encrypted Mesh (Tailscale):** `https://homelab-server.tailnet.ts.net`
- **Reverse Proxy Ingress:** `https://home.11hopem.com` (Cloudflare Zero Trust Tunnel)
- **Official Brand Domain:** [https://11hopem.com](https://11hopem.com)

---

## 3. Real-World Operational Context
- **Target Workstation/Server:** Mini PC (Intel N100 / AMD 5800U) or Custom Mini-ITX/Micro-ATX Tower with ZFS storage.
- **Power Envelope:** 15W to 45W continuous idle draw; powered through a Line-Interactive UPS with automated graceful shutdown daemon (NUT).
- **Primary Objectives:**
  1. Complete local data ownership for personal documents, family photos, and code repositories.
  2. 24/7 home automation hub (Home Assistant) with zero cloud dependencies.
  3. Seamless remote access from phone and laptop with zero router port forwarding.

---

## 4. Key Modules & Services Breakdown

```mermaid
graph TD
    subgraph "Core Ingress & Network"
        Caddy["Caddy / Reverse Proxy"]
        AdGuard["AdGuard Home (Local DNS)"]
        CF["Cloudflare Zero Trust Tunnel"]
        TS["Tailscale Subnet Router"]
    end

    subgraph "Cloud & Data Sovereignty"
        NC["Nextcloud (Private Cloud)"]
        Immich["Immich (Photos & AI Search)"]
        PG["PostgreSQL 16"]
        Redis["Redis In-Memory Cache"]
    end

    subgraph "Media & Streaming"
        Jellyfin["Jellyfin (Hardware Transcode)"]
        Arr["Radarr / Sonarr / Prowlarr"]
        Qbit["qBittorrent-nox"]
    end

    subgraph "Observability & Automation"
        HA["Home Assistant Core"]
        MQTT["Mosquitto MQTT Broker"]
        Prom["Prometheus + Grafana"]
        Uptime["Uptime Kuma"]
    end

    subgraph "Local AI Lab"
        Ollama["Ollama (Llama 3, DeepSeek, Mistral)"]
        WebUI["Open WebUI Interface"]
    end
```

---

## 5. Architecture, Tech Stack & Directory Tree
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

## 6. Security, Hardening & Zero-Port-Forward Shield
- **No WAN Port Forwarding:** Router ports 80, 443, and 22 remain closed to the public internet.
- **Encrypted Remote Mesh:** Tailscale provides WireGuard-based end-to-end encrypted remote management.
- **Cloudflare Zero Trust Ingress:** Web applications exposed to public URLs pass through Cloudflare edge proxy with Web Application Firewall (WAF) and optional SSO email OTP access policies.
- **SSH Hardening:** Ed25519 public key authentication only, root direct login disabled, local subnet bindings only.
- **Container Non-Root Security:** All application containers run under unprivileged service users (`PUID=1000`, `PGID=1000`).

---

## 7. Telemetry, Health & Monitoring
The `compose/monitoring` stack provides continuous observability:
- **Node Exporter:** Real-time host CPU temperature, memory, disk I/O, and network throughput.
- **cAdvisor:** Per-container resource consumption tracking.
- **Prometheus & Grafana:** 30-day historical metrics with pre-configured homelab performance dashboards.
- **Uptime Kuma:** Automated 60-second health pings delivering alerts to Telegram or Discord if any container fails.

---

## 8. Autonomous 3-2-1 Data Backup Strategy
- **Copy 1 (Live Data):** Production datasets hosted on mirrored NVMe and ZFS pools.
- **Copy 2 (Local Snapshot Backup):** Hourly copy-on-write ZFS snapshots (Sanoid) + nightly database dumps to secondary storage (`scripts/backup_databases.sh`).
- **Copy 3 (Encrypted Cloud Backup):** Nightly encrypted, deduplicated push to Backblaze B2 via Restic / Rclone.

---

## 9. Installation, Stacks Deployment & Verification

### Step 1: Clone Repository & Configure Environment
```bash
git clone https://github.com/umutocguder/home-server.git /opt/homelab
cd /opt/homelab/compose
cp .env.example .env
nano .env  # Configure PUID, PGID, and domain settings
```

### Step 2: Launch Core Infrastructure
```bash
cd /opt/homelab/compose/core
docker compose up -d
```

### Step 3: Launch Application Stacks
```bash
# Launch Storage & Photos
cd /opt/homelab/compose/storage-cloud && docker compose up -d

# Launch Monitoring
cd /opt/homelab/compose/monitoring && docker compose up -d

# Launch Home Automation
cd /opt/homelab/compose/home-automation && docker compose up -d
```

### Step 4: Health Verification
```bash
bash /opt/homelab/scripts/health_check.sh
```

---

## 10. 11Hopem Attribution & Legal
Created by [11Hopem](https://11hopem.com).
Copyright (c) 2026 11Hopem. All rights reserved.
Licensed under 11Hopem Proprietary License.
