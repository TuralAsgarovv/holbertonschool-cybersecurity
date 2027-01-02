#!/bin/bash
[[ -d "$1" ]] || exit 1
mkdir -p "$1/backups" || exit 1
shopt -s nullglob
for file in "$1"/*.log; do
    size=$(stat -c%s -- "$file") || exit 1
    if [ "$size" -gt 1024 ]; then
        gzip -- "$file" && mv -- "$file.gz" "$1/backups/" || exit 1
    else
        printf 'Skipping small file: %s\n' "$(basename -- "$file")"
    fi
done
