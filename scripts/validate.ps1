$ErrorActionPreference = "Stop"
$required = @("AGENTS.md", "versions.env", "schematic.yaml", "talconfig.yaml", "patches\common.yaml", "inventory\clusters.yaml", "scripts\kexec-talos.sh")
$missing = $required | Where-Object { -not (Test-Path $_) }
if ($missing) {
    Write-Error "Missing required files: $($missing -join ', ')"
    exit 1
}
$forbidden = @("talosconfig", "controlplane.yaml", "worker.yaml", "talsecret.yaml", "kubeconfig") | Where-Object { Test-Path $_ }
if ($forbidden) {
    Write-Warning "Local secret/config files present (verify .gitignore): $($forbidden -join ', ')"
}
Write-Host "[PASS] talos-infra structure valid." -ForegroundColor Green
