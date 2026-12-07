#!/bin/bash

# Usage: . <url> [output_file]

if [ -z "$WHEELS_TOKEN" ]; then
  echo 'WHEELS_TOKEN is not set'
  exit 1
fi

args=( --retry 5 --retry-delay 5 --retry-connrefused --max-time 30 --silent -L -H "Authorization: token $WHEELS_TOKEN" )

if [ -n "$2" ]; then
  args+=( -o "$2" )
fi

curl "${args[@]}" "$1"
