# Demo remediation target for the AppSec guardian harness.
# The scan bot runs `trivy image python:3.9-slim`; the resolver opens PRs here
# to remediate CVEs (base-image bump / package pins).
#
# Security fix: CVE-2025-15467 — OpenSSL RCE/DoS via oversized IV in CMS parsing
# Bumped base image to python:3.9-slim-bookworm (patched OpenSSL) and added
# apt-get upgrade to remediate libssl3t64, openssl, openssl-provider-legacy.
FROM python:3.9-slim-bookworm

# Apply OS-level security patches (CVE-2025-15467 et al.)
RUN apt-get update && apt-get upgrade -y --no-install-recommends \
    && apt-get clean && rm -rf /var/lib/apt/lists/*

WORKDIR /app
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt
COPY . .
CMD ["python", "app.py"]
