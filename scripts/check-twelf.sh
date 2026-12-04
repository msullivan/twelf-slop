#!/bin/sh
set -eu

server=$1
config=$2
log=$(mktemp)
trap 'rm -f "$log"' EXIT HUP INT TERM

if ! printf 'set chatter 1\nset unsafe false\nset doubleCheck true\nmake %s\nquit\n' "$config" |
    "$server" > "$log" 2>&1; then
    cat "$log" >&2
    exit 1
fi

cat "$log"
# Twelf reports a command failure in its output even when it exits successfully.
if grep -q '^%% ABORT %%' "$log" || [ "$(grep -c '^%% OK %%' "$log")" -ne 5 ]; then
    exit 1
fi
