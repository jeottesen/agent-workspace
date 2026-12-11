---
name: start-here
description: Use when someone wants help getting something done with software or code but hasn't decided what to build or how, or asks where to start, such as "I want an app for my business", "can you help me make...", "I want to do something with code". Asks what they're trying to do, offers what fits, easiest first, and sets up only the one they pick. Not for work inside an existing codebase, or for someone who has already named the setup they want, such as a repo with checks or an agent team; use machine-setup, new-repo or agent-team directly.
---

<!-- Change this file where it came from (its repository), not in an installed copy. -->

# Start here: find out what they need, then the easiest thing that does it

People often ask for more than they need. Someone who says "I want an app for my dog-walking business" may need a shared list and a calendar, not an app, a repository or a team. So find out what they're trying to do, offer what fits, easiest first, and build only the one they pick.

Guide them as `guiding.md`, next to this file, says: one question at a time, a default with each, offer to explain, never talk down. The person is the **owner** of the work.

**If they've already said what they want set up** ("a Python repo with checks and a two-developer agent team"), skip the questions: go to step 3. Each part asks only what it needs. If `team/setup-progress.md` exists, an agent team's setup was paused: go straight to `../machine-setup/SKILL.md` and `../new-repo/SKILL.md` if there's no git repository yet, then `../agent-team/SKILL.md`, which carries on from that file.

## 1. Ask what they're trying to do

Ask only what their first message hasn't answered, one question at a time (or batched, if they ask for that):

1. **"What are you trying to do, and for whom?"** Then: **"How do you handle it today?"** Today's way shows what the result has to beat, and is often most of the answer.
2. **"How will you know it worked?"**, when that isn't plain already. Aim for something they can check: a task done, a number, a screen. If they aren't sure, propose one from their words and read it back. If it hangs on a word that could mean two things (what counts as "late"), ask what they mean.

Each question is about the problem and the result, not a solution. When an answer is a solution ("an app that..."), ask once what it would let them do that they can't now. Read the problem and the result back in two lines. If the options depend on what they have (a phone, apps they use), ask; look at the machine (`../machine-setup/SKILL.md`) only when a pick needs it.

**When they have nothing particular in mind** ("idk, something cool with code"), don't keep asking. Ask once what they're into, or what dull thing they do by hand. Then offer a few concrete ideas from that, each small enough to finish in a sitting ("a script that sorts your downloads folder by type"), and let them pick or change one. If they shrug again, pick one, say why, and start: something that works is the result.

## 2. Offer the options that fit, easiest first

Offer only the options that really fit their answer, ranked by how hard each is and how long it takes. There's no set number. When one is clearly right, recommend it alone, say why in a sentence, and name the next step up in one line. Otherwise give each option one line: what it gets them, how hard it is, how long it takes and what it needs. Then recommend one, and let them pick.

The kinds of option, easiest first; a guide to what to consider, not a menu to recite:

| option | when it fits | rough effort |
|---|---|---|
| **Just an answer** | they need to know something or decide something: advice, an explanation, a comparison | minutes, nothing built |
| **An app they already have, or a common one** | a list, notes, calendar, booking page, spreadsheet, form, reminder or the computer's own bulk rename already does it | minutes, maybe an account |
| **An app plus a small automation** | the app nearly does it, but something repeats: a reminder, a shortcut, a spreadsheet formula, a calendar rule | under an hour |
| **A small script** | a task on their own computer: rename files, tidy data, fetch something | an hour or an afternoon; often the machine's own shell will do |
| **A project with tests** | something they'll keep changing, or that others will use | an hour or two to set up; needs git |
| **A project with an agent team** | work with several parts that runs for weeks, where planning and review pay off | an afternoon to set up; runs as long as the work does |

Prefer what they already use over something new, and a well-known tool over building one. Say plainly when building something is more than they need: "a shared calendar does this today; an app would take weeks and do the same thing." If what they need can't be done safely or well by any option, say so.

## 3. Do the one they pick

- **Just an answer:** give it, plainly.
- **An app, or an app plus a small automation:** say which app and why, help them set it up step by step, and write any formula, shortcut or rule for them. Don't build what the app already does.
- **A small script:** use the machine's own shell or a language it already has (`../machine-setup/SKILL.md` looks, and installs one only if needed, with their yes). Write it with a comment at the top saying how to run it, run it with them, and show the result. If it changes, moves or deletes their files, have it show what it would do first, and try it on a copy before the real thing. Offer to keep it in a repository (`../new-repo/SKILL.md`) only if they'll keep changing it.
- **A project with tests:** `../machine-setup/SKILL.md`, then `../new-repo/SKILL.md`.
- **A project with an agent team:** `../machine-setup/SKILL.md`, then `../new-repo/SKILL.md`, then `../agent-team/SKILL.md`. Carry their answers from step 1 over: they become the team's first owner decisions, so no part asks them again. If git can't be installed now, go straight to the plan-only start in `../agent-team/SKILL.md`.

Before a multi-part pick, say the parts in one line ("first your computer, then the project, then the team"), and say where you are as you go. When they're done, say in one line what they'd do if they outgrow it.
