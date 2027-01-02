#!/bin/bash
while IFS= read -r username || [[ -n "$username" ]]; do
    [[ -z "$username" ]] && continue
    if id "$username" >/dev/null 2>&1; then
        if usermod -L "$username" >/dev/null; then
            printf 'User %s locked\n' "$username"
        else
            printf 'Failed to lock user %s\n' "$username" >&2
            exit 1
        fi
    else
        printf 'User %s not found\n' "$username"
    fi
done < "$1"
