---
name: start-here
description: Use when someone brings a problem or goal and hasn't decided what to build or how, or asks where to start, such as "I want a workout plan I'll stick to", "I can't keep track of my dog walks", "I have an Arduino kit and don't know where to begin", "I want an app for my business". Talks it through, looks at what they already have, offers what fits, easiest first, and sets up only what they pick. Not for work inside an existing codebase, or when the person has already named exactly what they want (a repo with checks, an agent team); use that skill directly.
---

<!-- Change this file where it came from (its repository), not in an installed copy. -->

# Start here: talk it through, then the easiest thing that works

People come with a problem, not a spec: "I want a workout plan I'll actually stick to", "I can't keep track of which dogs I've walked", "I have no idea what this robot car kit is doing". They often ask for more than they need. Talk it through like a helpful friend who knows the tools, find what they already have, offer what fits, easiest first, and build only what they pick.

Guide them as `guiding.md`, next to this file, says. The person is the **owner** of the work. If they've already said exactly what they want, skip the talk and do it. If `team/setup-progress.md` exists, an agent team's setup was paused: carry on with `../agent-team/SKILL.md`.

## Talk it through

React to what they said before you ask anything. Then ask only what their message hasn't answered, one question at a time, each with a default. Listen for:

- **A term, system or product they name.** Look it up first (the web, or docs they've shared with you, if your agent can search; otherwise what you already know, and say it's from memory), then say back what you found in a line: "The tetrad is the old Greek four-day cycle: preparation, a hard day, an easy day, a moderate day. Is that the one?" Ask what they mean only when the search doesn't settle it. If nobody can pin it down, work from what they mean by it and say so. If you adapt it to fit them, say what you changed. Settle this before other questions.
- **Several goals in one message.** "Stay in shape, lose what I gained last year, and stick to it" is three. Name them back, and ask which matters most, or whether they belong together.
- **What they had in mind, and what they've tried.** "What were you thinking?" and "What have you tried, and where did it break down?" What broke ("I can't keep up with entering it in different places") is often the real problem, and the answer has to beat it.
- **How they'll know it worked,** when that isn't plain: something they can check (three workouts a week for a month, no dog missed, the car drives a square). If they aren't sure, propose one from their words. Build the check into what you make: a tick box, a log, a test.
- **A workflow or a tool.** When it isn't clear, ask: "Do you want a better routine with apps you already use, or something built that does the work for you?"

When an answer is a solution ("an app that..."), ask once what it would let them do that they can't now. When they have nothing in mind ("something cool with code"), ask once what they're into, or what dull thing they do by hand, and offer a few small ideas they could finish in a sitting; if they shrug, pick one and start.

Read the problem and the result back in two lines before you offer anything.

Keep advice general where health, money or safety is involved. Don't ask about their health, but add one line suggesting a professional in case they have an injury or health condition. For a body goal like weight, make the check about the habit (sessions done), not a number, unless they ask for one. For anything that moves, launches or heats up near people or pets, agree a safe limit with them first.

## Use what they already have

Before you suggest anything new, look at what's there:

- **The integrations your agent can see:** connectors or tools for their documents, calendar, mail, notes or tasks. If one fits, say so ("you've got a docs tool connected; the plan could live there"). Ask before reading or changing anything in it.
- **Apps they already use,** on their phone or computer.
- **What they own:** hardware (a kit, a board, a 3D printer), code, instructions or docs. Ask what it is and which model, then where the code and docs are.
- **Their computer,** only when an option needs it (`../machine-setup/SKILL.md`).

## Offer what fits, easiest first

Offer only the options that really fit, easiest first. When one is clearly right, recommend it alone, say why in a sentence, and name the next step up in a line. Otherwise give each one line (what it gets them, effort, what it needs), recommend one, and let them pick. A guide, not a menu to recite:

| option | when it fits | rough effort (say any money cost too) |
|---|---|---|
| **Just an answer** | they need to know or decide something: advice, an explanation, a plan written out | minutes |
| **What they already have** | a connected doc or calendar, an app they use, or a common one does it | minutes |
| **An app plus a small automation** | the app nearly does it, but something repeats: a reminder, a form that fills a sheet, a formula | under an hour |
| **A small script** | a task on their own computer: rename files, tidy data | an hour or an afternoon |
| **A project with tests** | code they'll keep changing or share, including code for a board | an hour or two; needs git (more for a board) |
| **An agent team** | several goals or parts, work that runs for weeks; in documents or in code | an afternoon to set up |

Prefer what they already use over something new, and a well-known tool or an existing design over building one. Say plainly when building is more than they need: "a shared sheet on your phone does this today; an app would take weeks to do the same." If no option can do it safely or well, say so.

**Offer a team only when it helps,** never by default, and say why and what it costs, in their terms: "You've named three goals: getting fit, losing the weight and sticking with it. I could set up a small team of AI agents for that: one plans the workouts, one keeps you on track at your weekly check-in when you open it, and a reviewer checks their work before you see it. They only work when you ask them to, but it's more setup than just me, and a team uses several times the agent usage of one chat, so you'd reach a usage limit sooner, or pay more if you pay per use. Want that, or start simple?" Use only the goals they named.

## Do the one they pick

- **Just an answer:** give it plainly. If it's a plan they'll keep, offer to put it in a connected doc tool or a file.
- **What they have, or an app plus a small automation:** say which and why, set it up with them, and write any formula, form or rule for them. Where a piece isn't connected to your agent, give them short steps to do on their own device, then try it once together (one test entry) and check it arrived. Don't build what the app already does.
- **A small script:** the machine's own shell or a language it has (`../machine-setup/SKILL.md` looks). Put how to run it in a comment at the top, run it with them, and show the result. If it changes, moves or deletes files, have it show what it would do first, and try it on a copy.
- **Code or hardware they already have:** if they'd like, explain what the existing code does, part by part, before changing anything. Then `../machine-setup/SKILL.md` and `../new-repo/SKILL.md` put their code in a project with checks (copied in, original kept); for someone who just wants to tinker, git and a compile check may be enough to start. For a part to build or print, search for existing designs first (open model libraries, the kit maker's add-ons), and adapt one before designing new.
- **A project with tests:** `../machine-setup/SKILL.md`, then `../new-repo/SKILL.md`.
- **An agent team:** `../agent-team/SKILL.md`, carrying over what they've told you, so nothing is asked twice.

When they're done, say in a line what they'd do if they outgrow it.
