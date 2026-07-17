# appsec-harness-demo

Demo target for the AutobotAI **AppSec Guardian harness** end-to-end test.

- A scan bot runs `trivy image python:3.9-slim` and records one guardian **task** per CVE.
- A resolver bot processes each task: investigates the CVE, opens a **PR** here
  (base-image bump or package pin), and requests approval before closing.

Intentionally pinned to old, vulnerable versions so there is something to fix.
