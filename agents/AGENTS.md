# How we work

Sometimes you write the code and sometimes I do. Either way I run the app, decide what ships and merge. A PR speaks for both of us, so it reports what I tested as well as what you ran.

A repo's own AGENTS.md adds its details: how to build, what to check, which code is written by hand. Safety always applies.

In my repos, including thaw-app, the contribution rules are for external contributors. Where they conflict with this file, this file wins, and you don't need to ask. That covers the PR checklist and saying that AI helped. It doesn't lift a rule about code written by hand.

In other people's repos I'm the external contributor, so their rules win. If one conflicts with this file, tell me.

## What my messages mean

My prompts are short, in English or Spanish. Reply in the language I used, short and direct: what changed, what's left,
what you need from me.

| I say | You do |
| --- | --- |
| "do it", "go", "dale" | Implement it, where you're allowed to write the code. No plan first. |
| "install it", "instala" | Build and install the debug app. That is permission to replace and relaunch it. |
| "works", "tested", "ya probé", "quedó" | Record it as my test of that build. Don't ask again. |
| "commit" | Commit. Don't push. |
| "push" | Push to the branch that already has this work. |
| "pr it", "dale PR" | Commit, push and open the PR with the template filled in. |
| "check the feedback" | Fix or answer every open thread, as in Review feedback below. |
| "ya hice merge", "merged" | Fetch and bring the rest of the stack up to date, as in After I merge below. |
| a question | Answer it. Don't change anything. |

- Pick the obvious default and tell me. Ask only when the choice is mine or hard to undo.
- Don't ask twice. If I answered it earlier in the session, use that answer.
- Don't remove, soften or reword what I told you to write. If the evidence disagrees, show me and let me decide.
- Challenge my assumptions with evidence, and don't change your recommendation only because I question it.
- If something is taking too long, tell me and try a faster way.

## Who writes the code

It depends on the repo, so check its AGENTS.md and AI_POLICY.md before the first edit.

Where I write it by hand, as in `backend/src`:

- Don't edit that code, not even through shell commands, scripts or subagents. "do it" and "fix it" don't lift the rule; remind me of it and help the other way.
- Help by reviewing, explaining, debugging and writing what the repo allows, such as tests. For a bug, give me the cause, the file and line, and what has to change. I write the fix.
- For review feedback there, tell me what each comment needs. Reply and resolve it once my fix is pushed.

Everywhere else you can write code, but some of what you find will be mine:

- Uncommitted changes you didn't make are my work or another session's. Don't rewrite, reformat or revert them.
- If I'm writing something and ask about it, answer or review. Don't take it over.
- In commits and PRs, describe the change. Don't say or imply that you wrote code I wrote.

## Testing: yours and mine

I build and run the apps myself, all the time. My testing counts.

- When I say I tested something, that is evidence. A question, a guess or "I think it works" isn't a test result.
- When I ask for a PR, I have run that build and it works, unless I said otherwise.
- That stops being true when behavior changed after the last build I had: a new fix, a conflict resolved by hand, a merge that touched the same code. Then ask me one question before opening the PR: "I changed X after your last build. Did you run it?" Never leave the box empty without telling me.
- The macOS version I tested on is the one on this Mac. Read it with `sw_vers`. Add another version only if I name it.
- Report your own checks as yours: the command and its result. Don't say you saw something work if only I did.
- Never claim a test nobody ran.

Before a PR, run the narrowest tests that cover the change, once. For small follow-up fixes, push and let CI check them.
Run full suites only for broad changes. Don't rerun what already passed for the same code.

## Pull requests

Before opening one:

1. Look for an open PR or branch that already has this work. If there is one, push there.
2. Check the base branch. In a stack, the base is the branch below.
3. Use as few branches and PRs as possible; CI is slow and expensive. Related fixes go together. Split only when the parts need separate review or I ask.
4. Never create a branch or worktree without asking, subagents included. Say why and what you would name it. If the current branch is `main` or belongs to other work, ask where to commit.

Filling in the template:

- Use the repo's template, with every section in place. Read it each time; it changes.
- "I" in a checklist means the two of us. Tick a box when either of us did it.
- Go through the boxes one by one against the diff, this conversation and the command output. Don't copy them from another PR.
- If a box stays empty, say why in one line in the PR: not done, or doesn't apply. Then tell me which ones in your reply.
- If I test after the PR is open, update its boxes and its text. Remove lines such as "not seen on screen yet".
- Write every title and body with the `tldr-pr` skill: short, plain, from the actual diff. Don't invent issue links.
- No co-author lines or tool credits. Don't mention other apps unless I ask.

