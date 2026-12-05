#!/bin/sh
# Crane Cloud entrypoint: build Xray config from the UUID env var,
# so the client id never lives in the public image.
# Required env: UUID (VLESS client id)
set -e
if [ -z "$UUID" ]; then
  echo "UUID env var is required" >&2
  exit 1
fi
mkdir -p /etc/xray
cat > /etc/xray/config.json <<EOF
{
  "log": {"loglevel": "warning"},
  "inbounds": [{
    "port": 8080,
    "protocol": "vless",
    "settings": {
      "clients": [{"id": "$UUID"}],
      "decryption": "none"
    },
    "streamSettings": {
      "network": "ws",
      "wsSettings": {"path": "/vless"},
      "security": "none"
    }
  }],
  "outbounds": [{"protocol": "freedom"}]
}
EOF
exec /usr/bin/xray -config /etc/xray/config.json
