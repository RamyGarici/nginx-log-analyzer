# Web Server Log Analyzer

A lightweight Bash script to quickly parse standard web server access logs (Nginx / Apache Combined Log Format) and extract key traffic and security insights.

## Features

Generates a clean terminal summary displaying:
- **Top 5 IP Addresses:** Identifies the most active clients or potential brute-force/scraping sources.
- **Top 5 Most Requested Paths:** Highlights the most frequently accessed endpoints or targeted URLs.
- **Top 5 Response Status Codes:** Provides an overview of HTTP responses (`200`, `404`, `403`, `500`, etc.).
- **Top 5 User Agents:** Lists the most common browsers, bots, or automated scanning tools.

## Prerequisites

- **OS:** Linux / macOS / WSL
- **Standard Unix utilities:** `bash`, `awk`, `sort`, `uniq`, `head`, `cat`
- **Log Format:** Standard Apache or Nginx Combined Access Log format:

```text
<IP> - - [<timestamp>] "<METHOD> <PATH> <PROTOCOL>" <STATUS> <BYTES> "<REFERER>" "<USER_AGENT>"
```

## Installation

1. Save the script as `log_analyzer.sh`.
2. Grant execution permissions:

```bash
chmod +x log_analyzer.sh
```

## Usage

Pass the path to your log file as the first argument:

```bash
./log_analyzer.sh /var/log/nginx/access.log
```

## Example Output

![Output Screenshot](screen.png)
