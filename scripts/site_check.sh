#!/bin/bash

# Fetch HTTP status code
STATUS_CODE=$(curl -s -o /dev/null -w "%{http_code}" http://localhost)

# Check if code is 200
if [ "$STATUS_CODE" -eq 200 ]; then
    echo "OK"
else
    echo "FAIL: $STATUS_CODE"
    exit 1
fi
