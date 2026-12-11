#!/bin/sh
set -eu

readme="$(dirname "$0")/../README.md"
expected='agent-proof a ffe44ef3f116'
actual=$(tail -n 1 "$readme")

if [ "$actual" = "$expected" ]; then
  echo "PASS: README.md ends with '$expected'"
else
  echo "FAIL: README.md last line is '$actual', expected '$expected'" >&2
  exit 1
fi
