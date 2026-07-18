# Demo remediation target for the AppSec guardian harness.
# The scan bot runs `trivy image python:3.9-slim`; the resolver opens PRs here
# to remediate CVEs (base-image bump / package pins).
FROM python:3.9-slim

# CVE-2026-28387: Upgrade openssl/libssl3t64 to >= 3.5.5-1~deb13u2
# Use-after-free in DANE TLSA authentication processing allows arbitrary code execution.
# Installed: 3.5.1-1+deb13u1 (vulnerable) → Fixed: 3.5.5-1~deb13u2
RUN apt-get update && \
    apt-get install -y --only-upgrade \
        openssl \
        libssl3t64 && \
    apt-get clean && \
    rm -rf /var/lib/apt/lists/*

WORKDIR /app
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt
COPY . .
CMD ["python", "app.py"]
