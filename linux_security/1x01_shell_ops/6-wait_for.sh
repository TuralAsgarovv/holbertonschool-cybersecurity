#!/bin/bash
until nc -z "$1" 80 >/dev/null 2>&1; do
    printf 'Waiting...\n'
    sleep 1
done
printf 'Service UP!\n'
