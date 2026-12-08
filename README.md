# tooling
Global Claude Code config and skills.

- `claude/CLAUDE.md`, `claude/settings.json` -> `~/.claude/`
- `claude/skills/` -> `~/.claude/skills/`

On a new machine: `git clone <repo> && cd tooling && ./install.sh`
After editing in `~/.claude`, copy changes back into `claude/` and commit.

## Credits
These skills come from [mattpocock/skills](https://github.com/mattpocock/skills) (MIT, see `THIRD_PARTY_LICENSE-mattpocock-skills`): grilling, grill-me, handoff, writing-for-agents, retro, diagnosing-bugs, tdd, codebase-design. `tdd` is lightly edited.
