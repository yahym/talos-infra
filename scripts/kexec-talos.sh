#!/usr/bin/env bash
set -euo pipefail
# Free Contabo VPS Talos Linux boot loader via kexec (run from temporary Debian 12 as root).
# Dry-run by default: pass --execute to actually kexec into Talos maintenance mode.

SCHEMATIC_ID=""
TALOS_VERSION="v1.14.8"
EXECUTE="false"

while [[ $# -gt 0 ]]; do
  case "$1" in
    --schematic-id) SCHEMATIC_ID="$2"; shift 2 ;;
    --talos-version) TALOS_VERSION="$2"; shift 2 ;;
    --execute) EXECUTE="true"; shift ;;
    *) echo "Usage: $0 --schematic-id <ID> [--talos-version v1.14.8] [--execute]" >&2; exit 1 ;;
  esac
done

if [[ -z "${SCHEMATIC_ID}" ]]; then
  echo "ERROR: --schematic-id is required (generate from schematic.yaml at https://factory.talos.dev)" >&2
  exit 1
fi

IFACE="$(ip route show default | awk '{print $5; exit}')"
GW="$(ip route show default | awk '{print $3; exit}')"
CIDR="$(ip -4 addr show dev "${IFACE}" | awk '/inet / {print $2; exit}')"
IP="${CIDR%%/*}"
PREFIX="${CIDR##*/}"

if [[ "${PREFIX}" == "24" ]]; then
  NETMASK="255.255.255.0"
elif [[ "${PREFIX}" == "32" ]]; then
  NETMASK="255.255.255.255"
else
  NETMASK="$(python3 -c "import ipaddress,sys; print(ipaddress.IPv4Network('0.0.0.0/' + sys.argv[1]).netmask)" "${PREFIX}")"
fi

CMDLINE="talos.platform=metal console=tty0 console=ttyS0 init_on_alloc=1 slab_nomerge pti=on ip=${IP}::${GW}:${NETMASK}::${IFACE}:off"
BASE_URL="https://factory.talos.dev/image/${SCHEMATIC_ID}/${TALOS_VERSION}"

echo "Detected network: ip=${IP} gw=${GW} mask=${NETMASK} iface=${IFACE}"
echo "Kernel URL: ${BASE_URL}/kernel-amd64"
echo "Initrd URL: ${BASE_URL}/initramfs-amd64.xz"
echo "CMDLINE:    ${CMDLINE}"

if [[ "${EXECUTE}" != "true" ]]; then
  echo "[DRY-RUN] Re-run with --execute on the target Debian 12 VPS to boot Talos RAM image."
  exit 0
fi

apt-get update -qq
DEBIAN_FRONTEND=noninteractive apt-get install -y -qq kexec-tools wget
wget -q -O /tmp/vmlinuz "${BASE_URL}/kernel-amd64"
wget -q -O /tmp/initramfs.xz "${BASE_URL}/initramfs-amd64.xz"
kexec -l /tmp/vmlinuz --initrd=/tmp/initramfs.xz --command-line="${CMDLINE}"
echo "Booting into Talos maintenance mode via kexec..."
kexec -e
