#!/usr/bin/env bash
# Run an AI Brand Monitor Python script through the shared Prairie Google SA wrapper.

set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
REPO_DIR="$(cd "$SCRIPT_DIR/.." && pwd)"
STUDIO_ROOT="${STUDIO_ROOT:-$(cd "$SCRIPT_DIR/../../.." && pwd)}"
GOOGLE_SA_WRAPPER="${GOOGLE_SA_WRAPPER:-$STUDIO_ROOT/repos/prairie-kpi-agent/scripts/with-google-sa.sh}"

export GOOGLE_SA_OP_PATH="${GOOGLE_SA_OP_PATH:-${SA_OP_PATH:-op://Work - Prairie/google-sa-ga4-kpi/credential}}"
export GOOGLE_SA_EMAIL="${GOOGLE_SA_EMAIL:-${SA_EMAIL:-ga4-kpi-agent@prairie-card-production-391618.iam.gserviceaccount.com}}"
export GOOGLE_SA_SCOPES="${GOOGLE_SA_SCOPES:-${SHEETS_SCOPE:-https://www.googleapis.com/auth/spreadsheets,https://www.googleapis.com/auth/drive.readonly}}"

TARGET="${1:-$SCRIPT_DIR/push_to_6tabs.py}"
shift || true

if [[ ! -x "$GOOGLE_SA_WRAPPER" ]]; then
  echo "Google SA wrapper not found or not executable: $GOOGLE_SA_WRAPPER" >&2
  exit 1
fi

cd "$REPO_DIR"
echo "[sa-wrapper] running via shared wrapper: python3 $TARGET $*"
exec "$GOOGLE_SA_WRAPPER" -- python3 "$TARGET" "$@"
