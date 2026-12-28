#!/bin/sh
set -eu

cd "$(dirname "$0")"

codex plugin marketplace add cursor/plugins
codex plugin add pstack@cursor-plugins

codex plugin marketplace add mattpocock/skills
codex plugin add mattpocock-skills@mattpocock

npx --yes skills@latest add ./skills --global --agent codex --skill '*'
