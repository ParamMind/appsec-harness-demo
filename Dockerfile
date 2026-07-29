# Demo remediation target for the AppSec guardian harness.
# The scan bot runs `trivy image python:3.9-slim`; the resolver opens PRs here
# to remediate CVEs (base-image bump / package pins).
FROM python:3.9-slim

# Remediate CVE-2026-53615: util-linux integer overflow in libblkid DOS partition parsing
# Upgrade util-linux, bsdutils, and libblkid1 to patched versions via apt-get
RUN apt-get update && \
    apt-get install -y --only-upgrade util-linux bsdutils libblkid1 && \
    rm -rf /var/lib/apt/lists/*

WORKDIR /app
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt
COPY . .
CMD ["python", "app.py"]
