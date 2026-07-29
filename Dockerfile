# Demo remediation target for the AppSec guardian harness.
# The scan bot runs `trivy image python:3.9-slim`; the resolver opens PRs here
# to remediate CVEs (base-image bump / package pins).
# Bumped from python:3.9-slim to python:3.9-slim-bookworm to remediate
# CVE-2026-31789 (OpenSSL heap buffer overflow, CVSS 9.8) in libssl3t64,
# openssl, and openssl-provider-legacy shipped with the old base image.
FROM python:3.9-slim-bookworm

WORKDIR /app
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt
COPY . .
CMD ["python", "app.py"]
