# F-Droid Scraper: Open Source Android Apps and Versions

[![Apify Actor](https://img.shields.io/badge/Apify-Actor-blue?logo=apify)](https://apify.com/Turboextract/fdroid-apps)
[![License: MIT](https://img.shields.io/badge/License-MIT-green.svg)](LICENSE)
[![Pricing](https://img.shields.io/badge/pricing-%240.0005%20per%20app-brightgreen)](#pricing)

**Export open source Android apps from F-Droid with name, summary, description, categories, license, latest version, version count, added and last updated dates, minimum and target Android version, APK size, permissions, anti-features, author, source code, website, issue tracker, changelog and donate links.** Search by keyword or category, look up package names, or list new and updated apps. No API key.

F-Droid lists 5,080 open source Android apps. 1,402 were updated in the last 30 days, and 1,059 carry an anti-feature warning.

**Try it now →** [apify.com/Turboextract/fdroid-apps](https://apify.com/Turboextract/fdroid-apps)

---

## Why this exists

- F-Droid shows one app page at a time.
- Permissions and anti-features are hidden on each app page.
- There is no export for a category or a list of new apps.
- Privacy researchers need app metadata in one sheet.

---

## Who this is for

- **Privacy researchers** comparing permissions and anti-features
- **Android developers** studying open source apps in their category
- **App reviewers and journalists** finding new open source apps
- **De-Googled phone users and sellers** building app lists
- **Researchers** studying the open source mobile ecosystem

---

## What you get

```json
{
  "packageName": "org.billthefarmer.notes",
  "name": "Notes",
  "summary": "Notebook with markdown formatting",
  "categories": ["Writing"],
  "license": "GPL-3.0-only",
  "latestVersion": "1.42",
  "lastUpdated": "2026-11-09",
  "added": "2020-02-22",
  "minAndroidSdk": 23,
  "targetAndroidSdk": 28,
  "apkSizeMb": 0.2,
  "permissionCount": 5,
  "antiFeatures": [],
  "sourceCode": "https://github.com/billthefarmer/notes",
  "issueTracker": "https://github.com/billthefarmer/notes/issues",
  "url": "https://f-droid.org/packages/org.billthefarmer.notes/"
}
```

The sample is shortened. Rows also include the description, version code and count, native code, permission names, release notes, author, website, changelog, translation, donate, icon and APK links.

---

## How it works

```mermaid
flowchart LR
    A[Search, category or names] --> B[F-Droid app index]
    B --> C[Matching apps]
    C --> D[Latest stable version]
    D --> E[Rows]
```

---

## Quick start

1. Click **Try for free**.
2. Add **Search** words, like `vpn`, or pick **Categories**, like `Security`.
3. Leave everything empty for the most recently updated apps.
4. Click **Start**, then export to CSV, JSON, Excel or Google Sheets.

### API

```bash
curl -X POST "https://api.apify.com/v2/acts/Turboextract~fdroid-apps/run-sync-get-dataset-items?token=YOUR_TOKEN" \
  -H "Content-Type: application/json" \
  -d '{"addedWithinDays": 30, "sort": "added", "maxResults": 200}'
```

### Python

```python
from apify_client import ApifyClient

client = ApifyClient("YOUR_TOKEN")
run = client.actor("Turboextract/fdroid-apps").call(run_input={"categories": ["Security"], "hideAntiFeatures": True})
for row in client.dataset(run["defaultDatasetId"]).iterate_items():
    print(row["name"], row["latestVersion"], row["permissionCount"])
```

---

## Input fields

| Field | Default | What it does |
|---|---|---|
| `searchQueries` | notes | Words in names, summaries or descriptions |
| `packageNames` | – | Exact package names or F-Droid links |
| `categories` | – | Internet, Security, Multimedia, Games and more |
| `sort` | updated | Recently updated, newest added or name |
| `hideAntiFeatures` | false | Skip apps with ads, tracking or similar flags |
| `language` | en-US | Language for names and descriptions |
| `updatedWithinDays` | 0 | Only apps updated in the last N days |
| `addedWithinDays` | 0 | Only apps added in the last N days |
| `maxResults` | 50 | Total cap per run |

---

## Pricing

**$0.0005 per app delivered.** 1,000 apps cost $0.50.

| Option | 1,000 apps |
|---|---|
| **F-Droid Scraper** | **$0.50** |
| Writing your own index parser | hours |
| Copying from f-droid.org by hand | days |

---

## Common use cases

- **Privacy audits**: apps by permission count and anti-features
- **New app feeds**: apps added to F-Droid this week
- **Category research**: every open source keyboard, browser or VPN
- **Release tracking**: updates and release notes for apps you follow
- **Datasets**: open source Android app metadata for research or AI

---

## Tips for best results

- Set **Sort** to `Newest added` with **Added within days** for a weekly new app list.
- Turn on **Hide apps with anti-features** for a clean privacy friendly list.
- Set **Language** to `de` or `fr` for localized names and descriptions.

---

## Pairs well with

- [Google Play Apps](https://apify.com/Turboextract/google-play-apps): Play Store apps with installs and ratings
- [App Store Charts](https://apify.com/Turboextract/app-store-charts-apps): top iPhone apps
- [Flathub Apps](https://apify.com/Turboextract/flathub-apps): Linux desktop apps

---

## FAQ

**Do I need a key?** No. The actor reads the public F-Droid app index.

**Does F-Droid publish download counts?** No. F-Droid does not track installs, so rows have none.

**What are anti-features?** F-Droid flags apps that include ads, tracking, non-free network services or other things users may want to avoid.

**Does it include emails?** No. Author emails are left out.

**How fresh is the data?** F-Droid rebuilds its index several times a day.

---

## SEO keywords

F-Droid scraper, open source Android apps list, F-Droid app index export, FOSS Android apps dataset, Android app permissions dataset, privacy friendly Android apps, F-Droid new apps, F-Droid API

---

## Support

- Actor page: https://apify.com/Turboextract/fdroid-apps
- Issues and questions: open an issue in this repo
- Community Discord: https://discord.gg/8SrXSCpvgj

Built and maintained by [Turboextract](https://apify.com/Turboextract) on the Apify platform.

---

## License

The documentation and examples in this repository are MIT licensed. The actor itself runs on the Apify platform.
