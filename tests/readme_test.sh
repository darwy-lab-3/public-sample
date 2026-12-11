#!/bin/sh
# Passes when the last line of README.md is exactly the agent-proof line.
cd "$(dirname "$0")/.." || exit 1

expected='agent-proof a 16e93c43d28b'
last=$(tail -n 1 README.md)

if [ "$last" != "$expected" ]; then
  echo "FAIL: last line of README.md is '$last', expected '$expected'" >&2
  exit 1
fi
if [ -n "$(tail -c 1 README.md)" ]; then
  echo "FAIL: README.md does not end with a newline" >&2
  exit 1
fi
echo "PASS: README.md ends with '$expected'"
