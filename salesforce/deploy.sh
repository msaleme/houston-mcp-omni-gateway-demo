#!/usr/bin/env bash
# Validate (default) or deploy the named credential to your org.
#   SF_TARGET_ORG=<alias> ./deploy.sh          dry run, changes nothing
#   SF_TARGET_ORG=<alias> ./deploy.sh deploy   real deploy
set -euo pipefail
cd "$(dirname "$0")"
: "${SF_TARGET_ORG:?set SF_TARGET_ORG to your org alias}"
SRC=force-app/main/default/namedCredentials/DeepWiki_Gateway.namedCredential-meta.xml
if grep -q REPLACE-WITH-YOUR-GATEWAY-HOST "$SRC"; then
  echo "Edit the endpoint in $SRC first." >&2; exit 1
fi
if [ "${1:-}" = "deploy" ]; then
  sf project deploy start --target-org "$SF_TARGET_ORG" --wait 10 --source-dir "$SRC"
else
  sf project deploy start --dry-run --target-org "$SF_TARGET_ORG" --wait 10 --source-dir "$SRC"
fi
