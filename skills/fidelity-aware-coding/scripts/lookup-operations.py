"""Report how many AWS Emulator fidelity tests call each operation.

Usage: python lookup-operations.py <manifest.jsonl> dynamodb:PutItem sqs:SendMessage ...

Each manifest record lists the operations a fidelity test calls, as "service:Operation"
(for example "dynamodb:PutItem"), and its labels (for example "axis:happy-path", "plane:control").
Matching is exact on the "operations" field and case-insensitive.
"""
import json
import sys
from collections import Counter, defaultdict


def main() -> int:
    if len(sys.argv) < 3:
        print(__doc__)
        return 2
    manifest, ops = sys.argv[1], sys.argv[2:]
    wanted = {op.lower(): op for op in ops}
    hits, labels = Counter(), defaultdict(Counter)
    with open(manifest, encoding="utf-8") as f:
        for line in f:
            if not line.strip():
                continue
            record = json.loads(line)
            called = {o.lower() for o in record.get("operations", [])}
            for key in wanted.keys() & called:
                hits[key] += 1
                for label in record.get("labels", []):
                    labels[key][label] += 1
    print(f"{'Operation':34} {'Tests':>6} {'Happy-path':>11}  Status")
    for key, op in wanted.items():
        status = "COVERED" if hits[key] else "NOT COVERED"
        print(f"{op:34} {hits[key]:>6} {labels[key]['axis:happy-path']:>11}  {status}")
    print("\nCoverage means a fidelity test exists. Check the release scores to see whether the emulator passes it.")
    return 0


if __name__ == "__main__":
    sys.exit(main())
