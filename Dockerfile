# Demo remediation target for the AppSec guardian harness.
# The scan bot runs `trivy image python:3.9-slim`; the resolver opens PRs here
# to remediate CVEs (base-image bump / package pins).
FROM python:3.9-slim

# CVE-2025-15467 (High): Stack buffer overflow in OpenSSL CMS AEAD IV parsing.
# Pin libssl3t64 to fixed version 3.5.4-1~deb13u2 (DSA-6113-1).
# Vulnerable: 3.5.1-1+deb13u1  Fixed: 3.5.4-1~deb13u2
RUN apt-get update && \
    apt-get install -y --no-install-recommends \
        libssl3t64=3.5.4-1~deb13u2 && \
    rm -rf /var/lib/apt/lists/*

WORKDIR /app
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt
COPY . .
CMD ["python", "app.py"]
