# Demo remediation target for the AppSec guardian harness.
# The scan bot runs `trivy image python:3.9-slim`; the resolver opens PRs here
# to remediate CVEs (base-image bump / package pins).
# Security fix: bumped from python:3.9-slim to python:3.11-slim to remediate
# CVE-2026-41992 (gzip global buffer overflow in LZH decompression).
FROM python:3.11-slim

# Explicitly upgrade gzip to ensure CVE-2026-41992 patch is applied
RUN apt-get update && apt-get install -y --only-upgrade gzip && rm -rf /var/lib/apt/lists/*

WORKDIR /app
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt
COPY . .
CMD ["python", "app.py"]
