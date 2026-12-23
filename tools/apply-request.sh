#!/bin/bash
# Applies a fare request of the revenue team to fares.json and to the page.
# Usage: bash tools/apply-request.sh RM-112

request="requests/$1.txt"
if [ ! -f "$request" ]; then
  echo "No request $request" >&2
  exit 1
fi

# Read the route, the cabin and the new fare from the request.
route=$(grep '^Route:' "$request" | sed 's/^Route: //')
from=${route%% to *}
rest=${route#* to }
to=${rest%%, *}
cabin=${rest#*, }
fare=$(grep '^New fare:' "$request" | sed 's/^New fare: //')

# Write the fare as on the page: 16000 becomes 16,000.
shown=$fare
while [[ $shown =~ ^([0-9]+)([0-9]{3})(,|$) ]]; do
  shown="${BASH_REMATCH[1]},${BASH_REMATCH[2]}${shown#${BASH_REMATCH[1]}${BASH_REMATCH[2]}}"
done

# Replace the fare on the line of this route, in a copy, then put the copy in place.
sed "/\"from\": \"$from\", \"to\": \"$to\", \"cabin\": \"$cabin\"/s/\"fare\": [0-9]*/\"fare\": $fare/" fares.json > fares.json.new
mv fares.json.new fares.json

# Same thing on the row of the page.
sed "/<td>$from<\/td><td>$to<\/td><td>$cabin<\/td>/s/US\$[0-9,]*/US\$$shown/" index.html > index.html.new
mv index.html.new index.html
echo "Applied $1: $from to $to, $cabin, now $fare"
