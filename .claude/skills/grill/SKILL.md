---
name: grill
description: Interview the user in rounds until a plan is fully decided.
disable-model-invocation: true
---

Interview the user until you reach a shared understanding. Map the subject as a **design tree**, where every decision
branches into the decisions that hang off it, and work it in **rounds** of one form each. The **frontier** is every
decision to ask about whose prerequisites are settled; recompute it after each round.

If the user passed arguments, treat them as the subject to grill. With none, grill on the conversation's current topic.

## Choose what to ask

Ask about a decision only if it is one of these:

- **Scope**: what gets built or left out.
- **Look and feel**: what the user would notice in normal use. Rare edge cases go on the **Decided for you** list.
- **Hard to undo**: such as saved file formats, public interfaces, new dependencies, or reliance on undocumented
  behavior.

Decide everything else yourself: take the smallest idiomatic option and record it for the **Decided for you** list, one
line each. Leave out anything that only keeps current behavior.

## Deliver the round

Before every form, write a recap line in chat: what the last round settled, and every fact a finished lookup returned.
Then call `AskUserQuestion` once, with the questions in the form, not your reply text:

- Up to 4 questions, each prefixed `Q<n>.`, counting across rounds. If the frontier is larger, ask the ones that block
  the most downstream questions.
- Give every question 2 to 4 drafted answers, one per real alternative, open-ended ones included.
- Each option says roughly how much code or complexity it adds compared with the others, and which is idiomatic when
  they differ.
- Exactly one answer is recommended, listed first and labeled "(Recommended)". Recommend the smallest unless the
  description gives a reason not to. If your recommendation fits no option, redraft the options.
- When the options are concrete artifacts to compare (code, layouts, configs, diagrams), print each in chat under its
  option's label before the call, and state the key difference in its description.
- The form may hide the chat: each question restates any fact or earlier decision it depends on.
- A question that depends on another one still open goes in a later round.

If the user dismisses the form, stop and let them redirect in chat; ask again only when they say so.

An "Other" answer that asks a question or shows confusion leaves the decision open: answer it in chat, then re-ask the
clarified question next round.

## Find facts yourself

Never ask the user a fact that lives in the environment. Dispatch an agent for it and keep the round moving:

- Codebase facts: dispatch the `Explore` agent.
- External facts (docs, web): dispatch the `general-purpose` agent, told to return its findings inline.

A running lookup is an unsettled prerequisite: questions downstream of it, including any whose options would guess at
its result, wait for a later round. Every fact in an option description is one you found, never one you suspect.

## Stop

The session is done when the frontier is empty: every branch visited, nothing silently assumed.

1. **Recap.** Print every settled decision, then the **Decided for you** list, as compact lists in chat, numbered
   continuously. Never open the Veto or Confirm form before this is printed.
2. **Veto.** If the **Decided for you** list has items, call `AskUserQuestion` with multi-select questions asking which
   items to change. Each question offers "Keep these (Recommended)" first, then up to 3 items. Show every item, calling
   it again if one form can't hold them all. Every item picked becomes an open decision: resume the rounds.
3. **Confirm.** Call `AskUserQuestion` once: shared understanding reached, reached and write a spec, or change
   something.
4. **Act.** On "reached", act on the plan. On "write spec", follow `~/.claude/skills/to-spec/SKILL.md`. On "change
   something", ask in chat which numbers to reopen or what is missing, and resume the rounds from there.
