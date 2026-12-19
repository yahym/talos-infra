---
name: talos-node-ops
description: Provision, bootstrap via free Contabo kexec, and safely upgrade Talos Linux nodes across dev-eu, prod-eu, prod-us, and prod-asia.
---
# Talos Node Operations

## Low-Cost Workflow
1. Read `inventory/clusters.yaml` and `versions.env` first (never guess IPs or versions).
2. Use `scripts/gen-node.ps1` (Windows) or `scripts/gen-node.sh` (Linux) for node onboarding commands.
3. Run `scripts/kexec-talos.sh` WITHOUT `--execute` first to verify Contabo IP, `/24` or `/32` netmask, gateway, and interface.
4. Confirm disk name with `talosctl get disks --insecure --nodes <ip>` before applying config.

## Guardrails
- Never commit `controlplane.yaml`, `worker.yaml`, `talosconfig`, `talsecret.yaml`, or `kubeconfig`.
- Never run `talosctl reset` on production nodes without explicit human sign-off.
- Upgrades: upgrade one control-plane node at a time (`--preserve`), verify `talosctl health` before moving on.
- Record every new/upgraded node in `inventory/clusters.yaml`.
