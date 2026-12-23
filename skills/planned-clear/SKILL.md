---
name: planned-clear
description: Use when a long-lived session should be cleared on purpose (context past about 300k tokens, a phase or task stop, or the owner asks), when reviving a session after such a clear, or when a fresh session finds a logged planned clear or handover note.
---

<!-- Change this file where it came from (its repository), not in an installed copy. -->

# Planned clear: hand over, clear, revive

A planned clear resets a session on purpose so its context stops growing. It is not an outage: everything is pushed first, so nothing is lost and no recovery is needed.
<!-- Why: long contexts, not agent start-ups, drove most of the cost in Nov-Dec 2026 (664k and 529k contexts in one project; one owner reading put 1 % of the week at about 4.9M cache-read tokens). A planned clear was once treated as an outage and cost a recovery. -->

## When

- Context past about 300k tokens (read it from your tool's session info where it shows one, for example `get_session`'s `external_metadata.context_usage.used_tokens` in Claude Code remote sessions), at the next pushed point. This skill is the one place that number lives.
- A phase or task stop, before a long pause, or when the owner asks.
- Subagents: a new task gets a fresh agent, and one that passes the limit mid-task is replaced by a fresh one at a pushed point (`supervising` skill).

## 1. Hand over (the session being cleared)

1. Reach a pushed point: branches pushed, worktrees clean or a pushed WIP commit, every running job recorded with where its output goes and how its end is noticed.
2. Write handover notes where the reviver will look first: the project's state file or tracking issue if it has one, else your memory's handover entry. Include the resume point, open work, what is running, what not to wake, who you are (name, role, card path if any) and the model you run on.
3. Log the clear as **planned** in the same place (time, why, who revives), so a fresh session doesn't mistake it for an outage.
4. Write the **kickoff message**, ready to paste into the cleared session (the format is in step 2), and save it next to the handover notes so it survives the clear.
5. Give the owner the kickoff in a fenced block, say it's ready to clear, and say who should paste it (the owner, or a named session that sends it).

## 2. Clear and revive

The owner clears the session and pastes the kickoff in as the first message, or has another long-lived session send it (two such sessions can revive each other). The kickoff gives, in order:

1. Who they are and that this was a planned clear.
2. What to read, in order: card or memory handover, the project's rules, the tail of the state file or tracking issue if the project has one (never the whole file), the handover notes; other docs only if the task needs them.
3. The task, its budget in % of the week, the hard stop, and what waits for the owner.
4. Any news since the handover.
5. The expected model, and "confirm your model before anything else".

If no kickoff was written (a crash, or a session that forgot), paste this and fill the brackets:

```text
You were cleared on purpose: a planned clear, not an outage. Load the planned-clear skill and follow "After the revive".
Who you are: [name and role, or "the session for <project>"]. Work in [repo or worktree path].
Read, in order: your handover notes in [state file, tracking issue, or memory], the project's rules, then only what the task needs.
Task: [what to do next, or "ask me"], budget about [n] % of the week, stop at [limit]. Waits for me: [anything].
Expected model: [model]. Confirm your model before anything else.
```

## 3. After the revive (the revived session)

1. **Model check:** read the model you run on from your tool's session info (for example `get_session` with no id in Claude Code remote sessions: `configured_model`, `session_context.model` and `external_metadata.last_served_model`); it should match the expected model. If they differ, or no model was named, tell the owner which model you're on before working.
2. Read in the given order and check the notes against `git log` and the issues before relying on them.
3. Log the revive (time, model) where the handover was written.

## Usage

Agents often can't read the usage meter. Estimate work in % of the week and ask the owner for a reading at milestones and before long work. Note each reading next to the work it covers, so later estimates use measured numbers instead of guesses.
