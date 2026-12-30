<p align="center">
  <a href="https://www.piloterr.com?utm_source=github&amp;utm_medium=referral&amp;utm_campaign=housinganywhere-scraper"><img src="images/banner.png" alt="HousingAnywhere Scraper API by Piloterr – scrape HousingAnywhere data as JSON" width="100%"></a>
</p>

# HousingAnywhere Scraper API

[![Discord](https://img.shields.io/badge/Discord-Join%20the%20community-5865F2?logo=discord&logoColor=white)](https://discord.gg/CFj3ph8aHU) [![Get API key](https://img.shields.io/badge/Piloterr-Get%20a%20free%20API%20key-111827)](https://app.piloterr.com/register?utm_source=github&utm_medium=referral&utm_campaign=housinganywhere-scraper) [![API docs](https://img.shields.io/badge/Docs-OpenAPI-0EA5E9)](https://app.piloterr.com/openapi) [![License: MIT](https://img.shields.io/badge/License-MIT-green.svg)](LICENSE)

The **Piloterr HousingAnywhere Scraper API** lets you extract public data from HousingAnywhere as **clean, structured JSON** — no proxies, headless browsers or HTML parsing to maintain. Endpoints available in production:

- **HousingAnywhere Property API** — Get one HousingAnywhere rental from its URL: price, address, size, coordinates, description, advertiser first name and photos.
- **HousingAnywhere Search API** — Search HousingAnywhere mid-term rentals by city or search URL, with monthly price, size, deposit policy and advertiser.

Use it for listing monitoring, price benchmarks, stock sourcing or market analytics on second-hand and vehicle marketplaces.

| Endpoint | Path | Credits | What you get |
|---|---|---|---|
| [HousingAnywhere Property API](#housinganywhere-property-api) | `/v2/housinganywhere/property` | 100 | Get one HousingAnywhere rental from its URL |
| [HousingAnywhere Search API](#housinganywhere-search-api) | `/v2/housinganywhere/search` | 100 | Search HousingAnywhere mid-term rentals by city or search URL, with monthly price, size, deposit policy and advertiser. |

## Table of contents

- [How it works](#how-it-works)
- [HousingAnywhere Property API](#housinganywhere-property-api)
- [HousingAnywhere Search API](#housinganywhere-search-api)
- [Code examples in other languages](#code-examples-in-other-languages)
- [Practical use cases](#practical-use-cases)
- [Why Piloterr?](#why-piloterr)
- [FAQ](#faq)
- [Official SDKs](#official-sdks)
- [Related scrapers](#related-scrapers)
- [Support](#support)

## How it works

1. **Create a free Piloterr account** and copy your API key from the [dashboard](https://app.piloterr.com/register?utm_source=github&utm_medium=referral&utm_campaign=housinganywhere-scraper).
2. **Send a `GET` (or `POST`) request** to `https://api.piloterr.com/v2/...` with the header `x-api-key: YOUR_API_KEY`.
3. **Receive structured JSON** — Piloterr handles rendering, proxies, retries and parsing.

```bash
export PILOTERR_API_KEY="your-api-key"
pip install requests        # Python
# TypeScript: Node.js 18+ (native fetch), run with `npx tsx file.ts`
```

> Every endpoint accepts both `GET` (query string) and `POST` (JSON body with the same fields).

## HousingAnywhere Property API

Get one HousingAnywhere rental from its URL: price, address, size, coordinates, description, advertiser first name and photos.

`GET | POST https://api.piloterr.com/v2/housinganywhere/property` · **100 credits per request** · [Full reference](https://app.piloterr.com/openapi)

### Request parameters

| Parameter | Type | Required | Description |
|---|---|---|---|
| `query` | string | ✅ | URL of a room, studio or apartment listing on housinganywhere.com. |

### Python example

```python
import json
import os
import requests

response = requests.get(
    "https://api.piloterr.com/v2/housinganywhere/property",
    headers={"x-api-key": os.environ["PILOTERR_API_KEY"]},
    params={
        "query": "https://www.housinganywhere.com/room/ut1671190/fr/Choisy-le-Roi/avenue-victor-hugo",
    },
    timeout=120,
)
response.raise_for_status()
data = response.json()

print(json.dumps(data, indent=2, ensure_ascii=False)[:2000])
```

### TypeScript example

```typescript
type HousinganywhereProperty = {
  id?: string;
  url?: string;
  city?: string;
  name?: string;
  size?: number;
  image?: string;
  price?: number;
  images?: string[];
  country?: string;
  bedrooms?: number;
  currency?: string;
  latitude?: number;
  bathrooms?: number;
  longitude?: number;
  description?: string;
  free_places?: number;
  postal_code?: string;
  maximum_stay?: number;
  contract_type?: string;
  neighbourhood?: string;
  price_display?: string;
  property_type?: string;
  bills_included?: boolean;
  deposit_policy?: string;
  advertiser_name?: string;
  [key: string]: unknown;
};

const params = new URLSearchParams({
  "query": "https://www.housinganywhere.com/room/ut1671190/fr/Choisy-le-Roi/avenue-victor-hugo",
});

const response = await fetch(`https://api.piloterr.com/v2/housinganywhere/property?${params}`, {
  headers: { "x-api-key": process.env.PILOTERR_API_KEY! },
});
if (!response.ok) throw new Error(`Piloterr error ${response.status}: ${await response.text()}`);

const data = (await response.json()) as HousinganywhereProperty;

console.log(JSON.stringify(data, null, 2).slice(0, 2000));
```

<details>
<summary><b>POST variant</b></summary>

```http
POST https://api.piloterr.com/v2/housinganywhere/property
x-api-key: YOUR_API_KEY
Content-Type: application/json

{"query": "https://www.housinganywhere.com/room/ut1671190/fr/Choisy-le-Roi/avenue-victor-hugo"}
```
</details>

### Output example

Example response from the API reference, abridged — real values depend on the page you scrape.

```json
{
  "id": "1626120",
  "url": "https://www.housinganywhere.com/room/ut1626120/fr/Créteil/impasse-charles-vildrac",
  "city": "Créteil",
  "name": "Apartment in Impasse Charles Vildrac, Créteil",
  "size": 10,
  "image": "https://housinganywhere.imgix.net/unit_type/1626120/2def9f1c-dcc9-41b7-9853-5486f309ff4a.jpg?auto=format%2Ccompress&cs=srgb&fit=clip&h=30…",
  "price": 625,
  "images": [
    "https://housinganywhere.imgix.net/unit_type/1626120/2def9f1c-dcc9-41b7-9853-5486f309ff4a.jpg?auto=format%2Ccompress&cs=srgb&fit=clip&h=30…",
    "https://housinganywhere.imgix.net/unit_type/1626120/8b57f733-ff87-4f3d-97b4-5177ab91d479.jpg?auto=format%2Ccompress&cs=srgb&fit=clip&h=30…"
  ],
  "country": "France",
  "bedrooms": 0,
  "currency": "EUR",
  "latitude": 48.7780291,
  "bathrooms": null,
  "longitude": 2.4686142,
  "description": "Petit studio refait a neuf dans un appartement, dans Immeuble sécurisé avec interphone, meublé (lit armoire bureau chaise)…",
  "free_places": 1,
  "postal_code": "94000",
  "maximum_stay": 0,
  "contract_type": "daily",
  "neighbourhood": "Mont-Mesly",
  "price_display": "€625",
  "property_type": "apartment",
  "bills_included": null,
  "deposit_policy": "classical deposit",
  "advertiser_name": "Arnaud"
}
```

### Response fields

| Field | Type | Description |
|---|---|---|
| `id` | string | Listing identifier. |
| `url` | string | Listing page URL. |
| `city` | string | City. |
| `name` | string | Listing title, or property type with street and city. |
| `size` | integer | Total size as published by the listing. |
| `image` | string | First photo URL. |
| `price` | integer | Rent shown by the listing. |
| `images` | string[] | Photo URLs. |
| `country` | string | Country. |
| `bedrooms` | integer | Number of bedrooms. |
| `currency` | string | Currency code of the price. |
| `latitude` | number | Latitude. |
| `bathrooms` | number | Number of bathrooms, when given. |
| `longitude` | number | Longitude. |
| `description` | string | Listing description. |
| `free_places` | integer | Number of free places published by the listing. |
| `postal_code` | string | Postal code. |
| `maximum_stay` | integer | Maximum stay value published by the listing. |
| `contract_type` | string | Contract type, such as monthly or daily. |
| `neighbourhood` | string | Neighbourhood, when given. |
| `price_display` | string | Price with its currency symbol or code. |
| `property_type` | string | Kind of property, such as apartment or private room. |
| `bills_included` | boolean | True when bills are included, null otherwise. |
| `deposit_policy` | string | Deposit policy label. |
| `advertiser_name` | string | First name of the advertiser. |

## HousingAnywhere Search API

Search HousingAnywhere mid-term rentals by city or search URL, with monthly price, size, deposit policy and advertiser.

`GET | POST https://api.piloterr.com/v2/housinganywhere/search` · **100 credits per request** · [Full reference](https://app.piloterr.com/openapi)

### Request parameters

| Parameter | Type | Required | Description |
|---|---|---|---|
| `query` | string | ✅ | A city path such as Paris--France, or a HousingAnywhere search URL (path /s/...). The page value of a URL selects the results page. |

### Python example

```python
import json
import os
import requests

response = requests.get(
    "https://api.piloterr.com/v2/housinganywhere/search",
    headers={"x-api-key": os.environ["PILOTERR_API_KEY"]},
    params={
        "query": "Paris--France",
    },
    timeout=120,
)
response.raise_for_status()
data = response.json()

print(json.dumps(data, indent=2, ensure_ascii=False)[:2000])
```

### TypeScript example

```typescript
type HousinganywhereSearch = {
  results?: {
    id?: string;
    url?: string;
    city?: string;
    name?: string;
    size?: number;
    image?: string;
    price?: number;
    country?: string;
    bedrooms?: number;
    currency?: string;
    maximum_stay?: number;
    price_display?: string;
    property_type?: string;
    bills_included?: boolean;
    deposit_policy?: string;
    advertiser_name?: string;
  }[];
  pagination?: {
    next?: string;
    page?: number;
    per_page?: number;
    total_pages?: number;
    total_results?: number;
  };
};

const params = new URLSearchParams({
  "query": "Paris--France",
});

const response = await fetch(`https://api.piloterr.com/v2/housinganywhere/search?${params}`, {
  headers: { "x-api-key": process.env.PILOTERR_API_KEY! },
});
if (!response.ok) throw new Error(`Piloterr error ${response.status}: ${await response.text()}`);

const data = (await response.json()) as HousinganywhereSearch;

console.log(JSON.stringify(data, null, 2).slice(0, 2000));
```

<details>
<summary><b>POST variant</b></summary>

```http
POST https://api.piloterr.com/v2/housinganywhere/search
x-api-key: YOUR_API_KEY
Content-Type: application/json

{"query": "Paris--France"}
```
</details>

### Output example

Example response from the API reference, abridged — real values depend on the page you scrape.

```json
{
  "results": [
    {
      "id": "1737067",
      "url": "https://www.housinganywhere.com/room/ut1737067/fr/Saint-Denis/avenue-g-n-ral-gallieni",
      "city": "Saint-Denis",
      "name": "Avenue Général Gallieni, Saint-Denis",
      "size": 200,
      "image": "https://housinganywhere.imgix.net/unit_type/1737067/64aec6af-40d2-4511-8fbf-bcec1186160e.jpg?auto=format%2Ccompress&cs=srgb&fit=clip&h=88…",
      "price": 650,
      "country": "France",
      "bedrooms": 1,
      "currency": "EUR",
      "maximum_stay": 12,
      "price_display": "€650",
      "property_type": "Private room",
      "bills_included": true,
      "deposit_policy": "no deposit",
      "advertiser_name": "Shuibullah"
    },
    {
      "id": "1626120",
      "url": "https://www.housinganywhere.com/room/ut1626120/fr/Créteil/impasse-charles-vildrac",
      "city": "Créteil",
      "name": "Impasse Charles Vildrac, Créteil",
      "size": 10,
      "image": "https://housinganywhere.imgix.net/unit_type/1626120/2def9f1c-dcc9-41b7-9853-5486f309ff4a.jpg?auto=format%2Ccompress&cs=srgb&fit=clip&h=88…",
      "price": 625,
      "country": "France",
      "bedrooms": 0,
      "currency": "EUR",
      "maximum_stay": 0,
      "price_display": "€625",
      "property_type": "Studio",
      "bills_included": null,
      "deposit_policy": "classical deposit",
      "advertiser_name": "Arnaud"
    }
  ],
  "pagination": {
    "next": "https://www.housinganywhere.com/s/Paris--France?page=2",
    "page": 1,
    "per_page": 23,
    "total_pages": 145,
    "total_results": 3325
  }
}
```

### Response fields

| Field | Type | Description |
|---|---|---|
| `results[]` | object[] | Listings of the page: id, name, url, price, price_display, currency, city, country, property_type, bedrooms, size, image, deposit_policy, maximum_stay, advertis |
| `results[].id` | string |  |
| `results[].url` | string |  |
| `results[].city` | string |  |
| `results[].name` | string |  |
| `results[].size` | integer |  |
| `results[].image` | string |  |
| `results[].price` | integer |  |
| `results[].country` | string |  |
| `results[].bedrooms` | integer |  |
| `results[].currency` | string |  |
| `results[].maximum_stay` | integer |  |
| `results[].price_display` | string |  |
| `results[].property_type` | string |  |
| `results[].bills_included` | boolean |  |
| `results[].deposit_policy` | string |  |
| `results[].advertiser_name` | string |  |
| `pagination` | object | page, per_page (listings returned), total_results, total_pages and next, the URL of the following page or null. |
| `pagination.next` | string |  |
| `pagination.page` | integer |  |
| `pagination.per_page` | integer |  |
| `pagination.total_pages` | integer |  |
| `pagination.total_results` | integer |  |

## Code examples in other languages

Ready-to-run examples live in the [`examples/`](examples) folder. Each one reads your key from the `PILOTERR_API_KEY` environment variable.

| Language | Property | Search |
|---|---|---|
| cURL (Bash) | [`property`](examples/curl/property.sh) | [`search`](examples/curl/search.sh) |
| PHP | [`property`](examples/php/property.php) | [`search`](examples/php/search.php) |
| C# | [`property`](examples/csharp/Property.cs) | [`search`](examples/csharp/Search.cs) |
| Go | [`property`](examples/go/property.go) | [`search`](examples/go/search.go) |
| Java | [`property`](examples/java/PropertyExample.java) | [`search`](examples/java/SearchExample.java) |
| Ruby | [`property`](examples/ruby/property.rb) | [`search`](examples/ruby/search.rb) |
| Node.js | [`property`](examples/nodejs/property.mjs) | [`search`](examples/nodejs/search.mjs) |

## Practical use cases

- **Listing monitoring** — Get alerted when new ads matching your criteria are published.
- **Price benchmarks** — Compute market prices per model, category or location.
- **Sourcing** — Find stock, vehicles, parts or equipment faster than manual browsing.
- **Market analytics** — Measure supply, turnover and pricing trends over time.
- **Data products** — Feed valuation models and dashboards with structured listings.

## Why Piloterr?

- **No infrastructure** — no proxies, headless browsers or CAPTCHA solving to run yourself.
- **Structured JSON** — stable, documented fields instead of brittle HTML selectors.
- **Pay per request** — transparent credit cost per endpoint, failed requests are retried for you.
- **One API key, hundreds of sources** — HousingAnywhere plus many other e-commerce, search and company data endpoints in the [Piloterr library](https://www.piloterr.com/library?utm_source=github&utm_medium=referral&utm_campaign=housinganywhere-scraper).
- **Any language** — plain HTTPS + JSON, with examples for Python, TypeScript, cURL, PHP, C#, Go, Java, Ruby and Node.js.
- **Run it over a list** — [Piloterr Dataflow](https://github.com/piloterr/dataflow) calls this API for every row of a CSV or a list, once or on a schedule, and returns the results as a file, an alert or a webhook.

## FAQ

### Is it legal to scrape HousingAnywhere?

Collecting publicly available data is generally allowed in many jurisdictions, but rules depend on your country, the data you collect and how you use it. Avoid personal data unless you have a lawful basis, respect the website's terms where they apply, and get legal advice for your specific use case. This is not legal advice.

### Do I need proxies or a headless browser?

No. Piloterr handles rendering, proxy rotation and retries on its side. You only send an HTTPS request with your `x-api-key` header and receive JSON.

### How much does a request cost?

Credits per call: `/v2/housinganywhere/property` **100**, `/v2/housinganywhere/search` **100**. See the [Piloterr website](https://www.piloterr.com?utm_source=github&utm_medium=referral&utm_campaign=housinganywhere-scraper) for plans.

### What data does the HousingAnywhere API return?

Each endpoint returns structured JSON: **HousingAnywhere Property** — `id`, `url`, `city`, `name`, `size`, `image`; **HousingAnywhere Search** — `results[]`, `results[].id`, `results[].url`, `results[].city`, `results[].name`, `results[].size`.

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

- [Agriaffaires Scraper API](https://github.com/piloterr/agriaffaires-scraper)
- [AllKeyShop Scraper API](https://github.com/piloterr/allkeyshop-scraper)
- [Amber Scraper API](https://github.com/piloterr/amberstudent-scraper)
- [Aqar Scraper API](https://github.com/piloterr/aqar-scraper)
- [Arabam Scraper API](https://github.com/piloterr/arabam-scraper)
- [Artnet Scraper API](https://github.com/piloterr/artnet-scraper)
- [All Piloterr scrapers on GitHub](https://github.com/piloterr)

## Support

- 💬 Join the [Piloterr Discord](https://discord.gg/CFj3ph8aHU) to ask questions and share what you build.
- 📚 Browse the [API reference (OpenAPI)](https://app.piloterr.com/openapi) and the [Piloterr library](https://www.piloterr.com/library?utm_source=github&utm_medium=referral&utm_campaign=housinganywhere-scraper).
- 🔑 [Get your API key](https://app.piloterr.com/register?utm_source=github&utm_medium=referral&utm_campaign=housinganywhere-scraper).

---

<p align="center">
  <a href="https://www.piloterr.com?utm_source=github&amp;utm_medium=referral&amp;utm_campaign=housinganywhere-scraper">
    <picture>
      <source media="(prefers-color-scheme: dark)" srcset="images/logo-dark.svg">
      <img src="images/logo.svg" alt="Piloterr" height="32">
    </picture>
  </a>
  <br>
  <sub>Built by <a href="https://www.piloterr.com?utm_source=github&amp;utm_medium=referral&amp;utm_campaign=housinganywhere-scraper">Piloterr</a> — web scraping APIs for e-commerce, search, real estate and more, one API key.</sub>
</p>

<sub>HousingAnywhere is a trademark of its respective owner. This repository is not affiliated with or endorsed by HousingAnywhere. Examples are released under the MIT license.</sub>
