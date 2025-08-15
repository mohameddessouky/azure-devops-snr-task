#!/usr/bin/env bash
set -euo pipefail
if [ $# -lt 1 ]; then echo "Usage: $0 <acr_name>"; exit 1; fi
acr=$1
az acr login -n "$acr"