"""F-Droid Scraper - Python example.

pip install apify-client
export APIFY_TOKEN=your_token
"""
import os

from apify_client import ApifyClient

client = ApifyClient(os.environ["APIFY_TOKEN"])

# Security apps without anti-features
run = client.actor("Turboextract/fdroid-apps").call(run_input={
    "categories": [
        "Security"
    ],
    "hideAntiFeatures": True,
    "maxResults": 100
})

# Stream every item
for item in client.dataset(run["defaultDatasetId"]).iterate_items():
    print(item.get("name"), item.get("latestVersion"), item.get("permissionCount"))

# Or fetch one page of items
page = client.dataset(run["defaultDatasetId"]).list_items(limit=100)
print(f"{page.total} items in dataset")
