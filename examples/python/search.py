"""Booking.com API: search (/v1/booking/search).

    pip install requests
    API_KEY=sk_live_... python search.py
"""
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
