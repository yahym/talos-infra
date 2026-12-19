#!/usr/bin/env bash
set -euo pipefail

CLUSTER_NAME="${1:-}"
NODE_IP="${2:-}"
TALOS_VERSION="${3:-v1.14.8}"
SCHEMATIC_ID="${4:-dc7b152cb3ea99b821fcb7340ce7168313ce393d663740b791c36f6e95fc8586}"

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
