# Fahu agent skills

Install personal skills from this checkout and third-party plugins from their
upstream Codex marketplaces. Run the scripts from a terminal with Git, Node.js
(including npx) and the Codex CLI installed.

```sh
git clone https://github.com/fahu/agent-skills.git
cd agent-skills
./install.sh
```

Keep the checkout for updates. Open a new Codex session after installing or
updating skills.

| Scope | Install | Update |
| --- | --- | --- |
| Everything | `./install.sh` | `./update.sh` |
| First-party only | `./install.sh first-party` | `./update.sh first-party` |
| Third-party only | `./install.sh third-party` | `./update.sh third-party` |

## First-party skills

The installer copies the skills in [skills/](skills/) to `~/.agents/skills/`.
Updates fast-forward this checkout and reinstall the local skills. To try
local edits before committing, run `./install.sh first-party`.

| Skill | Use it to |
| --- | --- |
| [`$fahu-coding-conventions`](skills/fahu-coding-conventions/SKILL.md) | Apply consistent formatting to conditionals and guard clauses. |
| [`$fahu-commits`](skills/fahu-commits/SKILL.md) | Split changes into focused commits and write conventional commit messages. |
| [`$fahu-github-pr-management`](skills/fahu-github-pr-management/SKILL.md) | Evaluate review feedback, organize fixes and reply to reviewers. |

## Third-party skills

Codex installs each plugin as a whole. `./update.sh third-party` refreshes the
plugin marketplaces without changing this checkout. The lists below show the
skills by workflow. Check the upstream links for changes since the last README
update.

| Plugin | Workflows | Example |
| --- | --- | --- |
| [pstack](https://github.com/cursor/plugins/tree/main/pstack) | Investigate code, compare designs, and verify changes. | `$pstack:how` |
| [Matt Pocock’s skills](https://github.com/mattpocock/skills) | Plan features, implement tickets, debug and review code. | `$mattpocock-skills:tdd` |

<details>
<summary>pstack skills</summary>

Use the `$pstack:` prefix. [Upstream skill list](https://github.com/cursor/plugins/tree/main/harness/pstack/claude-code/skills)

| Area | Skills |
| --- | --- |
| Setup and guidance | `poteto-help`, `setup-pstack`, `poteto-mode`, `teach` |
| Investigation | `how`, `why`, `blast-radius`, `recall`, `figure-it-out`, `interrogate` |
| Design and decisions | `architect`, `arena`, `reframe`, `sharpen`, `statechart` |
| Implementation and review | `bro`, `correct`, `swarm`, `tdd`, `typescript-best-practices`, `unslop` |
| Verification | `benchmark-checklist`, `create-verification-skill`, `maintain-verification-skill`, `create-formal-verification-skill`, `maintain-formal-verification-skill` |
| Communication | `in-your-own-words`, `ketchup`, `ketchup-video`, `no-comments`, `no-prose`, `reflect`, `show-me-your-work`, `technical-writing` |
| Automation | `automate-me`, `make-bot-ui` |

The `principle-*` skills cover these engineering practices.

- Design and scope — `principle-attack-the-premise`, `principle-boundary-discipline`, `principle-exhaust-the-design-space`, `principle-experience-first`, `principle-foundational-thinking`, `principle-model-the-domain`, `principle-redesign-from-first-principles`, `principle-subtract-before-you-add`
- Execution — `principle-build-the-lever`, `principle-encode-lessons-in-structure`, `principle-guard-the-context-window`, `principle-laziness-protocol`, `principle-never-block-on-the-human`, `principle-outcome-oriented-execution`, `principle-sequence-verifiable-units`
- Quality — `principle-explain-the-number`, `principle-fix-root-causes`, `principle-make-operations-idempotent`, `principle-migrate-callers-then-delete-legacy-apis`, `principle-minimize-reader-load`, `principle-prove-it-works`, `principle-separate-before-serializing-shared-state`, `principle-test-behavior-not-implementation`, `principle-type-system-discipline`

</details>

<details>
<summary>Matt Pocock’s skills</summary>

Use the `$mattpocock-skills:` prefix. [Upstream plugin manifest](https://github.com/mattpocock/skills/blob/main/.claude-plugin/plugin.json)

| Area | Skills |
| --- | --- |
| Setup and guidance | `ask-matt`, `setup-matt-pocock-skills`, `wayfinder`, `wizard` |
| Discovery and planning | `grill-me`, `grill-with-docs`, `grilling`, `research`, `to-questionnaire`, `to-spec`, `to-tickets`, `triage` |
| Design | `codebase-design`, `domain-modeling`, `improve-codebase-architecture`, `prototype` |
| Implementation and review | `code-review`, `diagnosing-bugs`, `implement`, `implement-spec`, `pr`, `tdd` |
| Communication and learning | `handoff`, `retro`, `teach`, `wait-what`, `writing-for-agents` |

</details>
