param(
    [Parameter(Mandatory = $true)][string]$ClusterName,
    [Parameter(Mandatory = $true)][string]$NodeIp,
    [string]$TalosVersion = "v1.9.5",
    [string]$SchematicId = "REPLACE_WITH_SCHEMATIC_ID"
)
$ErrorActionPreference = "Stop"

Write-Host "# Step 1: On fresh Debian 12 VPS as root (dry-run first):" -ForegroundColor Cyan
Write-Host "./scripts/kexec-talos.sh --schematic-id $SchematicId --talos-version $TalosVersion"
Write-Host "./scripts/kexec-talos.sh --schematic-id $SchematicId --talos-version $TalosVersion --execute"
Write-Host ""
Write-Host "# Step 2: From workstation (Windows or Linux) verify disk name:" -ForegroundColor Cyan
Write-Host "talosctl get disks --insecure --nodes $NodeIp"
Write-Host ""
Write-Host "# Step 3: Generate & apply config (do NOT commit generated secrets!):" -ForegroundColor Cyan
Write-Host "talhelper genconfig --config-file talconfig.yaml"
Write-Host "talosctl apply-config --insecure --nodes $NodeIp --file ./clusterconfig/$ClusterName-dev-eu-cp-1.yaml"
