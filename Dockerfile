# Demo remediation target for the AppSec guardian harness.
# The scan bot runs `trivy image python:3.9-slim`; the resolver opens PRs here
# to remediate CVEs (base-image bump / package pins).
FROM python:3.9-slim

# CVE-2025-15467: OpenSSL stack buffer overflow in CMS AEAD IV parsing (High severity).
# Pin libssl3t64 to the fixed version 3.5.4-1~deb13u2 per Debian DSA-6113-1.
RUN apt-get update && \
    apt-get install -y --no-install-recommends libssl3t64=3.5.4-1~deb13u2 && \
    rm -rf /var/lib/apt/lists/*

WORKDIR /app
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt
COPY . .
CMD ["python", "app.py"]
