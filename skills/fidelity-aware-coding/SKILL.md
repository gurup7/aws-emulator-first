---
name: fidelity-aware-coding
description: Before writing or changing code that calls AWS APIs, check each operation against the AWS Emulator fidelity tests, prefer covered operations, and record anything the emulator cannot verify.
---

# Write AWS code the emulator can verify

## Step 1: Get the fidelity test manifest (once per session)
- If `.emulator-first/evaluation-suite/manifest.jsonl` does not exist in the workspace, run:
  `git clone --depth 1 https://github.com/aws/aws-emulator-evaluation-suite .emulator-first/evaluation-suite`
- Add `.emulator-first/` to `.gitignore`.

## Step 2: Plan the AWS operations
- Before writing code, list every AWS operation you intend to call, as `service:Operation`
  (for example `dynamodb:PutItem`, `sqs:SendMessage`).

## Step 3: Look them up
- Run `python scripts/lookup-operations.py <manifest> <op1> <op2> ...`
- It reports, per operation, how many fidelity tests call it and their labels.

## Step 4: Decide
- COVERED (one or more fidelity tests): use it.
- NOT COVERED: prefer an equivalent covered operation if one exists and meets the requirement.
  If not, use it anyway, but add it to `EMULATOR-GAPS.md` with the reason.
- Never change the functional requirement just to fit the emulator. Tell the user about the trade-off instead.

## Step 5: Check the release scores
- Ask the user which emulator release is installed, or read it from the emulator startup message.
- For the services used, check the per-service fidelity scores for that release on
  https://github.com/aws/aws-emulator/releases and record them in `EMULATOR-GAPS.md`.
- If the official `aws-emulator` skill is installed, also run its project check
  ("Will my app in this repo work on AWS Emulator?") and summarize the verdict.

## Rules
- A test passing locally is evidence, not proof. Coverage in the manifest means a test EXISTS;
  the release scores tell you whether the emulator PASSES it.
