# claude-config

Claude Code custom commands, synced across machines via GitHub.

## New machine setup

```bash
git clone https://github.com/angelvelazquez/claude-config.git ~/Projects/claude-config
cd ~/Projects/claude-config
bash setup.sh
```

## Adding a new command

1. Create `commands/your-command.md`
2. `git add . && git commit -m "add /your-command" && git push`
3. On other machines: `git pull` (symlink picks it up automatically)

## Commands

| Command | Description |
|---|---|
| `/sharpen` | Rewrites a rough prompt into a precise, actionable one before executing |
