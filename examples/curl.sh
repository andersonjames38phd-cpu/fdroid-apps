#!/usr/bin/env bash
# F-Droid Scraper - curl examples
# Replace YOUR_TOKEN with an Apify API token (https://console.apify.com/account/integrations).

set -euo pipefail

ACTOR="Turboextract~fdroid-apps"
TOKEN="${APIFY_TOKEN:-YOUR_TOKEN}"

# 1. Security apps without anti-features (start a run)
curl -sS -X POST "https://api.apify.com/v2/acts/${ACTOR}/runs?token=${TOKEN}" \n  -H "Content-Type: application/json" \n  -d '{
    "categories": [
      "Security"
    ],
    "hideAntiFeatures": true,
    "maxResults": 100
  }'

# 2. Exact apps (start a run)
curl -sS -X POST "https://api.apify.com/v2/acts/${ACTOR}/runs?token=${TOKEN}" \n  -H "Content-Type: application/json" \n  -d '{
    "packageNames": [
      "org.fdroid.fdroid",
      "org.schabi.newpipe"
    ]
  }'

# 3. Apps added this month (wait and get the dataset items in one call)
curl -sS -X POST "https://api.apify.com/v2/acts/${ACTOR}/run-sync-get-dataset-items?token=${TOKEN}" \n  -H "Content-Type: application/json" \n  -d '{
    "addedWithinDays": 30,
    "sort": "added",
    "maxResults": 200
  }'
