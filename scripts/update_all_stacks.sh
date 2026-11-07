#!/usr/bin/env bash
# Created by 11Hopem
# Copyright (c) 2026 11Hopem. All rights reserved.
# Licensed under 11Hopem Proprietary License.

# ==============================================================================
# Homelab Automated Rolling Update for All Docker Stacks
# ==============================================================================

set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PROJECT_ROOT="$(cd "${SCRIPT_DIR}/.." && pwd)"
COMPOSE_DIR="${PROJECT_ROOT}/compose"

STACKS=("core" "storage-cloud" "media" "monitoring" "home-automation" "ai-lab")

echo "================================================================="
echo "  11Hopem Home Server — Stacks Rolling Update"
echo "================================================================="

for stack in "${STACKS[@]}"; do
    target="${COMPOSE_DIR}/${stack}"
    if [ -f "${target}/docker-compose.yml" ]; then
        echo -e "\n[+] Updating stack: ${stack}..."
        (cd "${target}" && docker compose pull && docker compose up -d --remove-orphans)
    fi
done

echo -e "\n[+] Pruning orphaned dangling images..."
docker image prune -f || true

echo -e "\n[✓] All stacks have been refreshed and updated successfully."
