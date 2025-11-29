# Authorized Author Keys

This directory contains the public GPG/PGP keys of authorized contributors to The Record Holds.

## Verification

All posts submitted via the `/api/submit` endpoint must be signed by one of these keys.

## Key Format

Keys should be exported in ASCII-armored format:

```
gpg --armor --export <key-id> > author-name.asc
```

## Current Authors

- `kayla.asc` - Kayla (Principal Investigator)

Future keys will be added as the triangle becomes a chorus.
