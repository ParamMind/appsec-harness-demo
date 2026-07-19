# Demo remediation target for the AppSec guardian harness.
# The scan bot runs `trivy image python:3.9-slim`; the resolver opens PRs here
# to remediate CVEs (base-image bump / package pins).
FROM python:3.9-slim

# CVE-2026-41992: Upgrade gzip to patched version to fix global buffer overflow
# in LZH decompression logic (improper reuse of shared global state).
# See: https://nvd.nist.gov/vuln/detail/CVE-2026-41992
RUN apt-get update && apt-get install -y --only-upgrade gzip && rm -rf /var/lib/apt/lists/*

WORKDIR /app
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt
COPY . .
CMD ["python", "app.py"]
