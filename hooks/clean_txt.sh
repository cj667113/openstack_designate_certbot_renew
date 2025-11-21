#!/usr/bin/env bash
set -euo pipefail

: "${CERTBOT_VALIDATION:?CERTBOT_VALIDATION must be set by certbot}"

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
TF_DIR="${CERTBOT_DNS_TERRAFORM_DIR:-${SCRIPT_DIR%/*}/terraform}"

echo "[clean_txt] Using Terraform directory: ${TF_DIR}" >&2

terraform -chdir="${TF_DIR}" init -input=false

# Destroy the DNS TXT record
terraform -chdir="${TF_DIR}" destroy       -input=false       -auto-approve       -var="challenge=${CERTBOT_VALIDATION}"

echo "[clean_txt] TXT record removed for ACME challenge" >&2
