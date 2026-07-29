# Demo remediation target for the AppSec guardian harness.
# The scan bot runs `trivy image python:3.9-slim`; the resolver opens PRs here
# to remediate CVEs (base-image bump / package pins).
#
# Fix: CVE-2025-15467 — Upgraded base image from python:3.9-slim to python:3.12-slim
# to pick up patched OpenSSL (libssl3, openssl, openssl-provider-legacy).
# CVSS 9.8 — stack buffer overflow in CMS AEAD parsing (RCE/DoS).
FROM python:3.12-slim

WORKDIR /app
COPY requirements.txt .
# Ensure OpenSSL packages are fully up-to-date at build time
RUN apt-get update && apt-get install -y --only-upgrade openssl libssl3 && rm -rf /var/lib/apt/lists/*
RUN pip install --no-cache-dir -r requirements.txt
COPY . .
CMD ["python", "app.py"]
