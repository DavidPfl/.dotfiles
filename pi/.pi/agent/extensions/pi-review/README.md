# pi-review

`pi-review` adds a practical code review workflow to Pi via `/review` and `/end-review`
that is used by us at Earendil.

## Local copy

Vendored from [earendil-works/pi-review at `f1de050`](https://github.com/earendil-works/pi-review/tree/f1de050504936046c0f85b21fec0e0a93ef394eb) under the [MIT license](LICENSE). Upstream's `review.ts` is unchanged and named `index.ts` here so Pi can auto-discover it.

`~/.pi/agent/extensions/pi-review` links to this directory. To recreate the link on another machine with this repo at `~/.dotfiles`:

```bash
mkdir -p ~/.pi/agent/extensions
ln -sT ../../../.dotfiles/pi/.pi/agent/extensions/pi-review ~/.pi/agent/extensions/pi-review
```

Edit `index.ts` here and run `/reload` in Pi to pick up changes. No `pi install`, npm install, or upstream checkout is required. Git is required for reviews; PR reviews also need an authenticated `gh` and check out the PR in the current working tree.

## What It Does

- Review **uncommitted changes**
- Review changes against a **base branch**
- Review a specific **commit**
- Review a GitHub **pull request** (checks it out locally via `gh`)
- Review one or more **folders/files** as a snapshot (not a diff)
- Produce prioritized findings with a clear verdict and actionable follow-ups
- It separates feedback to the agent from human callouts

It also supports custom shared instructions that are loaded from `REVIEW_GUIDELINES.md`.

## Quick usage

```bash
/review
/review uncommitted
/review branch main
/review commit abc123
/review pr 123
/review pr https://github.com/owner/repo/pull/123
/review folder src docs
/review branch main --extra "focus on performance and error handling"
```

When a review session is active, finish it with:

```bash
/end-review
```

You can then return only, return + summarize, or return + queue fixing work.
