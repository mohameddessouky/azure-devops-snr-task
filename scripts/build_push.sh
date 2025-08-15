#!/usr/bin/env bash
set -euo pipefail
if [ $# -lt 3 ]; then echo "Usage: $0 <acr_name> <rg_name> <image:tag>"; exit 1; fi
acr=$1; rg=$2; image_tag=$3
loginServer=$(az acr show -n "$acr" -g "$rg" --query loginServer -o tsv)
repo="$loginServer/$image_tag"

echo "Building $repo"
docker build -t "$repo" docker

echo "Logging into ACR"
az acr login -n "$acr"

echo "Pushing $repo"
docker push "$repo"
echo "Done"