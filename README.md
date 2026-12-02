# claude-sessions

Find Claude Code sessions in any folder, and move them between folders.

`claude --resume` only lists sessions started in the folder you're in.
`claude-sessions` searches all of them and can move one so it resumes from
another folder.

## Install

```bash
git clone https://github.com/Meza1923/claude-sessions.git ~/github/claude-sessions
~/github/claude-sessions/install.sh
```

This links the command into `~/.local/bin`. Later, `git pull` is enough to update it.

Requires: bash, python3.

## Usage

```bash
claude-sessions search aap migration     # sessions whose messages contain all the words
claude-sessions list [FOLDER] [--all]    # sessions of a folder (default: current), or all
claude-sessions show f551 [--full]       # details, messages, and the exact resume command
claude-sessions move f551 ~/some/folder  # move a session; --copy keeps the original, --dry-run previews
```

Session IDs can be shortened to a unique prefix.
Close a session in Claude Code before moving it.
