#!/usr/bin/env bash
# Ouest-France Article API – cURL example
# Usage: PILOTERR_API_KEY=your-key ./article.sh
set -euo pipefail

curl -sS --fail-with-body -G "https://api.piloterr.com/v2/ouestfrance/article" \
  -H "x-api-key: ${PILOTERR_API_KEY}" \
  --data-urlencode query=https://www.ouest-france.fr/monde/cuba/commentaire-attaque-americaine-sur-cuba-limperialisme-chaotique-de-donald-trump-832c7c8e-02c2-11f2-a58a-82dd8596aa49
