# Skills

Follow the standards below when creating or editing a skill.

## Index

| Skill      | Does                                                    |
| ---------- | ------------------------------------------------------- |
| `grill`    | Interviews you in rounds until a plan is fully decided. |
| `to-spec`  | Turns the conversation into a spec file.                |
| `handoff`  | Compacts the conversation into a doc for a fresh agent. |
| `research` | Researches a question against primary sources.          |
| `what`     | Re-explains the last reply in plain English.            |
| `teach`    | Quizzes you on a topic, teaching briefly on misses.     |

Typical chain: `grill` -> `to-spec`. `grill` can hand off to `to-spec` directly; the others run independently.

## Standards

- **Terse**: say each rule once, in the fewest words that keep it unambiguous.
- **Frontmatter**: the description starts with an imperative verb. User-only skills set `disable-model-invocation: true`
  and have no "Use when..." clause; only model-invocable skills get one.
- **Structure**: a linear skill has one intro sentence, then numbered steps that each open with a bold label
  (`1. **Save.** ...`). A looping skill, like `grill`, uses `##` sections instead.
- **Arguments**: every skill ends its steps with "If the user passed arguments, treat them as <X>."
- **Subagents**: write "Dispatch the `<type>` agent". Pass pointers (paths, ids) rather than copies, and tell agents
  that report back to return their findings inline.
- **Saving files**: recommend `~/Desktop/<folder>/<kind>-<slug>.md`, then offer `<cwd>/<kind>-<slug>.md`, asked for with
  the shared save block below.

## Skeleton

```markdown
---
name: <name>
description: <Verb> <what it does>.
disable-model-invocation: true
---

<One sentence stating the goal.>

1. **<Label>.** <step>
2. **Save.** Pick a short kebab-case `<slug>` from the <topic>. Before writing, call `AskUserQuestion` once to ask where
   to save, with these options:
   - `~/Desktop/<folder>/<kind>-<slug>.md`, listed first and labeled "(Recommended)".
   - `<cwd>/<kind>-<slug>.md`.
   - <other options>
   - The automatic "Other" carries a custom path.

   Write the file there and report the path.

If the user passed arguments, treat them as <X>.
```
