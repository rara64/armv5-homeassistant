#!/bin/bash

curl --retry 5 --retry-delay 5 --retry-connrefused --max-time 30 --silent \
  -H "Authorization: token ${{ secrets.WHEELS_TOKEN }}" \
  "$1"
