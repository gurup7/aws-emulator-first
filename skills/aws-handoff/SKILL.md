---
name: aws-handoff
description: After local tests pass on AWS Emulator, produce the list of behaviors that must still be validated in a real AWS sandbox account.
---

# Hand off to AWS validation

Create or update `VALIDATE-IN-AWS.md` with these sections:

1. **IAM and resource policies** — every role, trust policy, bucket/queue/key policy in the project.
   The emulator does not evaluate IAM and resource-based policies the way AWS does.
   For each trust policy, note whether it keeps a confused-deputy condition (aws:SourceArn or
   aws:SourceAccount). Do not recommend removing those conditions to make something work;
   propose a correctly scoped condition instead.
2. **Emulator gaps** — copy every item from `EMULATOR-GAPS.md` (NOT COVERED or failing operations).
3. **Service integrations** — event sources, triggers, cross-service calls the local tests exercised
   only partially.
4. **Non-functional checks** — performance, quotas, encryption with real KMS keys, networking.
5. **Suggested sandbox test** — the smallest deployment and the exact commands to prove each item,
   gated by the target-guardrail skill.

Finish with a one-line verdict: what local testing proved, and what it did not.
