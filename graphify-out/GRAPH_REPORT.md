# Graph Report - home-server  (2026-11-08)

## Corpus Check
- 20 files · ~6,524 words
- Verdict: corpus is large enough that graph structure adds value.
- Unclassified: 4 file(s) not represented in the graph (top: (none) 3, .example 1)

## Summary
- 290 nodes · 270 edges · 29 communities (25 shown, 4 thin omitted)
- Extraction: 100% EXTRACTED · 0% INFERRED · 0% AMBIGUOUS
- Token cost: 0 input · 0 output

## Graph Freshness
- Built from commit: `8e9f7374`
- Run `git rev-parse HEAD` and compare to check if the graph is stale.
- Run `graphify update .` after code changes (no API cost).

## Community Hubs (Navigation)
- open-webui
- node-exporter
- immich-server
- adguard-home
- homeassistant
- home-server (Homelab Infrastructure Blueprint)
- validate-configs
- tailscale
- zigbee2mqtt
- cadvisor
- grafana
- 01 — Hardware Architecture & Sizing Guide
- 07 — Step-by-Step Implementation & Commissioning Checklist
- AGENTS.md
- reverse-proxy
- nextcloud
- 02 — Operating System & Hypervisor Selection
- 03 — Networking, DNS & Remote Access Architecture
- 06 — Backup Strategy & Disaster Recovery Runbook
- portainer
- uptime-kuma
- postgres-db
- 1. Operating System Hardening Checklist
- 2026-11-07 16:45 — Initial Homelab Infrastructure Architecture & Scaffolding
- 04 — Storage Architecture & ZFS Configuration
- backup_databases.sh
- health_check.sh
- update_all_stacks.sh

## God Nodes (most connected - your core abstractions)
1. `home-server (Homelab Infrastructure Blueprint)` - 11 edges
2. `open-webui` - 9 edges
3. `tailscale` - 9 edges
4. `zigbee2mqtt` - 9 edges
5. `cadvisor` - 9 edges
6. `grafana` - 9 edges
7. `immich-server` - 9 edges
8. `ollama` - 8 edges
9. `reverse-proxy` - 8 edges
10. `adguard-home` - 8 edges

## Surprising Connections (you probably didn't know these)
- None detected - all connections are within the same source files.

## Import Cycles
- None detected.

## Communities (29 total, 4 thin omitted)

### Community 0 - "open-webui"
Cohesion: 0.08
Nodes (23): driver, name, networks, ai-network, container_name, environment, image, networks (+15 more)

### Community 1 - "node-exporter"
Cohesion: 0.09
Nodes (22): driver, name, networks, monitoring-network, command, container_name, image, networks (+14 more)

### Community 2 - "immich-server"
Cohesion: 0.09
Nodes (22): container_name, depends_on, environment, image, networks, ports, restart, volumes (+14 more)

### Community 3 - "adguard-home"
Cohesion: 0.09
Nodes (21): container_name, environment, image, networks, ports, restart, volumes, command (+13 more)

### Community 4 - "homeassistant"
Cohesion: 0.12
Nodes (16): container_name, environment, image, network_mode, privileged, restart, volumes, container_name (+8 more)

### Community 5 - "home-server (Homelab Infrastructure Blueprint)"
Cohesion: 0.12
Nodes (15): 10. 11Hopem Attribution & Legal, 1. Project Title, Brand Logo & Vision, 2. Live Links & Project Registry, 3. Real-World Operational Context, 4. Key Modules & Services Breakdown, 5. Architecture, Tech Stack & Directory Tree, 6. Security, Hardening & Zero-Port-Forward Shield, 7. Telemetry, Health & Monitoring (+7 more)

### Community 6 - "validate-configs"
Cohesion: 0.13
Nodes (14): jobs, validate-configs, name, on, pull_request, push, branches, branches (+6 more)

### Community 7 - "tailscale"
Cohesion: 0.22
Nodes (9): tailscale, cap_add, container_name, environment, hostname, image, networks, restart (+1 more)

### Community 8 - "zigbee2mqtt"
Cohesion: 0.22
Nodes (9): zigbee2mqtt, container_name, depends_on, devices, environment, image, ports, restart (+1 more)

### Community 9 - "cadvisor"
Cohesion: 0.22
Nodes (9): container_name, devices, image, networks, ports, privileged, restart, volumes (+1 more)

### Community 10 - "grafana"
Cohesion: 0.22
Nodes (9): container_name, depends_on, environment, image, networks, ports, restart, volumes (+1 more)

### Community 11 - "01 — Hardware Architecture & Sizing Guide"
Cohesion: 0.22
Nodes (8): 01 — Hardware Architecture & Sizing Guide, 1. Hardware Form Factor Comparison, 2.1 Processor (CPU), 2.2 Memory (RAM), 2.3 Storage Architecture, 2. Recommended Component Sizing, 3. Power Protection (UPS), 4. Cooling, Noise & Physical Placement

### Community 12 - "07 — Step-by-Step Implementation & Commissioning Checklist"
Cohesion: 0.22
Nodes (8): 07 — Step-by-Step Implementation & Commissioning Checklist, Phase 1: Hardware Assembly & BIOS Tuning, Phase 2: Base Operating System Installation, Phase 3: Base OS Hardening & Network Verification, Phase 4: ZFS Storage Pools & Directory Layout, Phase 5: Container Runtime & Orchestration, Phase 6: Stack Deployment (Ordered Sequence), Phase 7: Verification & Final Acceptance

