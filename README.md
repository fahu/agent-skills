# Fahu agent skills

Personal Codex skills for [coding conventions](skills/coding-conventions/SKILL.md),
[commits](skills/commits/SKILL.md) and [GitHub pull requests](skills/github-pr-management/SKILL.md).

## Install

Requires Git, Node.js with npx, and the Codex CLI.

```sh
git clone https://github.com/fahu/agent-skills.git
cd agent-skills
./install.sh
```

The installer copies the three personal skills to `~/.agents/skills/` and installs
two plugins from their upstream marketplaces. Open a new Codex session to use them.

| Plugin | Example skill |
| --- | --- |
| [pstack](https://github.com/cursor/plugins/tree/main/pstack) | `$pstack:how` |
| [Matt Pocock’s skills](https://github.com/mattpocock/skills) | `$mattpocock-skills:tdd` |

## Update

To refresh the personal skills, run `git pull --ff-only` and `./install.sh`
from this checkout. To refresh the plugin marketplaces, run the following.

```sh
codex plugin marketplace upgrade cursor-plugins
codex plugin marketplace upgrade mattpocock
```
