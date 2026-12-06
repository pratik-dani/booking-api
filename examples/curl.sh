#!/usr/bin/env bash
# Every Booking.com endpoint with example parameters. Each successful call costs 1 credit.
# Travel dates were set when this file was generated: move them forward if they have passed.
#
#   export API_KEY=sk_live_...
#   bash examples/curl.sh

set -euo pipefail

# Bulk Prices
curl -s "https://api.perceptlayer.com/v1/booking/bulk-prices?searches=%5Bobject+Object%5D&searches=%5Bobject+Object%5D" -H "X-API-Key: $API_KEY"

# Destinations
curl -s "https://api.perceptlayer.com/v1/booking/destinations?q=Paris&lang=en-us&currency=EUR" -H "X-API-Key: $API_KEY"

# Facilities
curl -s "https://api.perceptlayer.com/v1/booking/facilities?country=fr&slug=muguet" -H "X-API-Key: $API_KEY"

# Hotel
curl -s "https://api.perceptlayer.com/v1/booking/hotel?country=fr&slug=ritz-paris" -H "X-API-Key: $API_KEY"

# Photos
curl -s "https://api.perceptlayer.com/v1/booking/photos?country=fr&slug=muguet" -H "X-API-Key: $API_KEY"

# Prices
curl -s "https://api.perceptlayer.com/v1/booking/prices?ss=Paris&checkin=2027-01-04&checkout=2027-01-07&group_adults=2&dest_id=-1456928&dest_type=city" -H "X-API-Key: $API_KEY"

# Review Scores
curl -s "https://api.perceptlayer.com/v1/booking/review-scores?country=fr&slug=muguet" -H "X-API-Key: $API_KEY"

# Reviews
curl -s "https://api.perceptlayer.com/v1/booking/reviews?country=fr&slug=muguet&page=1&limit=10&sort=recent_desc&lang=en-us" -H "X-API-Key: $API_KEY"

# Rooms
curl -s "https://api.perceptlayer.com/v1/booking/rooms?country=fr&slug=muguet&checkin=2027-01-09&checkout=2027-01-11&group_adults=2" -H "X-API-Key: $API_KEY"

# Search
curl -s "https://api.perceptlayer.com/v1/booking/search?ss=Paris&checkin=2027-01-04&checkout=2027-01-07&group_adults=2&dest_id=-1456928&dest_type=city" -H "X-API-Key: $API_KEY"

# Search By Url
curl -s "https://api.perceptlayer.com/v1/booking/search-by-url?url=https%3A%2F%2Fwww.booking.com%2Fsearchresults.html%3Fss%3DParis" -H "X-API-Key: $API_KEY"
