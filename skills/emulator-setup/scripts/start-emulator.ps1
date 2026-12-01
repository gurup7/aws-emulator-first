param([int]$Port = 9297)
$ca = "$env:USERPROFILE\.aws\emulator\$Port\ca.pem"
function Test-Health { try { (curl.exe -sf --cacert $ca "https://127.0.0.1:$Port/__admin/health") -eq 'ok' } catch { $false } }

if ((Test-Path $ca) -and (Test-Health)) { Write-Output "Emulator already healthy on port $Port"; exit 0 }

# Use Podman if present, otherwise Docker
$rt = if (Get-Command podman -ErrorAction SilentlyContinue) { "podman" } elseif (Get-Command docker -ErrorAction SilentlyContinue) { "docker" } else { $null }
if (-not $rt) { Write-Error "No container runtime found. Install Podman or Docker."; exit 1 }
if ($rt -eq "podman") { podman machine start 2>$null | Out-Null }   # no-op if already running
$image = if ($rt -eq "podman") { "localhost/aws-emulator" } else { "aws-emulator" }

New-Item -ItemType Directory -Force "$env:USERPROFILE\.aws\emulator" | Out-Null
& $rt run -d --rm --name "aws-emulator-$Port" --memory=2g --memory-swap=2g `
  -p "127.0.0.1:${Port}:${Port}" `
  -v "$env:USERPROFILE\.aws\emulator:/home/emulator/.aws/emulator" `
  $image -p $Port --telemetry off | Out-Null

for ($i = 0; $i -lt 30; $i++) {
  if ((Test-Path $ca) -and (Test-Health)) { Write-Output "Emulator healthy on https://127.0.0.1:$Port (runtime: $rt)"; exit 0 }
  Start-Sleep 1
}
Write-Error "Emulator did not become healthy in 30s. Check: $rt logs aws-emulator-$Port"; exit 1
