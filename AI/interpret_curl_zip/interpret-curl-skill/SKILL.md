---
name: interpret-curl
description: "Interprets curl/API JSON output as a formatted table using shell + jq. Useful for quickly viewing API responses, especially AFN/ARF tax services, company data (CUI), or any JSON API output."
---
# /interpret-curl

Interprets curl or API JSON output as a formatted table. Ideal for AFN (Agenția Națională de Facturare) TVA services, company CUI lookups, or any JSON API response. Uses pure shell commands and `jq` for JSON parsing - fully reproducible without Python.

## Trigger

`/interpret-curl`

## What it does

Takes raw JSON from curl/API calls and renders key fields in a readable table format. The process is:

1. **Save** raw JSON to a temporary file
2. **Extract** key fields using `jq` (one value per line)
3. **Read** fields by line number into bash variables
4. **Format** as a clean table

Fully reproducible - no Python dependency, works on any system with `curl` and `jq`.

## Usage

```bash
# Direct CUI lookup (builds its own curl command)
/interpret-curl --cui 14399840

# With custom date
/interpret-curl --cui 14399840 --date 2026-12-15

# Pipe from existing curl command
curl -s "https://api.example.com/..." | /interpret-curl
```

## Where to put it

Place the script anywhere in your `$PATH`, for example:

- `~/bin/interpret-curl` (create the directory first: `mkdir -p ~/bin`)
- `/usr/local/bin/interpret-curl`
- Any location in your existing PATH

Make it executable:
```bash
chmod +x ~/bin/interpret-curl
```

## The script

The script at `~/bin/interpret-curl`:

1. Accepts `--cui <number>` to query a specific CUI, or reads JSON from stdin
2. Accepts `--date <yyyy-mm-dd>` to override the default date
3. Saves the API response to `/tmp/interpret-curl-raw.json`
4. Extracts 20 key fields using `jq` into `/tmp/interpret-curl-fields.txt` (one value per line)
5. Reads each field by line number using `sed -n Np`
6. Outputs a formatted table to stdout

## Output format

The script produces a clean table like:

```
============================================================
API RESPONSE TABLE
============================================================
Data consultației: 2026-12-13
CUI: 14399840
Denumire: DANTE INTERNATIONAL SA
Status înregistrare: INREGISTRAT din data 29.08.2006
Data înregistrării: 2002-01-23
Status RO-e-Factura: false
Nr. înregistrare COM: J2002000372404
Cod CAEN: 4754

TVA Registration:
  scpTVA: true
  Perioada TVA: de la 2002-02-01 până la 

Addresses:
  Sediu social: Şos. Virtuţii, nr. 148
  Localitate: Sector 6 Mun. Bucureşti, sector 6
  Cod postal: 60787

Domiciliu fiscal:
  Strada: Str. Gara Herăstrău, nr. 6
  Localitate: Sector 2 Mun. Bucureşti, sector 2
  Cod postal: 

===========================================================
```

## Requirements

- `curl` for HTTP requests
- `jq` for JSON parsing

Both are typically available on most Linux systems. Install if needed:
- Debian/Ubuntu: `sudo apt-get install curl jq`
- Fedora/CentOS: `sudo dnf install curl jq`
- macOS: `brew install curl jq`

## Examples

### Basic CUI lookup
```bash
/interpret-curl --cui 14399840
```

### With custom date
```bash
/interpret-curl --cui 14399840 --date 2026-12-15
```

### Pipe from existing curl
```bash
curl -s "https://webservicesp.anaf.ro/api/PlatitorTvaRest/v9/tva" \
  -H "Content-Type: application/json" \
  -d '[{"cui": 14399840, "data": "2026-12-13"}]' | /interpret-curl
```

## How it works (reproducible pipeline)

```mermaid
flowchart TD
    A[Start] --> B{--cui provided?}
    B -- yes --> C[Build curl with CUI and date]
    B -- no --> D[Read JSON from stdin]
    C --> E[Save to /tmp/interpret-curl-raw.json]
    D --> E
    E --> F[Extract fields with jq > /tmp/interpret-curl-fields.txt]
    F --> G[Read each field by line number with sed]
    G --> H[Format as table]
    H --> I[Output to stdout]
    I --> End
```