#!/usr/bin/env bash
set -e
cd "$(dirname "$0")"
rm -f lambda.zip
zip -r9 lambda.zip handler.py
mv lambda.zip ../terraform/lambda.zip || mv lambda.zip ../lambda.zip
echo "lambda.zip created"
