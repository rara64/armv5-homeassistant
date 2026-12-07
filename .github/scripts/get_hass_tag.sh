#!/bin/bash

TAG=$( \
  ./.github/scripts/curl_github_api.sh https://api.github.com/repos/home-assistant/core/releases \
  | jq -r 'first(map(select(.prerelease==false)) | first | .tag_name)' \
)

if [ -z "$TAG" ] || [ "$TAG" == "null" ]; then
  echo "Failed to fetch TAG"
  exit 1
fi

if ! [[ "$TAG" =~ ^[0-9]+\.[0-9]+\.[0-9]+(-[0-9A-Za-z.]+)?$ ]]; then
  echo "Bad TAG"
  exit 1
fi

echo $TAG
