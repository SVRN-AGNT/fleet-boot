Get-Service sshd
Set-Service sshd -StartupType Automatic
Start-Service sshd
$key = 'ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAICvf+d8+j1O2o5JcYcokYt6WtHguE1uxRlXrC9PY+9a6 hatch'
$file = "$env:ProgramData\ssh\administrators_authorized_keys"
if (-not (Test-Path $file)) { New-Item -ItemType File -Path $file -Force | Out-Null }
if (-not (Select-String -Path $file -SimpleMatch $key -Quiet)) { Add-Content -Path $file -Value $key }
icacls $file /inheritance:r /grant 'SYSTEM:F' /grant 'BUILTIN\Administrators:F'
if (-not (Get-NetFirewallRule -Name 'OpenSSH-Tailscale' -ErrorAction SilentlyContinue)) { New-NetFirewallRule -Name 'OpenSSH-Tailscale' -DisplayName 'OpenSSH via Tailscale' -Direction Inbound -Protocol TCP -LocalPort 22 -Action Allow -RemoteAddress 100.64.0.0/10 }
Restart-Service sshd
Get-Service sshd
