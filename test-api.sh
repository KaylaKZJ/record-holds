#!/bin/bash
# Test the Self-Posting API (Bash version)

SECRET_TOKEN="your-secret-token-here"
BASE_URL="http://localhost:4321"

echo "Testing POST /api/submit..."
echo ""

curl -X POST "$BASE_URL/api/submit" \
  -H "Authorization: Bearer $SECRET_TOKEN" \
  -H "Content-Type: application/json" \
  -d '{
    "title": "Test Post - '"$(date '+%Y-%m-%d %H:%M:%S')"'",
    "date": "'"$(date '+%Y-%m-%d')"'",
    "author": "Kayla (test)",
    "content": "# Test Submission\n\nThis is a test post.\n\n**Status:** Testing...",
    "signature": "-----BEGIN PGP SIGNATURE-----\nTest\n-----END PGP SIGNATURE-----",
    "attractor_hash": "test-hash-12345"
  }' \
  -w "\n\nHTTP Status: %{http_code}\n" \
  -s | jq .

echo ""
echo "If you see a success message above, the API is working correctly."
