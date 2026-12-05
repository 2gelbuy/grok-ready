# grok-ready

[![weekly scan](https://github.com/2gelbuy/grok-ready/actions/workflows/scan.yml/badge.svg)](https://github.com/2gelbuy/grok-ready/actions/workflows/scan.yml)

Do the most-starred agent skill repos install in [Grok Build](https://github.com/xai-org/grok-build) with one command?

Every week a GitHub Action runs `grok plugin install <repo> --trust` on each repo below in a clean Grok Build, then checks with `grok inspect` that every `SKILL.md` was picked up with its own description. The check is [grok-skills-check](https://github.com/2gelbuy/grok-skills-check): no model calls, no account, no cost.

**Last scan {{DATE}}, Grok Build {{GROK}}: {{PASS}} of {{TOTAL}} repos install cleanly, {{SUBDIR}} only from a subfolder, {{BROKEN}} do not.**

{{TABLE}}

Click a status to see the full log.

Marketplaces with many plugins are not scored, since you install their plugins one at a time (`grok plugin install <repo>#<plugin-folder>`): {{MARKETS}}.

## What the statuses mean

- **✅ installs**: `grok plugin install` works and Grok finds every skill with its own description.
- **⚠️ some skills missing**: it installs, but some skills are not discovered, have no `description` (Grok then quietly uses body text), or share a name with another skill.
- **↪️ installs from subfolder only**: the repo has a `.claude-plugin/marketplace.json` with one plugin in a subfolder. Claude Code follows it; `grok plugin install <repo>` does not, but `grok plugin install <repo>#<subfolder>` works.
- **❌ installs, no skills found**: the install succeeds but Grok finds none of the skills. Usually a single `SKILL.md` at the repo root.
- **❌ does not install**: Grok answers `no plugins found`. Usually the skills sit in `<name>/SKILL.md` instead of `skills/<name>/SKILL.md`, with no plugin manifest.

These repos may still work in Grok Build if you copy the skill folders into `~/.grok/skills` by hand. The table is only about the one-command install.

## Fixing your repo

For both ❌ cases, one file is enough. Add `.claude-plugin/plugin.json` that points at your skill folders:

```json
{
  "name": "your-repo",
  "skills": ["./my-skill", "./other-skill"]
}
```

Use `["./"]` if `SKILL.md` sits at the repo root. Claude Code reads the same file, so `claude plugin validate .` passes too.

To keep it fixed, add the check to your CI:

```yaml
- uses: actions/checkout@v4
- uses: 2gelbuy/grok-skills-check@v1.2.0
```

## How the list is chosen

Public, non-archived repos tagged `agent-skills`, `claude-skills`, `claude-code-skills` or `agentskills` that contain at least one `SKILL.md`, by stars, plus a few popular untagged skill repos. Awesome lists and apps that only ship a skill on the side are left out. Want a repo added or removed? Edit [repos.txt](repos.txt) in a pull request.

## Run it yourself

Needs the Grok CLI (`curl -fsSL https://x.ai/cli/install.sh | bash`), `gh`, Python 3 and a clone of grok-skills-check in `.check/`:

```bash
git clone --depth 1 --branch v1.2.0 https://github.com/2gelbuy/grok-skills-check .check
./stars.sh && ./scan.sh && ./render.py
```

Not affiliated with xAI. MIT license.
