#!/usr/bin/env bash
set -euo pipefail
for f in AGENTS.md versions.env schematic.yaml talconfig.yaml patches/common.yaml inventory/clusters.yaml scripts/kexec-talos.sh; do
  [[ -f "$f" ]] || { echo "[FAIL] Missing $f" >&2; exit 1; }
done
bash -n scripts/kexec-talos.sh scripts/gen-node.sh scripts/validate.sh
echo "[PASS] talos-infra structure & shell syntax valid."
