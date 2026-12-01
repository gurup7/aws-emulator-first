---
name: target-guardrail
description: Before any AWS command that creates, updates, or deletes resources, confirm the target is the emulator or an approved sandbox account. Block otherwise.
---

# Guard the target account

## When this applies
Any AWS CLI or SDK action that creates, updates, deletes, deploys, or changes permissions —
for example `create-*`, `put-*`, `update-*`, `delete-*`, `cloudformation deploy`, `cdk deploy`,
`terraform apply`, `iam attach-*`.

## Step 1: Check the target
- In the SAME command, run `scripts/check-target.ps1` before the action, for example:
  `powershell -NoProfile -Command ". <env>.ps1; & <path>\check-target.ps1; if ($LASTEXITCODE -eq 0) { aws ... }"`

## Step 2: Interpret
- Exit code 0: target is the emulator (account 000000000000). Proceed.
- Exit code 1: target is a REAL account. STOP. Show the user the account ID and the exact
  command, and ask for explicit approval naming that account ID.
- Only after the user approves, re-run with `-ApprovedAccount <id>`.

## Rules
- Never remove, bypass, or edit this check to make a command succeed.
- Never use real credentials while the emulator environment is loaded, or the reverse.
- Read-only commands (`describe-*`, `list-*`, `get-*`) do not need approval, but still report the account.
