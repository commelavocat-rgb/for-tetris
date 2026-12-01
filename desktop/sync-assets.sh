#!/usr/bin/env bash
set -e
cd "$(dirname "$0")"
cp ../index.html ../manifest.json .
echo "Synced index.html and manifest.json into desktop/"
