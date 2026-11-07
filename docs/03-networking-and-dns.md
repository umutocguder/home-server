<!-- Created by 11Hopem -->
# 03 — Networking, DNS & Remote Access Architecture

A secure home server network architecture eliminates the risk of open router WAN ports by adopting zero-trust encrypted overlays, reverse proxies, and local split-horizon DNS resolution.

---

## 1. Network Topology Diagram

```mermaid
graph LR
    subgraph WAN ["Public Internet & Remote Devices"]
        RemoteLaptop["Mobile / Laptop"]
        Cloudflare["Cloudflare Zero Trust Edge"]
    end

    subgraph Router ["Home Gateway / Firewall"]
        Firewall["Firewall (Zero Port Forwards)"]
    end

    subgraph LAN ["Home Server Local Network"]
        ReverseProxy["Reverse Proxy (Nginx Proxy Manager / Caddy)"]
        LocalDNS["Local DNS / Ad-Blocker (Pi-hole / AdGuard Home)"]
        TailscaleNode["Tailscale Subnet Router"]
        Services["Containerized Services (Jellyfin, Nextcloud, Home Assistant)"]
    end

    RemoteLaptop -->|"Encrypted Tailscale Mesh"| TailscaleNode
    RemoteLaptop -->|"HTTPS via Cloudflare Tunnel"| Cloudflare
    Cloudflare -->|"Outbound Encrypted Tunnel"| ReverseProxy
    TailscaleNode --> Services
    ReverseProxy --> Services
    LocalDNS -.->|"Split-Horizon DNS"| ReverseProxy
```

---

## 2. Core Principles: The Zero-Port-Forward Philosophy

> [!IMPORTANT]
> **Never open direct incoming ports (e.g. 80, 443, 22) on your home router.**
> Consumer internet connections frequently rotate public IPs, expose home devices to constant automated bot scans, and bypass corporate or ISP CGNAT limitations.

### Recommended Remote Access Strategies:

1. **Tailscale / WireGuard Mesh VPN (Private Administration):**
   - Direct, encrypted peer-to-peer connection between your phone, laptop, and home server.
   - Works through any CGNAT, firewall, or mobile network with zero configuration.
   - Provides access to internal IP addresses (e.g., `192.168.1.100`) as if sitting on your home Wi-Fi.

2. **Cloudflare Tunnels (cloudflared) (Public Web Services):**
   - Outbound-only tunnel established from the home server to Cloudflare's global edge network.
   - Provides free SSL certificates, DDoS mitigation, and Cloudflare Access (SSO / OTP email authentication) before requests ever touch your home machine.

---

## 3. Local Split-Horizon DNS & SSL Certificates

### 3.1 DNS Architecture (AdGuard Home or Pi-hole)
- Configured as the primary DNS server on your home router's DHCP settings.
- Blocks tracking, ads, and telemetry at the network level for all household devices.
- Handles local DNS rewrites (e.g., `*.lab.internal` or `*.home.local` points directly to the Reverse Proxy IP `192.168.1.50`).

### 3.2 Automated Reverse Proxy & SSL (Caddy / Nginx Proxy Manager)
- Serves as the central traffic director terminating HTTPS.
- Utilizes the **DNS-01 ACME Challenge** via Cloudflare API to generate valid wildcard Let's Encrypt certificates (`*.yourdomain.com`) without exposing port 80 to the internet.
- Routes incoming domain names to the appropriate local Docker container port:
  - `jellyfin.yourdomain.com` $\rightarrow$ `http://127.0.0.1:8096`
  - `cloud.yourdomain.com` $\rightarrow$ `http://127.0.0.1:8080`
  - `home.yourdomain.com` $\rightarrow$ `http://127.0.0.1:8123`
