#!/bin/sh
set -eu

gelf=$1
scratch=$(mktemp -d)
trap 'rm -rf "$scratch"' EXIT HUP INT TERM
cd "$scratch"

cat > example.gelf <<'GELF'
%% Example template
%% param el : type

list-${el}/item : ${el} -> list-${el}.
GELF

cat > valid.elf.in <<'GELF'
%{
%{
%gelf missing.gelf .
}%
}%
%gelf example.gelf \
  el=bit \
  .
GELF
"$gelf" valid.elf.in > output
grep -Fxq '%gelf missing.gelf .' output
grep -Fxq 'list-bit/item : bit -> list-bit.' output

reject() {
    printf '%s\n' "$1" > invalid.elf.in
    if "$gelf" invalid.elf.in > output 2> error; then
        echo "Accepted invalid input $1" >&2
        exit 1
    fi
    test ! -s output
    grep -Fq "$2" error
}

reject '%gelf example.gelf .' 'missing argument el'
reject '%gelf example.gelf el=bit el=flag .' 'duplicate argument el'
reject '%gelf example.gelf other=bit .' 'unknown parameter other'
reject '%gelf example.gelf el=Bit .' 'expected an LF constant name'
reject '%gelf example.gelf el=bit' 'expected a final standalone dot'
reject '%gelf example.gelf \' 'expected invocation arguments after backslash'
printf '%s\n' 'bad-${unknown} : type.' >> example.gelf
reject '%gelf example.gelf el=bit .' 'unknown placeholder unknown'
