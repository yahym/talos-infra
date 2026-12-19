#!/usr/bin/env bash
set -euo pipefail

CLUSTER_NAME="${1:-}"
NODE_IP="${2:-}"
TALOS_VERSION="${3:-v1.9.5}"
SCHEMATIC_ID="${4:-REPLACE_WITH_SCHEMATIC_ID}"

if [[ -z "${CLUSTER_NAME}" || -z "${NODE_IP}" ]]; then
  echo "Usage: $0 <cluster-name> <node-ip> [talos-version] [schematic-id]" >&2
  exit 1
fi

cat <<EOF
# Step 1: On fresh Debian 12 VPS as root (dry-run first):
./scripts/kexec-talos.sh --schematic-id ${SCHEMATIC_ID} --talos-version ${TALOS_VERSION}
./scripts/kexec-talos.sh --schematic-id ${SCHEMATIC_ID} --talos-version ${TALOS_VERSION} --execute

# Step 2: From workstation verify disk name:
talosctl get disks --insecure --nodes ${NODE_IP}

# Step 3: Generate & apply config (do NOT commit generated secrets!):
talhelper genconfig --config-file talconfig.yaml
talosctl apply-config --insecure --nodes ${NODE_IP} --file ./clusterconfig/${CLUSTER_NAME}-dev-eu-cp-1.yaml
EOF
