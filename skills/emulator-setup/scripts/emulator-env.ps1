param([int]$Port = 9297)
$base = "$env:USERPROFILE\.aws\emulator\$Port"
$env:AWS_ENDPOINT_URL                  = "https://127.0.0.1:$Port"
$env:AWS_SHARED_CREDENTIALS_FILE       = "$base\emulator_credentials"
$env:AWS_CONFIG_FILE                   = "$base\config"
$env:AWS_CA_BUNDLE                     = "$base\ca.pem"
$env:AWS_EC2_METADATA_DISABLED         = "true"
$env:AWS_DISABLE_HOST_PREFIX_INJECTION = "true"
$env:AWS_REGION = "us-east-1"; $env:AWS_DEFAULT_REGION = "us-east-1"
Remove-Item Env:AWS_ACCESS_KEY_ID, Env:AWS_SECRET_ACCESS_KEY, Env:AWS_SESSION_TOKEN, Env:AWS_PROFILE -ErrorAction SilentlyContinue
