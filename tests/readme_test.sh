#!/bin/sh
set -eu
cd "$(dirname "$0")/.."
expected="agent-proof a 2a7de6bf4bb8"
actual="$(tail -n 1 README.md)"
if [ "$actual" != "$expected" ]; then
  echo "FAIL: last line of README.md is '$actual', expected '$expected'" >&2
  exit 1
fi
echo "PASS: README.md ends with '$expected'"
