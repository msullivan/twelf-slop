#!/bin/sh
set -eu

revision=4224d07cf7a32f69321fd0878043e84539163ee0
prefix=${1:-"$HOME/.local"}
scratch=$(mktemp -d)
trap 'rm -rf "$scratch"' EXIT HUP INT TERM

git init -q "$scratch/twelf"
git -C "$scratch/twelf" fetch --depth 1 https://github.com/standardml/twelf.git "$revision"
git -C "$scratch/twelf" checkout --detach FETCH_HEAD
make -C "$scratch/twelf" mlton
mkdir -p "$prefix/bin"
install "$scratch/twelf/bin/twelf-server" "$prefix/bin/twelf-server"
printf 'version\nquit\n' | "$prefix/bin/twelf-server"
