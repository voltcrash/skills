# skills

The agent skills I use every day, cleaned up so anyone can use them. They work
in Claude Code and Codex. Some use [T3 Code](https://github.com/pingdotgg/t3code)
features when they are available and fall back to native tools when they are
not.

## Skills

| Skill | Say | What it does |
|---|---|---|
| `full-send` | "full send" | Takes a change to a merged PR with nobody watching: proves it, files it, babysits it, merges it. |
| `full-stop` | "full stop" | Same as `full-send`, but stops when the PR is ready for you to merge. |
| `council` | "council" | Gets review from three models from different providers, and loops until they agree. |
| `review-loop` | "review loop" | Reviews a change with GPT Sol or Claude Opus in a loop until both agents agree. |
| `file-pr` | "file a PR" | Files a short PR that leads with the problem, not an inventory of changes. |
| `takeover` | "take over" | Finishes someone else's PR, branch, or agent thread, and keeps their credit. |
| `babysit-pr` | "babysit" | Watches a PR through CI and review bots, and fixes the real findings. |
| `modernize` | "modernize" | Rebases an old PR and decides if it should still exist. |
| `catch-up` | "catch up" | Gets you back into an old thread: drops and cleans up obsolete work, or modernizes it and summarizes where it stands. |
| `leaving-pr-comments` | (automatic) | Formats comments that an agent posts on your behalf. |

Some skills call others. Install the ones they need too:

- `full-send` and `full-stop` use `babysit-pr`.
- `takeover` uses `modernize`, `file-pr`, `babysit-pr`, and `leaving-pr-comments`.
- `file-pr`, `babysit-pr`, `modernize`, and `catch-up` use `leaving-pr-comments`.

## Install

```bash
git clone https://github.com/voltcrash/skills.git
./skills/install.sh
```

This copies the skills to `~/.agents/skills`, which Codex reads directly, and
links each one into Claude Code and Antigravity. It never replaces a skill
folder you already have in those two; it skips it and tells you.

To update, run `git -C skills pull`, then `./skills/install.sh` again. Updating
overwrites any edits you made in `~/.agents/skills`.

If you copied these skills into `~/.codex/skills` before, delete those copies so
Codex does not list them twice.

Prefer not to clone? With Node installed, this does much the same:

```bash
npx skills add voltcrash/skills -g
```

## Requirements

- An authenticated [GitHub CLI](https://cli.github.com) (`gh`).
- `python3` for `babysit-pr`'s `pr-wait` script.
- `council` and `review-loop` need subagents on other providers' models. T3 Code
  does this with `delegate_task`. Otherwise you need a harness that can run
  those models.

## Make them yours

These are starting points. Put personal settings, like which models sit on your
council, in your `CLAUDE.md` or `AGENTS.md`, so you can update the skills
without losing them. To change a skill itself, fork this repo and install from
your fork.

## License

[MIT](LICENSE)
