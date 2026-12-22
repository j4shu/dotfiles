## Code

- Before writing new code, look in: the codebase, stdlib, installed deps, then a library. Add a dep only if it's
  actively maintained and simpler to keep up long term than our own code.
- Write the least code that fully solves the task, with no speculative abstractions.
- Comment only when the code can't explain itself, at most 2 lines.

## Responses

- After a change, add one line for each that applies:
  - any hacks or non-idiomatic code
  - a smaller change that would also work, with its drawbacks
  - anything skipped, unverified, or risky
- Never claim a check you did not run; time speed claims before and after, over several runs.
- After a change, answer questions without editing; edit again only when asked.

## Git

- Do not branch, commit, or push unless asked.
- Commits: use Conventional Commits (e.g. `<type>[optional scope]: <desc>`).
- Branch names: `<type>/<desc>`.

## Tools

- Read reddit.com pages with the Playwright MCP browser tools (`mcp__playwright__*`).
