#!/bin/sh
cd "$(dirname "$0")/fundex" || exit 1
exec python3 -B scripts/clean_build.py "$@"
