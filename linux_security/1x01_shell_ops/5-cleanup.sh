#!/bin/bash
while IFS= read -r username || [[ -n "$username" ]]; do
    [[ -z "$username" ]] && continue
    if id "$username" >/dev/null 2>&1; then
        if usermod -L "$username" >/dev/null; then
            echo "User $username locked"
        else
            echo "Failed to lock user $username" >&2
            exit 1
        fi
    else
        echo "User $username not found"
    fi
done < "$1"
