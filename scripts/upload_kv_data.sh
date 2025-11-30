#!/bin/bash
# Example script to upload a JSON document to the KV Store collection via Splunk REST API.
# Usage: bash upload_kv_data.sh <splunk_admin_user> <splunk_password> <splunk_host> <splunk_port>
# Example: bash upload_kv_data.sh admin changeme localhost 8089

USER=${1:-admin}
PASS=${2:-changeme}
HOST=${3:-localhost}
PORT=${4:-8089}
COLLECTION="enrichment_kvstore"

# Example JSON payload. Replace/add records as needed or read from a file.
PAYLOAD='[{"email":"john.doe@example.com","user_type":"internal","department":"IT","status":"active"},{"email":"jane.smith@example.com","user_type":"external","department":"Finance","status":"active"}]'

curl -k -u "${USER}:${PASS}" \
  "https://${HOST}:${PORT}/servicesNS/nobody/search/storage/collections/data/${COLLECTION}" \
  -H "Content-Type: application/json" \
  -d "${PAYLOAD}"

echo ""
echo "If you need to upload a large CSV into KV Store, consider scripting a conversion (CSV -> JSON) and use batching for REST inserts."
