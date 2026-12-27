#!/usr/bin/env bash
# Uploads every report that exists. Needs DD_URL and DD_TOKEN in the environment.
set -uo pipefail
status=0
upload() { # file, scan_type, test_title
  [ -s "$1" ] || { echo "skip: $1 not found"; return; }
  curl --fail --silent --show-error -o /dev/null \
    -X POST "$DD_URL/api/v2/reimport-scan/" \
    -H "Authorization: Token $DD_TOKEN" \
    -F scan_type="$2" \
    -F file=@"$1" \
    -F product_type_name="Payments" \
    -F product_name="payments-service" \
    -F engagement_name="main" \
    -F test_title="$3" \
    -F auto_create_context=true \
    && echo "uploaded: $1" || { echo "failed: $1"; status=1; }
}
upload trufflehog.json "Trufflehog Scan" "TruffleHog"
upload opengrep.sarif  "SARIF"           "OpenGrep"
upload grype.json      "Anchore Grype"   "Grype"
upload snyk.json       "Snyk Scan"       "Snyk"
upload trivy.json      "Trivy Scan"      "Trivy"
exit $status
