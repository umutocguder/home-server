<!-- Created by 11Hopem -->
# 05 — Security, Hardening & Isolation Shield

Securing a 24/7 home server prevents unauthorized lateral movement within your home network and protects private self-hosted files.

---

## 1. Operating System Hardening Checklist

### 1.1 Secure Shell (SSH) Configuration (`/etc/ssh/sshd_config`)
- [x] **Disable Password Authentication:** Force Ed25519 or RSA 4096-bit public key authentication only.
- [x] **Disable Root Direct Password Login:** Set `PermitRootLogin prohibit-password` or `no`.
- [x] **Limit SSH to Private Interfaces:** Bind SSH to the internal LAN IP and Tailscale interface only (`ListenAddress 192.168.1.100`, `ListenAddress 100.x.y.z`).
- [x] **Set Client Alive Intervals:** Cleanly disconnect zombie SSH sessions (`ClientAliveInterval 300`, `ClientAliveCountMax 2`).

### 1.2 Firewall (UFW) Configuration
```bash
# Default policies: Deny incoming, allow outgoing
sudo ufw default deny incoming
sudo ufw default allow outgoing

# Allow local network traffic (e.g., 192.168.1.0/24)
sudo ufw allow from 192.168.1.0/24 to any

# Allow Tailscale overlay network
sudo ufw allow in on tailscale0

# Enable firewall
sudo ufw enable
```

### 1.3 Automated Intrusion Defense (Fail2ban / CrowdSec)
- Deploy Fail2ban or CrowdSec to automatically drop brute-force attempts against SSH, Reverse Proxy, or Nextcloud logins.
- Configure jail parameters with a 5-attempt threshold and progressive ban durations.

---

## 2. Container Isolation & Docker Security
1. **Never Run Containers as Root:** Enforce standard User ID (`PUID=1000`) and Group ID (`PGID=1000`) across all Docker compose services.
2. **Restrict Privileged Flags:** Avoid `privileged: true` unless strictly passing hardware peripherals (such as a Zigbee/Z-Wave USB controller or Intel `/dev/dri` GPU for transcoding).
3. **Internal Docker Networks:** Segregate frontend public-facing containers (Reverse Proxy) from sensitive backend internal databases (PostgreSQL, Redis) using isolated Docker bridges.
4. **Environment Secrets:** Store passwords and API tokens exclusively in root-only `.env` files (`chmod 600 .env`) that are strictly excluded from version control via `.gitignore`.
5. **Automatic Security Patches:** Enable Debian/Ubuntu `unattended-upgrades` to automatically apply kernel and security vulnerability patches without manual intervention.
