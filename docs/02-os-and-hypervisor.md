<!-- Created by 11Hopem -->
# 02 — Operating System & Hypervisor Selection

Selecting the foundational operating system or hypervisor dictates how virtual machines, containers, storage pools, and management interfaces are deployed.

---

## 1. Top Operating Systems for Home Servers

```mermaid
graph TD
    A["Home Server Physical Hardware"] --> B{"Hypervisor vs Bare Metal"}
    B -->|"Type 1 Hypervisor (Recommended for Flexibility)"| C["Proxmox Virtual Environment (PVE)"]
    B -->|"Storage & NAS Centric"| D["TrueNAS SCALE"]
    B -->|"Pure Docker / Bare-Metal Minimal"| E["Debian 12 / Ubuntu Server 24.04 LTS"]
    B -->|"Mixed Disk Media Server"| F["Unraid"]

    C --> C1["LXC Lightweight Containers (Docker inside)"]
    C --> C2["Full Virtual Machines (Home Assistant OS, Windows, etc.)"]
    C --> C3["Native ZFS & Proxmox Backup Server Integration"]
```

---

## 2. Detailed Platform Comparison

### 2.1 Proxmox VE (PVE) — Highly Recommended
- **Base:** Debian Linux with custom enterprise-grade KVM and LXC kernel.
- **Strengths:**
  - Type-1 Hypervisor with negligible virtualization overhead.
  - Mix of lightweight LXC containers (near bare-metal efficiency) and full KVM virtual machines.
  - Built-in web administration, cluster support, and software-defined networking.
  - Native ZFS support for storage pools and snapshots.
  - Automated differential backup support via Proxmox Backup Server (PBS).
- **Best For:** Developers who want to separate services into dedicated LXCs or VMs without risking host stability.

### 2.2 Debian 12 (Bookworm) / Ubuntu 24.04 LTS — Minimalist Bare-Metal
- **Base:** Upstream pure Linux.
- **Strengths:**
  - Zero virtualization layers; directly runs Docker Engine + Docker Compose.
  - Maximum hardware resource utilization (CPU, memory, GPU passthrough).
  - Cleanest environment with the smallest attack surface and maintenance overhead.
- **Best For:** Dedicated Docker-only home servers that do not require independent virtual machines.

### 2.3 TrueNAS SCALE — Storage-First Platform
- **Base:** Debian Linux with OpenZFS.
- **Strengths:**
  - Industry-leading ZFS storage management via visual web dashboard.
  - Native SMB, NFS, and iSCSI sharing configurations.
  - Built-in Docker and container application catalog.
- **Best For:** Setups where reliable multi-terabyte data preservation, RAID-Z, and network-attached storage are the primary priorities.

---

## 3. Recommended Architecture: Proxmox VE + Debian Docker LXC
For the ultimate blend of safety, snapshotting, and performance:
1. **Base Layer:** Proxmox VE installed directly on the physical machine.
2. **LXC 100 (Core Services):** Debian 12 unprivileged LXC running Docker Engine (reverse proxy, DNS, auth).
3. **LXC 101 (Media & Downloads):** LXC with Intel GPU passthrough (`/dev/dri`) running Jellyfin and download stack.
4. **VM 200 (Home Assistant OS):** Dedicated VM running Home Assistant Supervised for bulletproof home automation.
5. **Storage:** Physical HDDs configured directly in ZFS pool on Proxmox and passed into containers via bind mounts.
