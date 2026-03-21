# Grudge Origins — Server Deployment Guide

## Overview
- **VPS**: 74.208.155.229 (Grudge Studio backend)
- **Game download**: `https://assets.grudge-studio.com/releases/GrudgeOrigins-v*.zip`
- **Game metaserver** (future): `game.grudge-studio.com:6112`
- **Launcher API**: `https://launcher.grudge-studio.com`

## 1. Upload Game Release to CDN

Upload the zip to Cloudflare R2 via wrangler:

```bash
npx wrangler r2 object put grudge-assets/releases/GrudgeOrigins-v1.0.1.zip \
  --file=D:\GrudgeOrigins-v1.0.1.zip
```

Download URL: `https://assets.grudge-studio.com/releases/GrudgeOrigins-v1.0.1.zip`

## 2. Add Launcher API Download Route

Add to the launcher-api service (`/opt/grudge-studio-backend/services/launcher-api/`):

```javascript
// GET /download/grudge-origins
router.get('/download/grudge-origins', (req, res) => {
  const version = '1.0.1';
  const downloadUrl = `https://assets.grudge-studio.com/releases/GrudgeOrigins-v${version}.zip`;
  res.redirect(downloadUrl);
});

// GET /download/grudge-origins/version
router.get('/download/grudge-origins/version', (req, res) => {
  res.json({
    game: 'grudge-origins',
    version: '1.0.1',
    download_url: 'https://assets.grudge-studio.com/releases/GrudgeOrigins-v1.0.1.zip',
    size_mb: 34.5,
    checksum: null,  // TODO: add SHA256
    updated_at: new Date().toISOString()
  });
});
```

## 3. Cloudflare DNS Setup for Game Server

Add an A record in Cloudflare for the game metaserver:

```
Type: A
Name: game
Content: 74.208.155.229
Proxy: DNS only (grey cloud) — IMPORTANT: Must be DNS-only for UDP/TCP gaming traffic
TTL: Auto
```

This makes `game.grudge-studio.com` resolve to the VPS IP.

## 4. Metaserver Deployment (Future)

The Stratagus metaserver is a C binary from the Stratagus source tree.
To deploy on the VPS:

```bash
# On VPS:
ssh root@74.208.155.229

# Clone Stratagus and build just the metaserver
git clone https://github.com/Wargus/stratagus.git /opt/stratagus-metaserver
cd /opt/stratagus-metaserver
mkdir build && cd build
cmake .. -DENABLE_METASERVER=ON
make metaserver

# Run as systemd service
cat > /etc/systemd/system/grudge-metaserver.service << 'EOF'
[Unit]
Description=Grudge Origins Metaserver
After=network.target

[Service]
ExecStart=/opt/stratagus-metaserver/build/metaserver
Restart=always
RestartSec=5

[Install]
WantedBy=multi-user.target
EOF

systemctl enable --now grudge-metaserver
```

Or use Docker (see docker-compose.metaserver.yml).

## 5. Multiplayer Without Metaserver

Until the metaserver is deployed, players can still play multiplayer:

- **LAN**: Both players on same network, one creates game, other joins
- **Direct IP**: One player creates game, shares their IP, other enters it in "Join Game"
- **CLI Server Mode**: Run a dedicated server:
  ```
  GrudgeOrigins.exe -c multiplayer -G server,map=maps/skirmish/(2)mudlands.smp.gz,numplayers=2
  ```
- **CLI Client Mode**: Connect to server:
  ```
  GrudgeOrigins.exe -c multiplayer -G client,ip=SERVER_IP_HERE
  ```
