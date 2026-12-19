# AGENTS.md — `yahym/talos-infra`

Bare-metal / Contabo VPS layer for Talos Linux clusters powering `edoit.eu`.

## Read First (Low-Cost AI Rule)
1. `inventory/clusters.yaml` — source of truth for nodes, regions, IPs (placeholders), and sizing.
2. `versions.env` — pinned Talos, Kubernetes, and schematic versions.

## Key Paths
- `schematic.yaml` — Talos Image Factory extensions (`qemu-guest-agent`, `iscsi-tools`).
- `talconfig.yaml` + `patches/common.yaml` — declarative Talos cluster spec (`talhelper`).
- `scripts/kexec-talos.sh` — free Contabo Debian -> Talos `kexec` loader (dry-run by default).
- `scripts/gen-node.ps1` / `.sh` — renders node onboarding command snippets.
- `scripts/validate.ps1` / `.sh` — concise local validation summary.

## Guardrails
- Never commit `controlplane.yaml`, `worker.yaml`, `talosconfig`, `talsecret.yaml`, or `kubeconfig`.
- Never run `talosctl reset` or destructive upgrades without explicit human approval.
- Keep `kube-proxy` disabled (Cilium replaces it) and `allowSchedulingOnControlPlanes: true`.
- Update `inventory/clusters.yaml` after adding/upgrading any node.
