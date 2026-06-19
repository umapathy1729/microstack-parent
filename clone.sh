#!/bin/bash
# clone.sh — clone all MicroStack service repos as siblings of this parent repo
set -e

ORG="umapathy1729"

SERVICES=(
  "microstack-api-gateway"
  "microstack-user-service"
  "microstack-product-service"
  "microstack-notification-service"
  "microstack-frontend"
)

for SERVICE in "${SERVICES[@]}"; do
  if [ -d "$SERVICE" ]; then
    echo "Skipping $SERVICE (already exists)"
  else
    echo "Cloning $SERVICE..."
    git clone "https://github.com/${ORG}/${SERVICE}.git"
  fi
done

echo ""
echo "✅ Done. Services now in this folder:"
ls -d */
