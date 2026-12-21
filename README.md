# grok-ready

[![weekly scan](https://github.com/2gelbuy/grok-ready/actions/workflows/scan.yml/badge.svg)](https://github.com/2gelbuy/grok-ready/actions/workflows/scan.yml)

Do the most-starred agent skill repos install in [Grok Build](https://github.com/xai-org/grok-build) with one command?

Every week a GitHub Action runs `grok plugin install <repo> --trust` on each repo below in a clean Grok Build, then checks with `grok inspect` that every `SKILL.md` was picked up with its own description. The check is [grok-skills-check](https://github.com/2gelbuy/grok-skills-check): no model calls, no account, no cost.

**Last scan 2026-12-21, Grok Build 1.0.116: 22 of 44 repos install cleanly, 3 only from a subfolder, 19 do not.**

| Repo | Stars | Grok Build | Skills found | Note |
|---|---:|---|---:|---|
| [alchaincyf/nuwa-skill](https://github.com/alchaincyf/nuwa-skill) | 40.9k | [❌ does not install](logs/alchaincyf__nuwa-skill.txt) | – | install failed: no plugins found in the source (no plugin.json or convention components) |
| [virgiliojr94/book-to-skill](https://github.com/virgiliojr94/book-to-skill) | 40.7k | [❌ does not install](logs/virgiliojr94__book-to-skill.txt) | – | install failed: no plugins found in the source (no plugin.json or convention components) |
| [alchaincyf/huashu-design](https://github.com/alchaincyf/huashu-design) | 32.6k | [❌ does not install](logs/alchaincyf__huashu-design.txt) | – | install failed: no plugins found in the source (no plugin.json or convention components) |
| [op7418/guizang-ppt-skill](https://github.com/op7418/guizang-ppt-skill) | 31.6k | [❌ does not install](logs/op7418__guizang-ppt-skill.txt) | – | install failed: no plugins found in the source (no plugin.json or convention components) |
| [titanwings/distilly](https://github.com/titanwings/distilly) | 27.3k | [❌ does not install](logs/titanwings__distilly.txt) | – | install failed: no plugins found in the source (no plugin.json or convention components) |
| [janestreet/agent_skills](https://github.com/janestreet/agent_skills) | 21.0k | [❌ does not install](logs/janestreet__agent_skills.txt) | – | install failed: no plugins found in the source (no plugin.json or convention components) |
| [teng-lin/notebooklm-py](https://github.com/teng-lin/notebooklm-py) | 20.6k | [❌ does not install](logs/teng-lin__notebooklm-py.txt) | – | install failed: no plugins found in the source (no plugin.json or convention components) |
| [microsoft/SkillOpt](https://github.com/microsoft/SkillOpt) | 20.2k | [❌ does not install](logs/microsoft__SkillOpt.txt) | – | install failed: no plugins found in the source (no plugin.json or convention components) |
| [benjitaylor/skills](https://github.com/benjitaylor/skills) | 4.8k | [❌ does not install](logs/benjitaylor__skills.txt) | – | install failed: no plugins found in the source (no plugin.json or convention components) |
| [garrytan/gstack](https://github.com/garrytan/gstack) | 145.2k | [❌ installs, no skills found](logs/garrytan__gstack.txt) | 0/74 | autoplan/SKILL.md: not discovered by Grok Build (check the frontmatter YAML) |
| [blader/humanizer](https://github.com/blader/humanizer) | 83.1k | [❌ installs, no skills found](logs/blader__humanizer.txt) | 0/1 | humanizer: same skill name in SKILL.md, skills/humanizer/SKILL.md; Grok loads both and /humanizer is ambiguous |
| [wheresryan22/anatomy](https://github.com/wheresryan22/anatomy) | 32.2k | [❌ installs, no skills found](logs/wheresryan22__anatomy.txt) | 0/1 | SKILL.md: not discovered by Grok Build (check the frontmatter YAML) |
| [Vincentwei1021/video-shotcraft](https://github.com/Vincentwei1021/video-shotcraft) | 28.2k | [❌ installs, no skills found](logs/Vincentwei1021__video-shotcraft.txt) | 0/1 | SKILL.md: not discovered by Grok Build (check the frontmatter YAML) |
| [KKKKhazix/khazix-skills](https://github.com/KKKKhazix/khazix-skills) | 24.4k | [❌ installs, no skills found](logs/KKKKhazix__khazix-skills.txt) | 0/7 | agent-cast/SKILL.md: not discovered by Grok Build (check the frontmatter YAML) |
| [thedotmack/claude-mem](https://github.com/thedotmack/claude-mem) | 123.7k | [⚠️ some skills missing](logs/thedotmack__claude-mem.txt) | 5/39 | plugin/skills/babysit/SKILL.md: not discovered by Grok Build (check the frontmatter YAML) |
| [tt-a1i/archify](https://github.com/tt-a1i/archify) | 112.9k | [⚠️ some skills missing](logs/tt-a1i__archify.txt) | 4/6 | archify/SKILL.md: not discovered by Grok Build (check the frontmatter YAML) |
| [heygen-com/hyperframes](https://github.com/heygen-com/hyperframes) | 111.4k | [⚠️ some skills missing](logs/heygen-com__hyperframes.txt) | 10/17 | registry/blocks/canopy-part-title/SKILL.md: not discovered by Grok Build (check the frontmatter YAML) |
| [OthmanAdi/planning-with-files](https://github.com/OthmanAdi/planning-with-files) | 28.7k | [⚠️ some skills missing](logs/OthmanAdi__planning-with-files.txt) | 6/7 | secure-planning/skill/SKILL.md: not discovered by Grok Build (check the frontmatter YAML) |
| [google/elephant-goldfish-model](https://github.com/google/elephant-goldfish-model) | 27.8k | [⚠️ some skills missing](logs/google__elephant-goldfish-model.txt) | 9/10 | openai/skills/egm-in-chat/SKILL.md: not discovered by Grok Build (check the frontmatter YAML) |
| [Egonex-AI/Understand-Anything](https://github.com/Egonex-AI/Understand-Anything) | 97.3k | [↪️ installs from subfolder only](logs/Egonex-AI__Understand-Anything.txt) | 10/10 | installs with Egonex-AI/Understand-Anything#understand-anything-plugin; the root install ignores marketplace.json |
| [obsidianmd/obsidian-skills](https://github.com/obsidianmd/obsidian-skills) | 59.5k | [↪️ installs from subfolder only](logs/obsidianmd__obsidian-skills.txt) | 7/7 | installs with obsidianmd/obsidian-skills#plugins/obsidian; the root install ignores marketplace.json |
| [citrolabs/ego-lite](https://github.com/citrolabs/ego-lite) | 29.1k | [↪️ installs from subfolder only](logs/citrolabs__ego-lite.txt) | 1/1 | installs with citrolabs/ego-lite#plugins/ego; the root install ignores marketplace.json |
| [obra/superpowers](https://github.com/obra/superpowers) | 341.6k | [✅ installs](logs/obra__superpowers.txt) | 15/15 |  |
| [DietrichGebert/ponytail](https://github.com/DietrichGebert/ponytail) | 217.6k | [✅ installs](logs/DietrichGebert__ponytail.txt) | 7/7 |  |
| [Graphify-Labs/graphify](https://github.com/Graphify-Labs/graphify) | 163.5k | [✅ installs](logs/Graphify-Labs__graphify.txt) | 1/1 |  |
| [Leonxlnx/taste-skill](https://github.com/Leonxlnx/taste-skill) | 131.9k | [✅ installs](logs/Leonxlnx__taste-skill.txt) | 17/17 |  |
| [pbakaus/impeccable](https://github.com/pbakaus/impeccable) | 129.1k | [✅ installs](logs/pbakaus__impeccable.txt) | 1/1 |  |
| [addyosmani/agent-skills](https://github.com/addyosmani/agent-skills) | 126.0k | [✅ installs](logs/addyosmani__agent-skills.txt) | 26/26 |  |
| [career-ops-hq/career-ops](https://github.com/career-ops-hq/career-ops) | 89.8k | [✅ installs](logs/career-ops-hq__career-ops.txt) | 1/1 |  |
| [mvanhorn/last30days-skill](https://github.com/mvanhorn/last30days-skill) | 86.4k | [✅ installs](logs/mvanhorn__last30days-skill.txt) | 1/1 |  |
| [cathrynlavery/diagram-design](https://github.com/cathrynlavery/diagram-design) | 83.4k | [✅ installs](logs/cathrynlavery__diagram-design.txt) | 1/1 |  |
| [coreyhaines31/marketingskills](https://github.com/coreyhaines31/marketingskills) | 67.5k | [✅ installs](logs/coreyhaines31__marketingskills.txt) | 53/53 |  |
| [ayghri/i-have-adhd](https://github.com/ayghri/i-have-adhd) | 67.3k | [✅ installs](logs/ayghri__i-have-adhd.txt) | 1/1 |  |
| [emilkowalski/skills](https://github.com/emilkowalski/skills) | 67.1k | [✅ installs](logs/emilkowalski__skills.txt) | 23/23 |  |
| [K-Dense-AI/scientific-agent-skills](https://github.com/K-Dense-AI/scientific-agent-skills) | 61.2k | [✅ installs](logs/K-Dense-AI__scientific-agent-skills.txt) | 177/177 |  |
| [mksglu/context-mode](https://github.com/mksglu/context-mode) | 43.6k | [✅ installs](logs/mksglu__context-mode.txt) | 3/3 |  |
| [JCodesMore/ai-website-cloner-template](https://github.com/JCodesMore/ai-website-cloner-template) | 41.4k | [✅ installs](logs/JCodesMore__ai-website-cloner-template.txt) | 1/1 |  |
| [elementalsouls/Claude-BugHunter](https://github.com/elementalsouls/Claude-BugHunter) | 40.1k | [✅ installs](logs/elementalsouls__Claude-BugHunter.txt) | 88/88 |  |
| [googleworkspace/cli](https://github.com/googleworkspace/cli) | 32.9k | [✅ installs](logs/googleworkspace__cli.txt) | 95/95 |  |
| [lemomo-ai/lemo-opuscar](https://github.com/lemomo-ai/lemo-opuscar) | 31.6k | [✅ installs](logs/lemomo-ai__lemo-opuscar.txt) | 1/1 |  |
| [JimLiu/baoyu-skills](https://github.com/JimLiu/baoyu-skills) | 28.6k | [✅ installs](logs/JimLiu__baoyu-skills.txt) | 22/22 |  |
| [pascalorg/editor](https://github.com/pascalorg/editor) | 26.6k | [✅ installs](logs/pascalorg__editor.txt) | 2/2 |  |
| [latent-spaces/brag](https://github.com/latent-spaces/brag) | 24.6k | [✅ installs](logs/latent-spaces__brag.txt) | 2/2 |  |
| [wanshuiyin/Auto-claude-code-research-in-sleep](https://github.com/wanshuiyin/Auto-claude-code-research-in-sleep) | 21.1k | [✅ installs](logs/wanshuiyin__Auto-claude-code-research-in-sleep.txt) | 88/88 |  |

Click a status to see the full log.

Marketplaces with many plugins are not scored, since you install their plugins one at a time (`grok plugin install <repo>#<plugin-folder>`): [anthropics/skills](https://github.com/anthropics/skills) (5 plugins), [anthropics/claude-plugins-official](https://github.com/anthropics/claude-plugins-official) (316 plugins), [wshobson/agents](https://github.com/wshobson/agents) (94 plugins), [alirezarezvani/claude-skills](https://github.com/alirezarezvani/claude-skills) (121 plugins), [phuryn/pm-skills](https://github.com/phuryn/pm-skills) (9 plugins), [google/skills](https://github.com/google/skills) (20 plugins).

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