### Community 13 - "AGENTS.md"
Cohesion: 0.25
Nodes (7): 1. Project Overview & Scope, 2. Directory Architecture, 3. Operational Standards, AGENTS.md — home-server Architecture & Engineering Guidelines, Copyright (c) 2026 11Hopem. All rights reserved., Created by 11Hopem, Licensed under 11Hopem Proprietary License.

### Community 14 - "reverse-proxy"
Cohesion: 0.25
Nodes (8): container_name, environment, image, networks, ports, restart, volumes, reverse-proxy

### Community 15 - "nextcloud"
Cohesion: 0.25
Nodes (8): container_name, depends_on, environment, image, networks, restart, volumes, nextcloud

### Community 16 - "02 — Operating System & Hypervisor Selection"
Cohesion: 0.25
Nodes (7): 02 — Operating System & Hypervisor Selection, 1. Top Operating Systems for Home Servers, 2.1 Proxmox VE (PVE) — Highly Recommended, 2.2 Debian 12 (Bookworm) / Ubuntu 24.04 LTS — Minimalist Bare-Metal, 2.3 TrueNAS SCALE — Storage-First Platform, 2. Detailed Platform Comparison, 3. Recommended Architecture: Proxmox VE + Debian Docker LXC

### Community 17 - "03 — Networking, DNS & Remote Access Architecture"
Cohesion: 0.25
Nodes (7): 03 — Networking, DNS & Remote Access Architecture, 1. Network Topology Diagram, 2. Core Principles: The Zero-Port-Forward Philosophy, 3.1 DNS Architecture (AdGuard Home or Pi-hole), 3.2 Automated Reverse Proxy & SSL (Caddy / Nginx Proxy Manager), 3. Local Split-Horizon DNS & SSL Certificates, Recommended Remote Access Strategies:

### Community 18 - "06 — Backup Strategy & Disaster Recovery Runbook"
Cohesion: 0.25
Nodes (7): 06 — Backup Strategy & Disaster Recovery Runbook, 1. The 3-2-1 Homelab Backup Architecture, 2.1 Tier 1: Local Rapid Recovery (RTO < 1 Hour), 2.2 Tier 2: Encrypted Offsite Disaster Recovery (RTO < 24 Hours), 2. Backup Tier Specifications, 3. Database Cold vs Hot Dumping, 4. Disaster Recovery Runbook (Bare-Metal Rebuild)

### Community 19 - "portainer"
Cohesion: 0.29
Nodes (7): container_name, image, networks, ports, restart, volumes, portainer

### Community 20 - "uptime-kuma"
Cohesion: 0.29
Nodes (7): uptime-kuma, container_name, image, networks, ports, restart, volumes

### Community 21 - "postgres-db"
Cohesion: 0.29
Nodes (7): container_name, environment, image, networks, restart, volumes, postgres-db

### Community 22 - "1. Operating System Hardening Checklist"
Cohesion: 0.29
Nodes (6): 05 — Security, Hardening & Isolation Shield, 1.1 Secure Shell (SSH) Configuration (`/etc/ssh/sshd_config`), 1.2 Firewall (UFW) Configuration, 1.3 Automated Intrusion Defense (Fail2ban / CrowdSec), 1. Operating System Hardening Checklist, 2. Container Isolation & Docker Security

### Community 23 - "2026-11-07 16:45 — Initial Homelab Infrastructure Architecture & Scaffolding"
Cohesion: 0.29
Nodes (6): 2026-11-07 16:45 — Initial Homelab Infrastructure Architecture & Scaffolding, Affected Files & Components, Current State & Verification, Task & Purpose, Technical Decisions & Architecture, WORKLOG — home-server

### Community 24 - "04 — Storage Architecture & ZFS Configuration"
Cohesion: 0.33
Nodes (5): 04 — Storage Architecture & ZFS Configuration, 1. Storage Pool Topology, 2. Choosing Between Mirror vs RAID-Z2, 3. Dataset Tunings & Record Sizes, 4. Maintenance & Automated Scrubbing

## Knowledge Gaps
- **4 thin communities (<3 nodes) omitted from report** — run `graphify query` to explore isolated nodes.

## Suggested Questions
_Questions this graph is uniquely positioned to answer:_

- **Why does `services` connect `node-exporter` to `cadvisor`, `grafana`, `uptime-kuma`?**
  _High betweenness centrality (0.022) - this node is a cross-community bridge._
- **Should `open-webui` be split into smaller, more focused modules?**
  _Cohesion score 0.08333333333333333 - nodes in this community are weakly interconnected._
- **Why does `services` connect `adguard-home` to `portainer`, `reverse-proxy`, `tailscale`?**
  _High betweenness centrality (0.020) - this node is a cross-community bridge._
- **Should `node-exporter` be split into smaller, more focused modules?**
  _Cohesion score 0.08695652173913043 - nodes in this community are weakly interconnected._
- **Why does `services` connect `immich-server` to `postgres-db`, `nextcloud`?**
  _High betweenness centrality (0.013) - this node is a cross-community bridge._
- **Should `immich-server` be split into smaller, more focused modules?**
  _Cohesion score 0.08695652173913043 - nodes in this community are weakly interconnected._
- **Should `adguard-home` be split into smaller, more focused modules?**
  _Cohesion score 0.09090909090909091 - nodes in this community are weakly interconnected._