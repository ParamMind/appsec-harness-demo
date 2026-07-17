# Demo remediation target for the AppSec guardian harness.
# The scan bot runs `trivy image python:3.9-slim`; the resolver opens PRs here
# to remediate CVEs (base-image bump / package pins).
FROM python:3.9-slim

# CVE-2026-31789: Pin libssl3t64 to fixed version 3.5.5-1~deb13u2
# Affected: libssl3t64 < 3.5.5-1~deb13u2 (OpenSSL heap buffer overflow on 32-bit, CWE-787)
RUN apt-get update && \
    apt-get install -y --no-install-recommends libssl3t64=3.5.5-1~deb13u2 && \
    apt-get clean && rm -rf /var/lib/apt/lists/*

WORKDIR /app
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt
COPY . .
CMD ["python", "app.py"]
