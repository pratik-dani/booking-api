# Booking.com API

Booking.com API for hotel search and prices by destination and dates, plus rooms, reviews, review scores and photos, as JSON. 1 credit per call.

This repo has runnable Python, JavaScript and cURL examples for every Booking.com endpoint, MCP setup for AI agents, and real responses recorded from the API in [`samples/`](samples). The API is [Perceptlayer](https://perceptlayer.com/apis/booking?utm_source=github&utm_medium=referral&utm_campaign=booking-api): one key for 650+ websites and 3,500+ endpoints, structured JSON, and you pay only for calls that return data.

## Quick start

1. [Sign up](https://perceptlayer.com/signup?utm_source=github&utm_medium=referral&utm_campaign=booking-api) with your email. New accounts get 100 free credits, no card.
2. Create a key in the [dashboard](https://perceptlayer.com/dashboard/keys?utm_source=github&utm_medium=referral&utm_campaign=booking-api) and export it: `export API_KEY=sk_live_...`
3. Run an example:

```bash
curl -s "https://api.perceptlayer.com/v1/booking/search?ss=Paris&checkin=2027-01-04&checkout=2027-01-07&group_adults=2&dest_id=-1456928&dest_type=city" -H "X-API-Key: $API_KEY"
```

Response, shortened from [`samples/search.json`](samples/search.json):

```json
{
  "success": true,
  "data": {
    "title": "Booking.com: Hotels in Paris. Book your hotel now!",
    "canonical_url": "https://www.booking.com/searchresults.html",
    "og": {
      "site_name": "Booking.com",
      "type": "website",
      "url": "https://www.booking.com/searchresults.html",
      "title": "Help! Which property is best?",
      "description": "I found these great hotels on Booking.com and love them all. Help me decide which one to book!",
      "locale": "en_US"
    },
    "total_results": 0,
    "parsed": true
  },
  "meta": {
    "url": "https://www.booking.com/searchresults.html?ss=Paris&checkin=2026-06-01&checkout=2026-06-04&group_adults=2&dest_id=-1456928&dest_type=city",
    "duration_ms": 4979.6,
    "scraped_at": "2026-11-12T13:14:46+00:00",
    "cached": false,
    "booking_pool_attempts": 2,
    "booking_pool_stages": [
      "aws_waf_replay_attempts_exhausted",
      "aws_waf_replay_success"
    ]
  }
}
  ...
```

## Endpoints

11 endpoints. Every successful call costs 1 credit.

| Endpoint | Request | Required parameters | Recorded response |
| --- | --- | --- | --- |
| [Bulk Prices](https://docs.perceptlayer.com/api-reference/booking/bulk-prices?utm_source=github&utm_medium=referral&utm_campaign=booking-api) | `POST /v1/booking/bulk-prices` | `searches` |  |
| [Destinations](https://docs.perceptlayer.com/api-reference/booking/destinations?utm_source=github&utm_medium=referral&utm_campaign=booking-api) | `GET /v1/booking/destinations` | `q` | [sample](samples/destinations.json) |
| [Facilities](https://docs.perceptlayer.com/api-reference/booking/facilities?utm_source=github&utm_medium=referral&utm_campaign=booking-api) | `GET /v1/booking/facilities` | none | [sample](samples/facilities.json) |
| [Hotel](https://docs.perceptlayer.com/api-reference/booking/hotel?utm_source=github&utm_medium=referral&utm_campaign=booking-api) | `GET /v1/booking/hotel` | none | [sample](samples/hotel.json) |
| [Photos](https://docs.perceptlayer.com/api-reference/booking/photos?utm_source=github&utm_medium=referral&utm_campaign=booking-api) | `GET /v1/booking/photos` | none | [sample](samples/photos.json) |
| [Prices](https://docs.perceptlayer.com/api-reference/booking/prices?utm_source=github&utm_medium=referral&utm_campaign=booking-api) | `GET /v1/booking/prices` | `ss`, `checkin`, `checkout` | [sample](samples/prices.json) |
| [Review Scores](https://docs.perceptlayer.com/api-reference/booking/review-scores?utm_source=github&utm_medium=referral&utm_campaign=booking-api) | `GET /v1/booking/review-scores` | none | [sample](samples/review-scores.json) |
| [Reviews](https://docs.perceptlayer.com/api-reference/booking/reviews?utm_source=github&utm_medium=referral&utm_campaign=booking-api) | `GET /v1/booking/reviews` | none | [sample](samples/reviews.json) |
| [Rooms](https://docs.perceptlayer.com/api-reference/booking/rooms?utm_source=github&utm_medium=referral&utm_campaign=booking-api) | `GET /v1/booking/rooms` | none | [sample](samples/rooms.json) |
| [Search](https://docs.perceptlayer.com/api-reference/booking/search?utm_source=github&utm_medium=referral&utm_campaign=booking-api) | `GET /v1/booking/search` | `ss` | [sample](samples/search.json) |
| [Search By Url](https://docs.perceptlayer.com/api-reference/booking/search-by-url?utm_source=github&utm_medium=referral&utm_campaign=booking-api) | `GET /v1/booking/search-by-url` | `url` | [sample](samples/search-by-url.json) |

Full parameter reference: [docs.perceptlayer.com](https://docs.perceptlayer.com/api-reference/booking/search?utm_source=github&utm_medium=referral&utm_campaign=booking-api). OpenAPI: [`https://perceptlayer.com/openapi.json`](https://perceptlayer.com/openapi.json).

## What you can get

The Booking.com API returns Booking.com hotel data as JSON through 11 endpoints.

- **Search and prices:** `search` and `prices` take a destination in `ss`, with `checkin`, `checkout`, `group_adults`, `group_children`, `no_rooms`, `dest_id`, `dest_type` (city, region, district, hotel, landmark or airport), `lang` and `currency`. `search-by-url` takes a Booking.com `url`, and `bulk-prices` is a POST that takes a list of `searches`.
- **Destinations:** `destinations` takes `q`, with `lang` and `currency`.
- **Hotels:** `hotel`, `rooms`, `facilities`, `photos` and `review-scores` take a hotel `url`, or its `country` and `slug`; most also take the stay dates and guests.
- **Reviews:** `reviews` takes the same hotel fields, with `page`, `limit` and `sort` (recent_desc, recent_asc, score_desc or score_asc).

The recorded `prices` call for Paris, 20 to 23 November for 2 adults, returns `prices`, each with `name`, `url`, `price`, `review_score`, `location` and `image`, and `total_prices`. The recorded `rooms` call returns `rooms` with `name`, `price`, `occupancy`, `beds` and `available`.

## Examples

### Python

[`examples/python/search.py`](examples/python/search.py)

```python
import json
import os
from datetime import date, timedelta

import requests

def in_days(n):
    return (date.today() + timedelta(days=n)).isoformat()

params = {
    "ss": "Paris",
    "checkin": in_days(29),
    "checkout": in_days(32),
    "group_adults": "2",
    "dest_id": "-1456928",
    "dest_type": "city",
}

response = requests.get(
    "https://api.perceptlayer.com/v1/booking/search",
    params=params,
    headers={"X-API-Key": os.environ["API_KEY"]},
    timeout=60,
)
if not response.ok:
    raise SystemExit(response.json()["error"]["message"])

print("credits used:", response.headers["X-Credits-Used"])
print(json.dumps(response.json(), indent=2)[:4000])
```

### JavaScript (Node.js 18+)

[`examples/javascript/search.mjs`](examples/javascript/search.mjs)

```js
const inDays = (n) => new Date(Date.now() + n * 86_400_000).toISOString().slice(0, 10);

const url = new URL("https://api.perceptlayer.com/v1/booking/search");
url.searchParams.set("ss", "Paris");
url.searchParams.set("checkin", inDays(29));
url.searchParams.set("checkout", inDays(32));
url.searchParams.set("group_adults", "2");
url.searchParams.set("dest_id", "-1456928");
url.searchParams.set("dest_type", "city");

const response = await fetch(url, {
  headers: { "X-API-Key": process.env.API_KEY },
  signal: AbortSignal.timeout(60_000),
});
const body = await response.json();
if (!response.ok) throw new Error(body.error.message);

console.log("credits used:", response.headers.get("X-Credits-Used"));
console.log(JSON.stringify(body, null, 2).slice(0, 4000));
```

### cURL

[`examples/curl.sh`](examples/curl.sh) calls every endpoint with example parameters.

## Use from AI agents (MCP)

Perceptlayer runs a remote MCP server at `https://api.perceptlayer.com/mcp`. An agent finds the Booking.com endpoints with `search_endpoints`, reads their parameters with `get_endpoint` and calls them with `call_endpoint`.

Claude Code:

```bash
claude mcp add --transport http perceptlayer https://api.perceptlayer.com/mcp --header "X-API-Key: $API_KEY"
```

Cursor: [`examples/mcp/cursor.json`](examples/mcp/cursor.json). VS Code: [`examples/mcp/vscode.json`](examples/mcp/vscode.json). Claude and ChatGPT connectors can sign in with OAuth instead of a key. Setup for other clients: [docs.perceptlayer.com/ai-agents](https://docs.perceptlayer.com/ai-agents?utm_source=github&utm_medium=referral&utm_campaign=booking-api).

## Use cases

- Track hotel prices in a destination for set dates
- Compare review scores across hotels in an area
- Check room availability for a hotel and stay
- Collect reviews for sentiment analysis

## Pricing

- 1 credit per successful call. Invalid parameters, empty results, rate limits and source outages cost nothing; the `X-Credits-Used` header reports each call's cost.
- 100 free credits on signup, no card.
- Prepaid packs, no subscription: from $15 for 10,000 credits ($1.50 per 1,000 calls) down to $0.60 per 1,000. Credits last 12 months. [Pricing](https://perceptlayer.com/pricing?utm_source=github&utm_medium=referral&utm_campaign=booking-api).

## FAQ

#### Do I need a Booking.com affiliate account?

No. You call this Booking.com API with your Perceptlayer key in the `X-API-Key` header, with no Booking.com partner account to set up.

#### How much does the Booking.com API cost?

Each successful call costs one credit. New accounts get free credits to start, and credit packs bring the price down as you scale.

#### What format are responses in?

Every endpoint returns JSON, with no HTML parsing on your side. In the recordings, `price` and `review_score` are strings.

## More website APIs

Same key, same JSON conventions: [AliExpress](https://github.com/pratik-dani/aliexpress-api) · [Amazon](https://github.com/pratik-dani/amazon-api) · [Zillow](https://github.com/pratik-dani/zillow-api) · [Google Maps](https://github.com/pratik-dani/google-maps-api) · [Google Flights](https://github.com/pratik-dani/google-flights-api) · [Airbnb](https://github.com/pratik-dani/airbnb-api) · [Indeed](https://github.com/pratik-dani/indeed-api) · [Walmart](https://github.com/pratik-dani/walmart-api) · [Trustpilot](https://github.com/pratik-dani/trustpilot-api) · [Google Trends](https://github.com/pratik-dani/google-trends-api) · [Google Finance](https://github.com/pratik-dani/google-finance-api) · [Trainline](https://github.com/pratik-dani/trainline-api). All 650+ websites and 3,500+ endpoints: [perceptlayer.com/apis](https://perceptlayer.com/apis?utm_source=github&utm_medium=referral&utm_campaign=booking-api).

## License

The examples in this repo are MIT licensed. Calls go to the Perceptlayer API under its [terms](https://perceptlayer.com/legal/terms?utm_source=github&utm_medium=referral&utm_campaign=booking-api).
