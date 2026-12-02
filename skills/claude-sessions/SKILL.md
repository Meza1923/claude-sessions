---
name: claude-sessions
description: Find, inspect and move Claude Code sessions between folders. Use when the user can't find an earlier chat/session, wants to search past sessions by topic, asks which folder a session belongs to, or wants a session moved so it can be resumed from another folder.
---

# claude-sessions

`claude --resume` only lists sessions started in the current folder. Use the
`claude-sessions` command (on PATH; also next to this file) to find them anywhere.

```bash
claude-sessions search WORD [WORD...]   # all words must appear in the user's messages
claude-sessions list [FOLDER] [--all]   # sessions of a folder, or every folder
claude-sessions show ID [--full]        # details, messages, and the exact resume command
claude-sessions move ID FOLDER [--copy] [--dry-run]
```

IDs can be shortened to a unique prefix (e.g. `f551`).

## How to help

1. Finding a session: run `search` with 1-3 distinctive keywords from what the user
   remembers; if nothing matches, try fewer words or `list --all`. Then `show` the best
   match and give the user its `Resume` line.
2. Moving a session: always run with `--dry-run` first and show the result, then ask
   the user to close that session in Claude Code before running the real move.
   Never move the session you are currently running in.
