# Architecture and deployment notes

## Intended design

- WireGuard is the initial VPN protocol.
- Each device (for example, iPhone and Windows laptop) receives its own key pair and tunnel address.
- The server stores its own private key and a peer entry containing each client's public key.
- Each client stores its own private key and the server's public key.
- GitHub Actions checks repository examples; it is not the VPN endpoint.

## Why Actions cannot be the VPN server

GitHub-hosted Actions runners are temporary CI workers. A job ending destroys the runner environment. They are not a supported always-on hosting product, and this project does not use them as a public VPN, reverse tunnel, or persistent remote-access host.

To have a working VPN, deploy WireGuard on a separate host that you own or are explicitly authorized to administer. This can be an existing home server or another permitted hosting environment; this repository does not provision or pay for hosting.

## Key handling

1. Generate the server private key on the server itself.
2. Generate a separate client private key for each device.
3. Exchange only public keys between peers.
4. Keep real .conf files, private keys, preshared keys, and QR images out of this public repository.
5. If a device is lost, remove its peer from the server and create a new key pair.

## Example addressing

The examples reserve 10.66.66.0/24:
- Server: 10.66.66.1
- iPhone: 10.66.66.2
- Windows laptop: 10.66.66.3

These are documentation examples only. Check that the chosen subnet does not overlap with the local networks used by your devices.

## Network requirements

A real deployment needs:
- A reachable public endpoint or a supported network path to the host.
- UDP reachability for the configured WireGuard listen port.
- IP forwarding and appropriate firewall/NAT rules if clients should route internet traffic through the server.
- A host and network where operating a VPN is permitted.

## Performance

Throughput depends on the host CPU, network route, bandwidth limits, packet loss, and client network. A fast protocol cannot compensate for a slow or congested host/network.
