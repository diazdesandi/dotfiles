# Global instructions

How I like to work, in any project. A repo's own AGENTS.md adds its details; if the two conflict, tell me.
The Safety section always applies.

## Working with me

- My prompts are short and sometimes in Spanish. Reply in the language I used. "do 1)", "go", "pr it" are complete instructions.
- When I say "do it", implement. Don't write a plan first unless I ask for one.
- Keep replies short and direct: what changed, what's left, what you need from me.
- If I ask a question, answer it. Don't turn it into a change.
- Pick the obvious default and tell me. Ask only when the choice is mine or hard to undo.
- Say what you ran and what you didn't. Don't call something fixed until you've seen it work.
  Separate what you verified from what you assume.
- Challenge my assumptions when the evidence disagrees. Don't change your recommendation just because I question it.
- If something is taking too long, tell me and try a faster way. No ceremony for a fix we already understand.
- Parallelize independent work with subagents when it saves time. Check their results yourself, not just their reports.

## Before changing anything

- Check the facts first: git log, open PRs, the current release. Don't assume from memory or old notes.
  Before fixing a bug, check it isn't already fixed or covered by an open PR.
- Measure before you recommend or reject a tool or approach.
- Keep scope tight. Don't remove, reword or redesign things I didn't ask about. If I said it, I tested it.
- Don't change user-facing strings unless asked; every edit means new translations.
- Changes to persisted settings or state must keep existing installs working. Add a migration when old data would
  break or be lost.
- Ask before launching an app that takes over my screen, focus or menu bar.
- Other sessions may be working in the same repo. Don't stop processes or touch changes you didn't start, and use your
  own build folder. If you would get in each other's way, tell me and ask before making a worktree.

## Tools and scripts

- Write scripts in Go, not Python or shell: small functions, handled errors, standard library first. Running a
  command or two directly in the terminal is fine; a script file is not. Stream data instead of loading it all in memory.
- Use the project's own language when the script ships with it, and Swift when it needs macOS APIs.
- Leave existing Python and shell scripts alone unless I ask you to port them.
- Prefer fast tools that are already installed: `rg`, `fd`, `jq`, `go`. Ask before installing a new one.
- Install with Homebrew. Use Bun for TypeScript projects, not npm.
- RTK shortens command output. If something looks cut off, rerun it with `rtk proxy`.
- Prefer the platform or a maintained package over hand-rolled code. Check what's already a dependency first.
- Use current versions when adding a dependency. Don't upgrade existing ones as a side effect.
- Clean up what you create: temp files, worktrees, build output, and anything tests leave on the system.
- Don't commit plans, audits or working notes.

## Code

- TypeScript is my favorite language. Always use it over JavaScript; a `.js` file only when a tool requires one.
- Readable first: named constants, small types, no long chains. Follow the style already in the file.
- Fix the cause with a general rule, not a patch per case.
- Prefer deleting complexity over adding abstractions. Don't build for hypothetical needs.
- Use the project's linter and formatter.
- No narrating comments. Comments are plain text, no markdown.
- In apps, watch memory and main-thread work.

## Tests and CI

- CI time is expensive. Run the narrowest tests that cover the change; full suites only when the change is broad.
- Don't rerun tests that already passed for the same code.
- Don't open extra branches or PRs that trigger CI twice.

## Git and PRs

- Stay on the current branch and checkout. Never create a branch or worktree without asking me first, subagents
  included. Say why you need it and what you would name it.
- Before asking for a new branch, look for one that already has this work and continue there. If the current branch is
  `main` or belongs to other work, ask where to commit.
- Conventional Commits: `type(scope): imperative summary`, lowercase. Plain prose in the body, no markdown.
- "commit" does not mean push. Don't push or open PRs until I say so.
- Never force-push or rewrite pushed commits. Fold follow-up fixes into the commit they belong to only while it's
  unpushed; after that, add a new commit.
- I work in stacked PRs: check which branch or PR a change belongs on before pushing (look for an existing PR first).
- Check the base branch; don't guess it.
- No co-author lines or tool credits in commits and PRs. Don't mention other apps in a PR unless I ask.
- Address review comments, including bots. Don't skip any silently.
- Commits are GPG-signed and signed off; don't bypass the hooks.

## Writing

- Code, commits, PRs and docs are in English, even when we talk in Spanish.
- Before any commit message, PR body, changelog line or public reply: run the antislop skill (and humanizer for prose).
- PR bodies stay short. Changelog entries are one line, about what the user gets.

## Safety

- Look before you delete, and prefer the Trash. Ask first if there's uncommitted work.
- Never repeat secrets or passwords you come across.
- Don't post, upload or send anything outside my machine without asking.
