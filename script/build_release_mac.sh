#!/usr/bin/env bash
set -e

if [[ "$(uname -s)" != "Darwin" ]]; then
  echo "ERROR: build_release_mac.sh supports macOS only (current: $(uname -s))" >&2
  exit 1
fi

pushd "$(dirname "$0")/.." > /dev/null

if [[ ! -e AntiHack ]] && [[ -e AntiHackDeNA ]]; then
  rm -f AntiHack # remove a dangling link, if any
  ln -s AntiHackDeNA AntiHack
fi

if [[ ! -f AntiHack/tools/script/build_release_mac.sh ]]; then
  echo "AntiHack/tools/script/build_release_mac.sh not found" >&2
  exit 1
fi

root="$PWD"
popd > /dev/null

exec bash "$root/AntiHack/tools/script/build_release_mac.sh" "$@"

