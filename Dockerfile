# Demo remediation target for the AppSec guardian harness.
# The scan bot runs `trivy image python:3.9-slim`; the resolver opens PRs here
# to remediate CVEs (base-image bump / package pins).
#
# Security fix: CVE-2026-31789 (openssl/libssl3t64 heap buffer overflow)
# Bumped base image to python:3.13-slim and added explicit OpenSSL upgrade
# to ensure patched libssl3 is installed.
FROM python:3.13-slim

# Explicitly upgrade openssl to remediate CVE-2026-31789
RUN apt-get update && apt-get upgrade -y openssl libssl3 && rm -rf /var/lib/apt/lists/*

WORKDIR /app
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt
COPY . .
CMD ["python", "app.py"]
