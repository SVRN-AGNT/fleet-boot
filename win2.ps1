whoami
icacls "$env:ProgramData\ssh\administrators_authorized_keys"
Get-Content "$env:ProgramData\ssh\administrators_authorized_keys"
Select-String -Path "$env:ProgramData\ssh\sshd_config" -Pattern 'Match|AuthorizedKeysFile|PubkeyAuthentication'
