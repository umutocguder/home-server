<!-- Created by 11Hopem -->
# 07 — Step-by-Step Implementation & Commissioning Checklist

This actionable checklist guides the setup process from unpacking physical hardware to running an automated production home cloud.

---

## Phase 1: Hardware Assembly & BIOS Tuning
- [ ] Install RAM, NVMe boot drives, and SATA HDDs securely.
- [ ] Connect server to Gigabit or 2.5GbE Ethernet port directly to router or managed switch.
- [ ] Connect Line-Interactive UPS via power cord and USB communication cable.
- [ ] Power on and enter BIOS / UEFI:
  - [ ] **Enable Virtualization:** Intel VT-x / VT-d or AMD-V / AMD IOMMU.
  - [ ] **Power Failure State:** Set `AC Power Recovery` to `Always On` or `Last State` (ensures server reboots automatically after power cuts).
  - [ ] **Energy Savings:** Enable PCIe ASPM (Active State Power Management) and Intel C-States (allows idle package C8/C10 for minimum wattage).
  - [ ] **Boot Order:** Set NVMe SSD as primary boot device.

---

## Phase 2: Base Operating System Installation
- [ ] Create installation media using Ventoy or BalenaEtcher with Proxmox VE 8.x or Debian 12 ISO.
- [ ] Install OS onto the primary mirrored NVMe SSDs.
- [ ] Assign a deterministic Static IP (e.g., `192.168.1.100/24`) and gateway (`192.168.1.1`).
- [ ] Configure hostname (e.g., `srv-home.lab` or `srv-node01`).

---

## Phase 3: Base OS Hardening & Network Verification
- [ ] Verify internet connectivity and update package repositories (`apt update && apt dist-upgrade -y`).
- [ ] Copy SSH Ed25519 public key from your main computer (`ssh-copy-id user@192.168.1.100`).
- [ ] Disable password authentication in `/etc/ssh/sshd_config`.
- [ ] Configure UFW firewall rules (allow 192.168.1.0/24, allow tailscale0).
- [ ] Install Tailscale and authenticate device to personal mesh network.

---

## Phase 4: ZFS Storage Pools & Directory Layout
- [ ] Inspect raw block devices with `lsblk -o NAME,SIZE,FSTYPE,MODEL,SERIAL`.
- [ ] Create the main mass storage pool (e.g., `zpool create -f tank mirror /dev/sda /dev/sdb`).
- [ ] Create application datasets (`tank/appdata`, `tank/media`, `tank/photos`, `tank/databases`, `tank/backups`).
- [ ] Enable ZFS compression (`zfs set compression=zstd tank`).

---

## Phase 5: Container Runtime & Orchestration
- [ ] Install official Docker Engine and Docker Compose V2 plugin.
- [ ] Create dedicated service user (`homelab` with UID 1000, GID 1000) and add to `docker` group.
- [ ] Create modular directory structure under `/opt/homelab` or `/tank/appdata`.

---

## Phase 6: Stack Deployment (Ordered Sequence)
- [ ] **Step 6.1 — Core Infrastructure:** Deploy `compose/core/docker-compose.yml` (Reverse Proxy, Local DNS, Cloudflare Tunnel).
- [ ] **Step 6.2 — Storage & Cloud:** Deploy `compose/storage-cloud/docker-compose.yml` (Nextcloud / Immich).
- [ ] **Step 6.3 — Monitoring & Telemetry:** Deploy `compose/monitoring/docker-compose.yml` (Prometheus, Grafana, Uptime Kuma).
- [ ] **Step 6.4 — Home Automation:** Deploy `compose/home-automation/docker-compose.yml` (Home Assistant, MQTT).
- [ ] **Step 6.5 — Media Services:** Deploy `compose/media/docker-compose.yml` (Jellyfin with hardware transcoding).

---

## Phase 7: Verification & Final Acceptance
- [ ] Verify all containers report `healthy` in `docker ps`.
- [ ] Verify SSL certificates issue successfully without port forwarding.
- [ ] Test access from external network via Tailscale (Wi-Fi disconnected).
- [ ] Perform live UPS test: Disconnect wall power plug and verify NUT logs event and starts countdown.
- [ ] Trigger an initial full backup snapshot with Restic / PBS and confirm offsite replication.
