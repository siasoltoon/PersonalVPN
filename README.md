# PersonalVPN

A small, security-conscious starter project for a personal WireGuard VPN used by the owner's iPhone and Windows laptop.

> Important: GitHub Actions is used only to validate project files. GitHub-hosted runners are short-lived CI machines, not VPN servers. This repository does not expose a VPN endpoint from Actions or keep a runner alive as a network service. A real VPN requires an independently authorized, reachable host.

## Project goals

- Keep server and client configuration examples version-controlled without real credentials.
- Validate example files automatically with GitHub Actions.
- Keep private keys and generated client profiles out of Git.
- Document a safe deployment path for a host the owner controls.

## Repository layout

- config/ — placeholder-only WireGuard examples.
- scripts/ — local validation helpers.
- docs/ — architecture and deployment notes.
- .github/workflows/ — CI checks only.

## Security rules

1. Never commit a real PrivateKey, preshared key, access token, or complete client profile.
2. Generate private keys on the device or trusted host where they will be used.
3. Share client configuration through a secure channel; QR codes contain the client's private key.
4. Restrict the server firewall to the required WireGuard UDP port.
5. Keep the host patched and maintain a recovery copy of configuration outside the public repository.

## Current status

This is the initial project scaffold. No VPN server is deployed by this repository, and no working VPN endpoint is included.

See docs/architecture.md.
