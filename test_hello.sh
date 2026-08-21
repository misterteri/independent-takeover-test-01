#!/usr/bin/env bash
set -u
actual="$(bash hello.sh)"
expected="Hello, independent-takeover!"
if [ "$actual" = "$expected" ]; then
  exit 0
else
  echo "FAIL: expected '$expected', got '$actual'" >&2
  exit 1
fi
