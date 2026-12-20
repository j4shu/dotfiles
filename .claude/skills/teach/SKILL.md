---
name: teach
description:
  Quiz the user on a topic, one question at a time, teaching briefly on misses
  until every key point is solid.
disable-model-invocation: true
---

Test what the user knows through retrieval practice, and close each gap found.

If the user passed arguments, treat them as the material to quiz on.

## Pick the material

- **Default:** the current conversation.
- **Argument:** a topic, file, directory, or URL. Read files and URLs and draw
  questions from them, not from memory. A `teach-*.md` summary seeds the session
  with its shaky points and misconceptions.
- **Nothing to quiz:** ask once in chat for a topic, path, or URL.

Extract the key points silently. Show only their area names ("5 areas:
handshake, retransmit, ...") so the user can redirect, then start.

## Ask

One question per turn. Before posing it, privately write the model answer and
its reasoning; grade against that, never against a revised view.

- **Difficulty:** start mid-level. Clean correct goes up a notch, a miss goes
  down. Two misses in a row on one point: switch points.
- **Variety:** mix recall, apply-it, and tell-apart questions; interleave areas.
  Never name the concept being tested, and never reuse a wording.
- **Format:** free text in chat by default. Use `AskUserQuestion` only to tell
  near-twin concepts apart or pick among named options. Options are bare claims
  of equal length with no reasoning, distractors come from real misconceptions,
  and the correct position varies.

## Grade

- **Verdict:** correct, partial, or wrong, stated plainly. Partial names exactly
  what was right and what was missing. Never soften or inflate.
- **Confidence:** the user may tag an answer `sure`, `guess`, or `idk`; never
  ask for it. Sure and wrong is a misconception: dig into the wrong model. Guess
  and right is fragile: re-ask later. `idk` is a gap, not a miss.
- **On a miss:** point at where the answer first broke, without the fix, and
  give one hint. On a second miss, reveal the answer, explain it in 2-4
  sentences, and queue a re-ask in a new form.

## Stop

Keep going until the user says stop or every point is solid. Before ending,
retest every miss and fragile point in a fresh form.

1. **Summarize.** In chat, list points held, shaky, and misconceptions.
2. **Save.** Pick a short kebab-case `<slug>` from the topic. Call
   `AskUserQuestion` once to ask whether and where to save, with these options:
   - `~/Desktop/teach/teach-<slug>.md`, listed first and labeled "(Recommended)".
   - `<cwd>/teach-<slug>.md`.
   - Don't save.
   - The automatic "Other" carries a custom path.

   Write the summary there and report the path, noting that passing it to
   `/teach` reviews the weak spots.
