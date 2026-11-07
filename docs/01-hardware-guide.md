<!-- Created by 11Hopem -->
# 01 — Hardware Architecture & Sizing Guide

This guide details the physical hardware selection, component sizing, power efficiency, and uninterruptible power supply (UPS) requirements for building a reliable, 24/7 home server and homelab environment.

---

## 1. Hardware Form Factor Comparison

| Architecture | Ideal Use Case | Pros | Cons | Typical Idle Power |
|---|---|---|---|---|
| **Mini PC (Intel N100 / AMD 5800U)** | Low power, Home Assistant, Pi-hole, Light Docker | Ultra-low power (6-15W), silent, compact, affordable | Limited 3.5" HDD bays (usually 1x NVMe + 1x 2.5" SATA) | 6W – 15W |
| **Custom Micro-ATX / Mini-ITX Tower** | Balanced Homelab, TrueNAS, ZFS Storage + VMs | 4–8x 3.5" drive bays, PCIe expansion (10GbE, GPU), ECC support | Larger footprint, slightly higher initial cost | 25W – 45W |
| **Repurposed Desktop / Office PC** | Budget starter lab (OptiPlex, Elitedesk, ThinkCentre) | Lowest barrier to entry, abundant used market | Power efficiency varies, limited drive bays | 20W – 50W |
| **Enterprise 1U / 2U Rackmount (PowerEdge / ProLiant)** | Heavy virtualization, enterprise training | Massive RAM & core density, IPMI/iDRAC, hot-swap bays | High noise level (screaming fans), high idle power draw | 80W – 200W+ |

---

## 2. Recommended Component Sizing

### 2.1 Processor (CPU)
- **Minimum:** 4 cores / 4 threads (e.g., Intel Alder Lake-N N100 / N305 or AMD Ryzen 5 4500U).
- **Sweet Spot:** 8 cores / 16 threads with integrated graphics (e.g., Intel Core i5-13500 / 14500 with Intel QuickSync for transcoding, or AMD Ryzen 7 5700G / 7700).
- **QuickSync Transcoding Note:** If running Jellyfin or Plex, Intel 7th Gen or newer with Iris/UHD iGPU provides hardware-accelerated 4K HDR HEVC to 1080p tone-mapped transcoding with near-zero CPU load.

### 2.2 Memory (RAM)
- **Minimum:** 16 GB DDR4/DDR5.
- **Recommended (Sweet Spot):** 32 GB to 64 GB non-ECC or ECC (if supported by motherboard/CPU).
- **ZFS Rule of Thumb:** Allocate at least 1 GB of RAM per 1 TB of ZFS storage pool for the ARC (Adaptive Replacement Cache) when heavy deduplication or fast read caching is desired.

### 2.3 Storage Architecture
- **Boot Drive:** Mirrored NVMe SSDs (or single reliable NVMe with automated config backups) — 256 GB to 512 GB.
- **Fast Application / Container Storage:** Dedicated NVMe pool for Docker volumes, VMs, databases, and container appdata.
- **Mass Data Storage (NAS / Media / Archives):**
  - Enterprise SATA HDDs (CMR technology, e.g., Seagate IronWolf / Western Digital Red Plus or enterprise recertified Exos).
  - Configured in ZFS Mirror (RAID 1 equivalent) or RAID-Z2 (RAID 6 equivalent — tolerates 2 drive failures).

---

## 3. Power Protection (UPS)
A 24/7 server with ZFS or databases requires clean, uninterrupted power:
- **Topology:** Line-Interactive UPS (Pure Sine Wave or Simulated Sine Wave).
- **Capacity:** 650VA – 1000VA (provides 15 to 45 minutes of runtime for typical 30-50W loads).
- **Automated Shutdown via NUT / apcupsd:**
  - Connect UPS via USB to the server.
  - Install Network UPS Tools (NUT) to trigger a clean OS and container shutdown when battery reaches 20% remaining capacity.

---

## 4. Cooling, Noise & Physical Placement
1. **Airflow:** Ensure filtered intake and positive internal pressure to minimize dust buildup.
2. **Location:** A ventilated closet, utility room, or workspace corner away from moisture and direct sunlight.
3. **Fans:** High static-pressure PWM fans (e.g., Noctua NF-A12x25 or Arctic P12 PWM PST) for near-silent 24/7 operation.
