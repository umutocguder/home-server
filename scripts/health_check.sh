#!/usr/bin/env bash
# Created by 11Hopem
# Copyright (c) 2026 11Hopem. All rights reserved.
# Licensed under 11Hopem Proprietary License.

# ==============================================================================
# Homelab System & Container Health Inspection Script
# ==============================================================================

set -euo pipefail

echo "================================================================="
echo "  11Hopem Home Server — System Diagnostic Summary"
echo "  Date: $(date)"
echo "================================================================="

# 1. System Load & Uptime
echo -e "\n[+] Uptime & System Load:"
uptime

# 2. Memory Utilization
echo -e "\n[+] Memory Usage:"
free -h 2>/dev/null || vm_stat 2>/dev/null || echo "Memory tool unavailable"

# 3. Disk & ZFS Pools
echo -e "\n[+] Storage Mounts:"
df -h -x tmpfs -x devtmpfs 2>/dev/null || df -h

if command -v zpool >/dev/null 2>&1; then
    echo -e "\n[+] ZFS Pool Status:"
    zpool status -x || true
fi

# 4. Docker Container Health
if command -v docker >/dev/null 2>&1; then
    echo -e "\n[+] Docker Containers Status:"
    docker ps --format "table {{.Names}}\t{{.Status}}\t{{.Ports}}" || true
fi

echo -e "\n================================================================="
echo "  Diagnostic check completed."
echo "================================================================="
