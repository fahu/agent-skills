#!/bin/sh
set -eu

cd "$(dirname "$0")"

case "$#:${1-}" in
  0:|1:first-party|1:third-party) ;;
  *) echo "Usage: $0 [first-party|third-party]" >&2; exit 2 ;;
esac

if [ "${1-}" != third-party ]; then
  npx --yes skills@latest add ./skills --global --agent codex --skill '*'
fi

if [ "${1-}" != first-party ]; then
  codex plugin marketplace add cursor/plugins
  codex plugin add pstack@cursor-plugins

  codex plugin marketplace add mattpocock/skills
  codex plugin add mattpocock-skills@mattpocock
fi
