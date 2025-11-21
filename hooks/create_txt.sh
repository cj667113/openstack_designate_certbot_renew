#!/usr/bin/env bash
set -euo pipefail

# Certbot provides CERTBOT_VALIDATION automatically
: "${CERTBOT_VALIDATION:?CERTBOT_VALIDATION must be set by certbot}"

# Directory where the Terraform challenge files live.
# Default assumes this script is in hooks/ and terraform/ is a sibling directory.
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
TF_DIR="${CERTBOT_DNS_TERRAFORM_DIR:-${SCRIPT_DIR%/*}/terraform}"

echo "[create_txt] Using Terraform directory: ${TF_DIR}" >&2

# Initialize once per run (safe to re-run)
terraform -chdir="${TF_DIR}" init -input=false

# Apply DNS TXT record with the challenge
terraform -chdir="${TF_DIR}" apply       -input=false       -auto-approve       -var="challenge=${CERTBOT_VALIDATION}"

echo "[create_txt] TXT record created for ACME challenge" >&2
