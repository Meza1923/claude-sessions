# claude-toolkit

My personal Claude Code skills and helper commands, shared across machines.

## Install on a machine

```bash
git clone <this-repo-url> ~/claude-toolkit
~/claude-toolkit/install.sh
```

`install.sh` symlinks each `skills/<name>/` into `~/.claude/skills/` and each
executable inside it into `~/.local/bin/`. Re-run it after `git pull` if a new
skill was added; edits to existing files apply immediately (they're links).

Requires: git, bash, python3.

## Skills

| Skill | Command | What it does |
|---|---|---|
| `claude-sessions` | `claude-sessions search\|list\|show\|move` | Find past sessions by keyword and move them to another folder so `claude --resume` sees them. |

## Adding a skill

Create `skills/<name>/SKILL.md` (frontmatter `name` + `description`), put any
script next to it with `chmod +x`, run `./install.sh`, commit.
