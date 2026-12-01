---
name: emulator-setup
description: Start AWS Emulator in Docker on localhost and point the AWS CLI and SDKs at it. Use before any local AWS testing.
---

# Start and connect to AWS Emulator

## Step 1: Check prerequisites
- Detect the container runtime: `podman --version`, otherwise `docker --version`.
  If neither works, ask the user to install Podman or Docker.
- With Podman on Windows or macOS, run `podman machine start` if the machine is stopped.
- The image must exist: `podman image exists localhost/aws-emulator` (or `docker image inspect aws-emulator`).
  If it doesn't, tell the user to build it (see the blog, section 3). Do NOT download or build images without asking.

## Step 2: Start the emulator (if not already healthy)
- Run `scripts/start-emulator.ps1`. It starts the container bound to 127.0.0.1 with telemetry off,
  and waits for `/__admin/health` to return `ok`.
- Never publish the port on 0.0.0.0. Never use `--auth off`.

## Step 3: Connect
- Before EVERY AWS CLI or SDK command in this session, load the environment:
  `. <power>/skills/emulator-setup/scripts/emulator-env.ps1`
- Load it in the same command, for example:
  `powershell -NoProfile -Command ". <path>\emulator-env.ps1; aws dynamodb list-tables"`

## Step 4: Verify
- Run `aws sts get-caller-identity`. The Account MUST be `000000000000`.
- If it is any other value, STOP and report. Do not continue.

## Rules
- Emulator state is in memory. Tell the user that stopping the container loses all resources.
- Use one Region (us-east-1) for all calls.
