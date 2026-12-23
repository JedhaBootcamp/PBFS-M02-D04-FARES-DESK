# Cathay Pacific fares desk

- The website reads the fares from `fares.json`. The page `index.html` shows them.
- Fares are in US dollars, written `US$16,000`. Every fare is a return ticket, taxes included.
- The revenue team sends each fare change as a request in `requests/`. Apply it with `bash tools/apply-request.sh <request>`.
