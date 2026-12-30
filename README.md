<p align="center">
  <a href="https://www.piloterr.com?utm_source=github&amp;utm_medium=referral&amp;utm_campaign=ouestfrance-scraper"><img src="images/banner.png" alt="Ouest-France Scraper API by Piloterr – scrape Ouest-France data as JSON" width="100%"></a>
</p>

# Ouest-France Scraper API

[![Discord](https://img.shields.io/badge/Discord-Join%20the%20community-5865F2?logo=discord&logoColor=white)](https://discord.gg/CFj3ph8aHU) [![Get API key](https://img.shields.io/badge/Piloterr-Get%20a%20free%20API%20key-111827)](https://app.piloterr.com/register?utm_source=github&utm_medium=referral&utm_campaign=ouestfrance-scraper) [![API docs](https://img.shields.io/badge/Docs-OpenAPI-0EA5E9)](https://app.piloterr.com/openapi) [![License: MIT](https://img.shields.io/badge/License-MIT-green.svg)](LICENSE)

The **Piloterr Ouest-France Scraper API** lets you extract public data from Ouest-France as **clean, structured JSON** — no proxies, headless browsers or HTML parsing to maintain. Endpoints available in production:

- **Ouest-France Article API** — Get the headline, summary, authors, dates, section, image and body text of an Ouest-France article from its URL, for press monitoring and analysis.
- **Ouest-France Search API** — List article headlines and links from the Ouest-France front page or a section page, optionally filtered by a keyword, to follow French news.

Use it for media monitoring, news aggregation, sentiment analysis, market intelligence or grounding LLM answers with fresh articles.

| Endpoint | Path | Credits | What you get |
|---|---|---|---|
| [Ouest-France Article API](#ouest-france-article-api) | `/v2/ouestfrance/article` | 100 | Get the headline, summary, authors, dates, section, image and body text of an Ouest-France article from its URL, for press monitoring and analysis. |
| [Ouest-France Search API](#ouest-france-search-api) | `/v2/ouestfrance/search` | 100 | List article headlines and links from the Ouest-France front page or a section page, optionally filtered by a keyword, to follow French news. |

## Table of contents

- [How it works](#how-it-works)
- [Ouest-France Article API](#ouest-france-article-api)
- [Ouest-France Search API](#ouest-france-search-api)
- [Code examples in other languages](#code-examples-in-other-languages)
- [Practical use cases](#practical-use-cases)
- [Why Piloterr?](#why-piloterr)
- [FAQ](#faq)
- [Official SDKs](#official-sdks)
- [Related scrapers](#related-scrapers)
- [Support](#support)

## How it works

1. **Create a free Piloterr account** and copy your API key from the [dashboard](https://app.piloterr.com/register?utm_source=github&utm_medium=referral&utm_campaign=ouestfrance-scraper).
2. **Send a `GET` (or `POST`) request** to `https://api.piloterr.com/v2/...` with the header `x-api-key: YOUR_API_KEY`.
3. **Receive structured JSON** — Piloterr handles rendering, proxies, retries and parsing.

```bash
export PILOTERR_API_KEY="your-api-key"
pip install requests        # Python
# TypeScript: Node.js 18+ (native fetch), run with `npx tsx file.ts`
```

> Every endpoint accepts both `GET` (query string) and `POST` (JSON body with the same fields).

## Ouest-France Article API

Get the headline, summary, authors, dates, section, image and body text of an Ouest-France article from its URL, for press monitoring and analysis.

`GET | POST https://api.piloterr.com/v2/ouestfrance/article` · **100 credits per request** · [Full reference](https://app.piloterr.com/openapi)

### Request parameters

| Parameter | Type | Required | Description |
|---|---|---|---|
| `query` | string | ✅ | Full URL of an article on ouest-france.fr or one of its subdomains, such as a url value returned by Ouest-France Search. A path starting with / also works. |

### Python example

```python
import json
import os
import requests

response = requests.get(
    "https://api.piloterr.com/v2/ouestfrance/article",
    headers={"x-api-key": os.environ["PILOTERR_API_KEY"]},
    params={
        "query": "https://www.ouest-france.fr/monde/cuba/commentaire-attaque-americaine-sur-cuba-limperialisme-chaotique-de-donald-trump-832c7c8e-02c2-11f2-a58a-82dd8596aa49",
    },
    timeout=120,
)
response.raise_for_status()
data = response.json()

print(json.dumps(data, indent=2, ensure_ascii=False)[:2000])
```

### TypeScript example

```typescript
type OuestFranceArticle = {
  url?: string;
  title?: string;
  authors?: string[];
  section?: string;
  image_url?: string;
  paragraphs?: string[];
  updated_at?: string;
  description?: string;
  published_at?: string;
};

const params = new URLSearchParams({
  "query": "https://www.ouest-france.fr/monde/cuba/commentaire-attaque-americaine-sur-cuba-limperialisme-chaotique-de-donald-trump-832c7c8e-02c2-11f2-a58a-82dd8596aa49",
});

const response = await fetch(`https://api.piloterr.com/v2/ouestfrance/article?${params}`, {
  headers: { "x-api-key": process.env.PILOTERR_API_KEY! },
});
if (!response.ok) throw new Error(`Piloterr error ${response.status}: ${await response.text()}`);

const data = (await response.json()) as OuestFranceArticle;

console.log(JSON.stringify(data, null, 2).slice(0, 2000));
```

<details>
<summary><b>POST variant</b></summary>

```http
POST https://api.piloterr.com/v2/ouestfrance/article
x-api-key: YOUR_API_KEY
Content-Type: application/json

{"query": "https://www.ouest-france.fr/monde/cuba/commentaire-attaque-americaine-sur-cuba-limperialisme-chaotique-de-donald-trump-832c7c8e-02c2-11f2-a58a-82dd8596aa49"}
```
</details>

### Output example

Example response from the API reference, abridged — real values depend on the page you scrape.

```json
{
  "url": "https://www.ouest-france.fr/monde/cuba/commentaire-attaque-americaine-sur-cuba-limperialisme-chaotique-de-donald-trump-832c7c8e-02c2-11f2…",
  "title": "COMMENTAIRE. Attaque américaine sur Cuba : l’impérialisme chaotique de Donald Trump",
  "authors": [
    "example"
  ],
  "section": "Cuba",
  "image_url": "https://media.ouest-france.fr/v1/pictures/MjAyNjEyZmYzYzNlYWM2YTkxOTQwNWYyZDI3MzA2YTEyZjc1YzA?width=1260&height=708&focuspoint=50%2C48&cr…",
  "paragraphs": [
    "En bombardant Cuba, le président américain franchit un seuil inédit depuis la révolution castriste de 1959. Au-delà du sort d’un régime à…",
    "Depuis l’arrivée au pouvoir de Fidel Castro en janvier 1959, jamais les États-Unis n’ont déclaré la guerre à Cuba. Formellement. Dans la …"
  ],
  "updated_at": "2026-12-28T15:34:34+01:00",
  "description": "En bombardant Cuba, le président américain franchit un seuil inédit depuis la révolution castriste de 1959. Au-delà du sort d’un régime à…",
  "published_at": "2026-12-28T15:34:34+01:00"
}
```

### Response fields

| Field | Type | Description |
|---|---|---|
| `url` | string | URL of the article. |
| `title` | string | Headline of the article. |
| `authors` | string[] | Names or byline of the authors, when the page credits them. |
| `section` | string | Section of the article, such as Cuba or Météo. |
| `image_url` | string | URL of the main image. |
| `paragraphs` | string[] | Body text in reading order, one string per paragraph. |
| `updated_at` | string | Date and time of the last update, ISO 8601. |
| `description` | string | Short summary published with the article. |
| `published_at` | string | Publication date and time, ISO 8601. |

## Ouest-France Search API

List article headlines and links from the Ouest-France front page or a section page, optionally filtered by a keyword, to follow French news.

`GET | POST https://api.piloterr.com/v2/ouestfrance/search` · **100 credits per request** · [Full reference](https://app.piloterr.com/openapi)

### Request parameters

| Parameter | Type | Required | Description |
|---|---|---|---|
| `query` | string | — | Empty for the front page, a page URL on ouest-france.fr, or a keyword that filters front page titles. |
| `page` | number | — | Page of the list, starting at 1, with 20 stories per page. |

### Python example

```python
import json
import os
import requests

response = requests.get(
    "https://api.piloterr.com/v2/ouestfrance/search",
    headers={"x-api-key": os.environ["PILOTERR_API_KEY"]},
    params={
        "query": "https://www.ouest-france.fr/monde/",
    },
    timeout=120,
)
response.raise_for_status()
data = response.json()

print(json.dumps(data, indent=2, ensure_ascii=False)[:2000])
```

### TypeScript example

```typescript
type OuestFranceSearch = {
  results?: {
    url?: string;
    title?: string;
  }[];
  pagination?: {
    next?: unknown;
    page?: number;
    per_page?: number;
    total_pages?: number;
    total_results?: number;
  };
};

const params = new URLSearchParams({
  "query": "https://www.ouest-france.fr/monde/",
});

const response = await fetch(`https://api.piloterr.com/v2/ouestfrance/search?${params}`, {
  headers: { "x-api-key": process.env.PILOTERR_API_KEY! },
});
if (!response.ok) throw new Error(`Piloterr error ${response.status}: ${await response.text()}`);

const data = (await response.json()) as OuestFranceSearch;

console.log(JSON.stringify(data, null, 2).slice(0, 2000));
```

<details>
<summary><b>POST variant</b></summary>

```http
POST https://api.piloterr.com/v2/ouestfrance/search
x-api-key: YOUR_API_KEY
Content-Type: application/json

{"query": "https://www.ouest-france.fr/monde/"}
```
</details>

### Output example

Example response from the API reference, abridged — real values depend on the page you scrape.

```json
{
  "results": [
    {
      "url": "https://www.ouest-france.fr/monde/cuba/frappes-americaines-sur-cuba-32-missiles-lances-depuis-les-etats-unis-un-blesse-des-drones-dattaqu…",
      "title": "Frappes américaines sur Cuba : 32 missiles lancés depuis les États-Unis, un blessé, des drones d’attaque détruits… Ce que l’on sait"
    },
    {
      "url": "https://www.ouest-france.fr/monde/cuba/direct-frappes-americaines-sur-cuba-emmanuel-macron-deplore-une-action-menee-en-violation-du-droit…",
      "title": "DIRECT. Frappes américaines sur Cuba : Donald Trump se félicite d’un « succès total » et menace La Havane en cas de riposte"
    }
  ],
  "pagination": {
    "next": null,
    "page": 1,
    "per_page": 20,
    "total_pages": 2,
    "total_results": 40
  }
}
```

### Response fields

| Field | Type | Description |
|---|---|---|
| `results[]` | object[] | Stories found on the page, each with title, url and, when the card has one, image_url. |
| `results[].url` | string |  |
| `results[].title` | string |  |
| `pagination` | object | page, per_page (stories returned), total_results and total_pages of the fetched list, and next, which is null. |
| `pagination.next` | null |  |
| `pagination.page` | integer |  |
| `pagination.per_page` | integer |  |
| `pagination.total_pages` | integer |  |
| `pagination.total_results` | integer |  |

## Code examples in other languages

Ready-to-run examples live in the [`examples/`](examples) folder. Each one reads your key from the `PILOTERR_API_KEY` environment variable.

| Language | Article | Search |
|---|---|---|
| cURL (Bash) | [`article`](examples/curl/article.sh) | [`search`](examples/curl/search.sh) |
| PHP | [`article`](examples/php/article.php) | [`search`](examples/php/search.php) |
| C# | [`article`](examples/csharp/Article.cs) | [`search`](examples/csharp/Search.cs) |
| Go | [`article`](examples/go/article.go) | [`search`](examples/go/search.go) |
| Java | [`article`](examples/java/ArticleExample.java) | [`search`](examples/java/SearchExample.java) |
| Ruby | [`article`](examples/ruby/article.rb) | [`search`](examples/ruby/search.rb) |
| Node.js | [`article`](examples/nodejs/article.mjs) | [`search`](examples/nodejs/search.mjs) |

## Practical use cases

- **Media monitoring** — Track mentions of your brand, competitors or topics as soon as stories are published.
- **News aggregation** — Build feeds and digests from front pages, sections and keyword searches.
- **NLP & sentiment analysis** — Run classification, entity extraction or sentiment models on clean article text.
- **Market intelligence** — Follow sector news for research, alerts and reports.
- **LLM grounding** — Feed AI agents and RAG pipelines with fresh, structured articles.

## Why Piloterr?

- **No infrastructure** — no proxies, headless browsers or CAPTCHA solving to run yourself.
- **Structured JSON** — stable, documented fields instead of brittle HTML selectors.
- **Pay per request** — transparent credit cost per endpoint, failed requests are retried for you.
- **One API key, hundreds of sources** — Ouest-France plus many other e-commerce, search and company data endpoints in the [Piloterr library](https://www.piloterr.com/library?utm_source=github&utm_medium=referral&utm_campaign=ouestfrance-scraper).
- **Any language** — plain HTTPS + JSON, with examples for Python, TypeScript, cURL, PHP, C#, Go, Java, Ruby and Node.js.
- **Run it over a list** — [Piloterr Dataflow](https://github.com/piloterr/dataflow) calls this API for every row of a CSV or a list, once or on a schedule, and returns the results as a file, an alert or a webhook.

## FAQ

### Is it legal to scrape Ouest-France?

Collecting publicly available data is generally allowed in many jurisdictions, but rules depend on your country, the data you collect and how you use it. Avoid personal data unless you have a lawful basis, respect the website's terms where they apply, and get legal advice for your specific use case. This is not legal advice. Article text is usually protected by copyright: monitoring headlines and links is common, but republishing full articles generally requires the publisher's permission.

### Do I need proxies or a headless browser?

No. Piloterr handles rendering, proxy rotation and retries on its side. You only send an HTTPS request with your `x-api-key` header and receive JSON.

### How much does a request cost?

Credits per call: `/v2/ouestfrance/article` **100**, `/v2/ouestfrance/search` **100**. See the [Piloterr website](https://www.piloterr.com?utm_source=github&utm_medium=referral&utm_campaign=ouestfrance-scraper) for plans.

### What data does the Ouest-France API return?

Each endpoint returns structured JSON: **Ouest-France Article** — `url`, `title`, `authors`, `section`, `image_url`, `paragraphs`; **Ouest-France Search** — `results[]`, `results[].url`, `results[].title`, `pagination`, `pagination.next`, `pagination.page`.

### How do I paginate Ouest-France results?

Use the `page` parameter and keep requesting while the response indicates more results.

### Which languages are supported?

Any language that can make an HTTP request. This README shows Python and TypeScript; the [`examples/`](examples) folder contains cURL, PHP, C#, Go, Java, Ruby and Node.js.

## Official SDKs

Use Piloterr from your own language with a typed client:

| SDK | Package | Install |
| --- | --- | --- |
| Node.js | [`@piloterr/sdk`](https://www.npmjs.com/package/@piloterr/sdk) | `npm install @piloterr/sdk` |
| Python | [`piloterr`](https://pypi.org/project/piloterr/) | `pip install piloterr` |
| Go | [`piloterr-go`](https://pkg.go.dev/github.com/piloterr/piloterr-go) | `go get github.com/piloterr/piloterr-go` |
| .NET | [`Piloterr`](https://www.nuget.org/packages/Piloterr) | `dotnet add package Piloterr` |
| Ruby | [`piloterr`](https://rubygems.org/gems/piloterr) | `gem install piloterr` |
| PHP | [`piloterr/sdk`](https://packagist.org/packages/piloterr/sdk) | `composer require piloterr/sdk` |
| Java | [`piloterr-java`](https://github.com/piloterr/piloterr-java) | build from source, see its README |
| CLI | [`@piloterr/cli`](https://www.npmjs.com/package/@piloterr/cli) | `npm install -g @piloterr/cli` |
| MCP server | [`@piloterr/mcp`](https://www.npmjs.com/package/@piloterr/mcp) | `npx -y @piloterr/mcp` |

## Related scrapers

- [20 Minutes Scraper API](https://github.com/piloterr/20minutes-scraper)
- [ABC News Australia Scraper API](https://github.com/piloterr/abcnetau-scraper)
- [Actu-Environnement Scraper API](https://github.com/piloterr/actuenvironnement-scraper)
- [Al Jazeera Scraper API](https://github.com/piloterr/aljazeera-scraper)
- [Al-Monitor Scraper API](https://github.com/piloterr/almonitor-scraper)
- [Ars Technica Scraper API](https://github.com/piloterr/arstechnica-scraper)
- [All Piloterr scrapers on GitHub](https://github.com/piloterr)

## Support

- 💬 Join the [Piloterr Discord](https://discord.gg/CFj3ph8aHU) to ask questions and share what you build.
- 📚 Browse the [API reference (OpenAPI)](https://app.piloterr.com/openapi) and the [Piloterr library](https://www.piloterr.com/library?utm_source=github&utm_medium=referral&utm_campaign=ouestfrance-scraper).
- 🔑 [Get your API key](https://app.piloterr.com/register?utm_source=github&utm_medium=referral&utm_campaign=ouestfrance-scraper).

---

<p align="center">
  <a href="https://www.piloterr.com?utm_source=github&amp;utm_medium=referral&amp;utm_campaign=ouestfrance-scraper">
    <picture>
      <source media="(prefers-color-scheme: dark)" srcset="images/logo-dark.svg">
      <img src="images/logo.svg" alt="Piloterr" height="32">
    </picture>
  </a>
  <br>
  <sub>Built by <a href="https://www.piloterr.com?utm_source=github&amp;utm_medium=referral&amp;utm_campaign=ouestfrance-scraper">Piloterr</a> — web scraping APIs for e-commerce, search, real estate and more, one API key.</sub>
</p>

<sub>Ouest-France is a trademark of its respective owner. This repository is not affiliated with or endorsed by Ouest-France. Examples are released under the MIT license.</sub>
