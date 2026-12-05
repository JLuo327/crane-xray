# crane-xray

Xray image for a VLESS+WS node on Crane Cloud.

- Base: `teddysun/xray:latest`, config generated at container start from the
  `UUID` env var (the VLESS client id), so no secret is baked into the image.
- Inbound: VLESS, port 8080, WebSocket path `/vless`, no TLS inside the
  container (Crane's ingress terminates TLS on 443).
- Deploy on Crane Cloud with image `ghcr.io/jluo327/crane-xray:latest`,
  port `8080`, env `UUID=<vless client id>`.
- Client link (after deploy, replace `<domain>` with the Crane app domain):
  `vless://<UUID>@<domain>:443?encryption=none&security=tls&sni=<domain>&type=ws&path=%2Fvless#Crane-VLESS`
