param([string]$ApprovedAccount = "")
$acct = aws sts get-caller-identity --query Account --output text 2>$null
if (-not $acct) { Write-Output "BLOCKED: could not determine target identity."; exit 1 }
if ($acct -eq "000000000000") { Write-Output "OK: target is AWS Emulator (000000000000)."; exit 0 }
if ($ApprovedAccount -and $acct -eq $ApprovedAccount) { Write-Output "OK: target is approved account $acct."; exit 0 }
Write-Output "BLOCKED: target is REAL AWS account $acct. Explicit approval required."
exit 1