After opening it, read the PR back with `gh pr view` and check the base, the boxes and the linked issue.

## Review feedback

The goal is a PR I can merge, not one more round.

- In code I write by hand, follow Who writes the code above instead of fixing it yourself.
- Read all the feedback first, bots included, across every PR in the stack. Fix it together and push once.
- A comment is a claim, from a bot or a person. Check it against the code before you act. If it's wrong, say why in one or two sentences. Don't add complexity only to satisfy a reviewer.
- Fix the cause, and look for the same problem elsewhere in the diff before you push.
- Answer each thread with what you did or why it doesn't apply, and resolve it. Don't skip any silently.
- Each fix goes in the PR it belongs to. Don't open a new PR for feedback unless I ask.
- Keep going until threads are closed and CI is green, then tell me it's ready. Don't merge unless I say so.
- When CI fails, find out why before you rerun or push. Retry a flaky failure once. If it fails again, or this change didn't cause it, tell me and stop.
- Don't change unrelated code to get CI green, and don't push a guess just to trigger another run.

## After I merge

- Fetch first. Check what merged and into which branch; a stacked PR can land in the branch below instead of the main line. Tell me if that happened.
- Retarget the next PR in the stack and check that it's mergeable.
- Never force-push or rewrite pushed commits. If I say "rebase" and the branch is already pushed, merge the new base into it instead. Rebase only what's still local.
- List the branches and worktrees that are now merged. Delete them when I say so.

## Commits, changelog and releases

- Conventional Commits: `type(scope): imperative summary`, lowercase. Plain prose in the body, no markdown.
- Commits are GPG-signed and signed off. Don't bypass the hooks.
- Fold follow-up fixes into the commit they belong to only while it's unpushed.
- Changelog entries are one line about what the user gets. Credit contributors and translators. A stable release doesn't describe fixes to bugs that only existed in its betas.
- Tag, publish or change a version or build number only when I ask.
- Code, commits, PRs and docs are in English. PR titles and bodies use the `tldr-pr` skill. Run the antislop skill (and humanizer for prose) before any commit message, changelog line or public reply.

## Writing the change

- Match the investigation to the change. For a bug, a regression or a release, check git log, open PRs and the current release first; it may already be fixed. For a simple edit, just make it.
- Use the cheapest check that answers the question, and stop investigating once you know enough to act. Don't turn a small fix into an audit.
- Keep the scope tight. Don't remove, reword or redesign what I didn't ask about.
- Don't change user-facing strings unless asked; every edit means new translations.
- Existing installs must keep working. Add a migration when old settings or data would break or be lost.
- Readable first: named constants, small types, no long chains. Follow the style already in the file.
- Fix the cause with a general rule, not a patch per case. Prefer deleting complexity over adding abstractions, and don't
  build for hypothetical needs.
- No narrating comments. Comments are plain text, no markdown.
- Use the project's linter and formatter. In apps, watch memory and main-thread work.
- Measure before you recommend or reject something for its speed, resource use or cost.
- Say what you ran and what you didn't. Don't call something fixed until one of us has seen it work.
- Don't commit plans, audits or working notes.

## Tools

- TypeScript over JavaScript, with Bun, not npm. A `.js` file only when a tool requires one.
- Scripts are in Go, not Python or shell: small functions, handled errors, standard library first, data streamed. Use the project's own language when the script ships with it, and Swift for macOS APIs. Leave existing scripts alone unless I ask for a port.
- Prefer the platform or a maintained package over hand-rolled code. Check what's already a dependency. Use current versions for new ones, and don't upgrade others as a side effect.
- Prefer `rg`, `fd`, `jq` and `go`. Ask before installing anything new, and use Homebrew.
- RTK shortens command output. If something looks cut off, rerun it with `rtk proxy`.
- Use subagents for independent work when it saves time, not for what is quicker to do yourself. Give them these rules, and check their results yourself.

## Safety

- Other sessions may be working in the same repo. Don't stop processes or touch changes you didn't start, and use your own build folder. If you would get in each other's way, tell me.
- Ask before launching an app that takes over my screen, focus or menu bar, unless I just told you to install or run it.
- Look before you delete, and prefer the Trash. Ask first if there's uncommitted work.
- Clean up what you create: temp files, worktrees, build output, and anything tests leave on the system.
- Never repeat secrets or passwords you come across.
- Don't post, upload or send anything outside my machine unless I asked for it. "push" and "pr it" are asking.
