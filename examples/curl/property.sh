#!/usr/bin/env bash
# HousingAnywhere Property API – cURL example
# Usage: PILOTERR_API_KEY=your-key ./property.sh
set -euo pipefail

curl -sS --fail-with-body -G "https://api.piloterr.com/v2/housinganywhere/property" \
  -H "x-api-key: ${PILOTERR_API_KEY}" \
  --data-urlencode query=https://www.housinganywhere.com/room/ut1671190/fr/Choisy-le-Roi/avenue-victor-hugo
