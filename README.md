# talos-infra

Immutable **Talos Linux** node layer for Contabo Cloud VPS Plus clusters serving `edoit.eu` (EU, US, Asia).

## Quick Start (Free `kexec` Install on Contabo)

1. Generate your schematic ID from [schematic.yaml](schematic.yaml) at `https://factory.talos.dev` and store it in [versions.env](versions.env).
2. Update [inventory/clusters.yaml](inventory/clusters.yaml) and [talconfig.yaml](talconfig.yaml) with your Contabo VPS IPs (never commit generated secrets).
3. Run on a fresh Debian 12 VPS as `root`:
   ```bash
   ./scripts/kexec-talos.sh --schematic-id dc7b152cb3ea99b821fcb7340ce7168313ce393d663740b791c36f6e95fc8586 --talos-version v1.14.8
   ./scripts/kexec-talos.sh --schematic-id dc7b152cb3ea99b821fcb7340ce7168313ce393d663740b791c36f6e95fc8586 --talos-version v1.14.8 --execute
   ```
4. Apply Talos config from Windows or Linux:
   ```powershell
   ./scripts/gen-node.ps1 -ClusterName dev-eu -NodeIp <VPS_IP> -SchematicId <ID>
   ```
   ```bash
   ./scripts/gen-node.sh dev-eu <VPS_IP> v1.14.8 dc7b152cb3ea99b821fcb7340ce7168313ce393d663740b791c36f6e95fc8586
   ```

## Full Step-by-Step Guide
See `yahym/gitops-platform/docs/01-install-dev-eu.md` and `docs/04-promote-and-scale-prod.md`.

## Validation
- Windows: `./scripts/validate.ps1`
- Linux/WSL: `./scripts/validate.sh`
