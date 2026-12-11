#!/bin/sh
set -eu

cd "$(dirname "$0")/.."

expected='agent-proof a 0643e5b39e13'
actual=$(tail -n 1 README.md) || actual=

if [ "$actual" = "$expected" ]; then
	echo PASS
else
	echo "FAIL: last line of README.md is '$actual', expected '$expected'" >&2
	exit 1
fi
