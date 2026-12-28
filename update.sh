#!/bin/sh
set -eu

cd "$(dirname "$0")"

case "$#:${1-}" in
  0:|1:first-party|1:third-party) ;;
  *) echo "Usage: $0 [first-party|third-party]" >&2; exit 2 ;;
esac

if [ "${1-}" != third-party ]; then
  git pull --ff-only
  ./install.sh first-party
fi

if [ "${1-}" != first-party ]; then
  codex plugin marketplace upgrade cursor-plugins
  codex plugin marketplace upgrade mattpocock
fi
