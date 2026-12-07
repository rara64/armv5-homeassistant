#!/bin/bash

TAG=$( \
  ./scripts/curl_github_api.sh https://api.github.com/repos/home-assistant/core/releases \
  | jq -r 'first(map(select(.prerelease==false)) | first | .tag_name)' \
)

if [[ "$TAG" =~ ^[0-9]+\.[0-9]+\.[0-9]+(-[0-9A-Za-z.]+)?$ ]]; then
  echo "Bad TAG"
  exit 1
fi

echo $TAG
