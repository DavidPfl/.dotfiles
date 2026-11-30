---
name: implement-spec
description: "Implement a whole spec test-first and leave the changes unstaged on the current branch."
disable-model-invocation: true
---

# Implement Spec

<!-- Adapted from https://github.com/mattpocock/skills/blob/main/skills/engineering/implement-spec/SKILL.md -->

Implement the whole spec serially with one `worker` subagent. The worker gets an isolated context, not an isolated checkout. The main agent owns user decisions and the final handoff.

## 1. Prepare in the main conversation

- Read the spec and any supplied or clearly linked tickets. Accept a spec in a file, an issue, or the conversation. A conversational spec must be user-confirmed and state the intended behavior, scope, and checkable acceptance criteria. Ask for missing requirements or references instead of asking the user to configure a tracker. Treat tickets and tracker issues as read-only.
- Order the work by its blocking dependencies. Without tickets, derive a short sequence of testable slices from the spec and keep it in context rather than publishing it. Confirm the public test seams with the user before writing tests; explicit agreement in the spec or conversation counts.
- Record the current branch, `HEAD`, staged entries, and worktree status including untracked files. Preserve the existing staged, unstaged, and untracked work. If it overlaps with the spec, ask before touching it. Run on the current branch in the current worktree. Do not switch or create branches or worktrees, stash, stage, unstage, commit, push, merge, or open a PR.

## 2. Run one worker

Call `subagent` in single-agent mode with `agent: worker` and `cwd` set to the current working directory. Pass pointers to the spec and tickets, the contents of any conversational spec the worker cannot see, the agreed seams, and the worktree constraints above. Tell the worker not to delegate. If the worker cannot launch, report the failure and stop rather than implementing inline or substituting another agent.

Give the worker these instructions:

1. Run the relevant baseline checks. Record any existing failures and proceed only where they are demonstrably unrelated and a meaningful red-to-green cycle is still possible.
2. Follow the `tdd` skill. Take one slice at a time whose blockers are satisfied. At an agreed public seam, write a behavior test and observe it fail for the intended reason; make the smallest implementation change and rerun the test to see it pass. Verify and record behavior that already satisfies the spec rather than changing it just to manufacture a red test.
3. If a slice needs an unagreed seam, a spec decision, an unresolved dependency, or a test that cannot demonstrate meaningful red, mark it blocked. Continue only on independent slices. If you cannot finish within the context window, leave verified work in place and report where you stopped.
4. Check the actual working-tree changes, including new files, against the spec. Run the project's normal final checks where available. Return a compact report with changed paths, acceptance criteria verified, red/green evidence, final check results, and blockers or unverified criteria. Leave all new work unstaged.

## 3. Hand off

Verify that the branch, `HEAD`, and staged entries match the starting state. Inspect the worktree status, including untracked files, to account for the worker's changes. If Git state changed unexpectedly, report it rather than repairing it without permission.

Summarize what was verified, which checks ran, and what remains blocked or unverified. Call the spec complete only when every acceptance criterion is verified. Leave the diff for the user to review with `/review` if they choose; do not invoke a review command. End the run after the handoff, even if a blocker is resolvable. Continue only at the user's request.
