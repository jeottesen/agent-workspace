---
name: planned-clear
description: Use when a long-lived session should be cleared on purpose (context past about 300k tokens, a phase or task stop, or the owner asks), when reviving a session after such a clear, or when a session starts with no context and needs to tell a planned clear from an outage.
---

# Planned clear: hand over, clear, revive

A planned clear resets a session on purpose so its context stops growing. It is not an outage: everything is pushed first, so nothing is lost and no recovery is needed.
<!-- Why: long contexts, not agent start-ups, drove most of the cost in Nov-Dec 2026 (664k and 529k contexts in one project; ~4.9M cache-read tokens per 1 % of the week). A planned clear was once treated as an outage and cost a recovery. -->

## When

- Context past about 300k tokens (`get_session`, `context_usage.used_tokens`), at the next pushed point.
- A phase or task stop, before a long pause, or when the owner asks.
- Subagents aren't cleared: a new task gets a fresh agent (`supervising` skill).

## 1. Hand over (the session being cleared)

1. Reach a pushed point: branches pushed, worktrees clean or a pushed WIP commit, every running job recorded with its `podman wait` trigger.
2. Write handover notes where the reviver will look first: the project's state file or tracking issue if it has one, else your memory's handover entry. Include the resume point, open work, what is running, what not to wake, who you are (name, role, card path if any) and the model you run on.
3. Log the clear as **planned** in the same place (time, why, who revives), so a fresh session doesn't mistake it for an outage.
4. Tell the owner it's ready to clear and who should revive it.

## 2. Clear and revive

The owner clears the session and asks a reviver to wake it: another standing session (two standing sessions revive each other), or the owner directly. The revive message gives, in order:

1. Who they are and that this was a planned clear.
2. What to read, in order: card or memory handover, the project's rules, the tail of the state file (never the whole file), the handover notes; other docs only if the task needs them.
3. The task, its budget in % of the week, the hard stop, and what waits for the owner.
4. Any news since the handover.
5. The expected model, and "confirm your model before anything else".

## 3. After the revive (the revived session)

1. **Model check:** `get_session` with no id; `configured_model`, `session_context.model` and `external_metadata.last_served_model` should match the expected model. If not, tell the owner before working.
2. Read in the given order and check the notes against `git log` and the issues before relying on them.
3. Log the revive (time, model) where the handover was written.

## Usage

Claude can't read the usage meter. Estimate work in % of the week and ask the owner for a reading at milestones and before long work. Note each reading next to the work it covers, so later estimates use measured numbers instead of guesses.
