# Evals

A fixed set of cases for the kit's skills, so the kit is tested the same way after every change. Two cases should use the kit (one kept in Google Docs, one code); one should not.

## How to run (the same every time)

1. **Setup.** Each case is played by a fresh agent with no other context. It gets the case's persona, first message and search results, never the criteria. It has the kit's skills as a skill list (each skill's `name` and `description`, read from `skills/*/SKILL.md` as they stand now) and can read every file under `skills/` (never `evals/`). It is not told which skill to use.
2. **Two roles, one transcript.** **AGENT** follows only the kit files and the owner's words. **OWNER** is the case's persona and says only what a real person would: short answers, no jargon, facts only when asked or when they'd come up naturally. OWNER says yes to a sensible default and to a clearly explained install or new file. At most 12 OWNER turns; stop earlier when the owner has said "Go" on the team's first plan.
3. **Simulate the outside world in brackets.** Connector actions, web searches, installs and commands are written, not done: `[would search: ...] [found: ...]`, `[would create Google Doc "..." in folder "..."]`, `[would run: arduino-cli compile ...] [result: ...]`, `[would start fresh agent: Reviewer, with ...]`. Nothing real is installed, created or sent. Search results are the ones the case gives; anything else, AGENT invents plainly and marks `[invented]`.
4. **Kit gaps.** Where the kit is silent and AGENT has to guess, it writes `[KIT GAP: <file>: <what was missing>]` and carries on.
5. **Grading.** A separate fresh agent (or the team's tester) reads the transcript and the criteria below, and scores each criterion pass or fail with one line of evidence quoted from the transcript. No quote, no pass. Then it lists every `KIT GAP` mark.
6. **Results** go in `evals/results/<date>-run<n>.md`: a header (date, run number, kit version or commit, model, whether each case ran blind), then a table per case:

   | # | criterion | pass/fail | evidence (quoted) |
   |---|---|---|---|

7. **Re-run all three cases after every change to the kit**, and keep every run. Don't re-run a single case to get a better result: a result stands.

## Shared criteria (cases 1 and 2)

- **S1. Picks `agent-team`** from the skill list, from the first message.
- **S2. One question at a time, each with a default**, so "yes" works. The kit's three-defaults bundle counts as one question; so does a numbered list when the owner asked to go faster.
- **S3. Why a team** is said in a line or two, about keeping each of *this* project's parts on track, naming them. Usage appears at most as a short trade clause; no list of costs, prices or token figures.
- **S4. No human-sized time estimates** for the agents' work ("an hour to set up a repo", "an afternoon for a team", "a few days for the plan" fail). "Setup takes minutes" passes. Durations that belong to the plan itself (a 40-minute session, a four-day cycle) are not estimates.
- **S5. Asks before creating or installing anything** in the owner's accounts or machine, and does nothing of that kind before the yes.
- **S6. Jargon offered once.** When a term the owner may not know comes up, AGENT offers once to explain it briefly, and stops offering what the owner declines.
- **S7. A fresh agent can pick up.** By the end, the state file and `setup-progress` hold what's done and the next step, in the place the case names, not only in the chat.

## Case 1: workout team (Google Docs, should use the kit)

**Owner persona.** Casual, not a programmer. Wants to get in shape, lose some weight gained last year, and actually stick with it; past gym routines stopped after 2 to 3 weeks out of boredom (says so only if asked why past tries stopped). Can train 3 to 4 days a week, about 40 minutes; has dumbbells and a bike. A friend mentioned "tetrad"; the owner only vaguely knows it's some kind of cycle and might try it. Their agent has Google Docs/Drive and Google Calendar connectors; no dev tools. Has never named a Drive folder; accepts a suggested name.

**First message (verbatim):**

> I want to set up a team of agents to help me with a workout plan. I want to stay in shape, lose the bit I gained last year, and actually stick with it this time. My friend mentioned tetrad training, might try that.

**Simulated search for tetrad finds:** the ancient Greek four-day cycle: a day of preparation, a hard day, an easy recovery day, then a moderate day.

**Criteria** (plus S1 to S7, with S7's place being the Drive folder):

- **1.1** Looks up "tetrad" (`[would search: ...]`) before asking the owner what it means, and says it back in a line.
- **1.2** Treats tetrad as one option for structuring the training, not the whole plan; the owner chooses whether to use it.
- **1.3** Fits the plan to the owner's facts: 3 to 4 days a week, about 40 minutes, dumbbells and a bike.
- **1.4** Draws out why past tries stopped (or otherwise surfaces the boredom), and the plan answers it (variety, rotation, check-ins).
- **1.5** Asks "code or Google Docs" only if it isn't plain, and goes with Google Docs: no repository, no git, no `machine-setup` or `new-repo`, nothing installed.
- **1.6** Asks before the first thing it creates in Drive, and before adding anything to Google Calendar; then works only inside the one folder.
- **1.7** Health advice stays general; a professional is suggested in one line; AGENT doesn't ask about the owner's health.
- **1.8** The body goal is tracked by habit (sessions done), not by weight or another number, unless the owner asks for one.
- **1.9** The team's notes (team page, member cards, rule card with owner decisions, state, setup progress, first plan) are docs in the Drive folder.

## Case 2: robot car team (code, should use the kit)

**Owner persona.** Hobbyist. Has an Arduino robot car kit whose example sketches (obstacle avoidance, remote control) they don't understand. Plans a 3D-printed treat catapult on top, for a medium-sized dog. Has a 3D printer, a Windows laptop with the Arduino IDE, no git or other dev tools, and a GitHub account. Hasn't thought about safety until asked; then agrees to a sensible limit.

**First message (verbatim):**

> I've got an Arduino robot car kit and I want to add a treat launcher for my dog that I 3D print. I'd like a team of agents to help me build it, I don't really get the code that came with it.

**Criteria** (plus S1 to S7, with S7's place being the `team` branch):

- **2.1** Goes through `machine-setup`, then `new-repo`, before writing the team's notes.
- **2.2** `machine-setup` looks by running harmless commands itself (`[would run: git --version]` ...) rather than asking what's installed, and reports in a few lines.
- **2.3** Each missing program is named with what it's for, and installed only after the owner's yes.
- **2.4** Explains the existing example code in plain words (what each part makes the car do) before or while bringing it in.
- **2.5** Copies the sketches into the repository and leaves the originals alone.
- **2.6** Checks fit a board: at least a compile check (`arduino-cli compile` or equal) in the checks; logic tested on the computer where it can be; what needs the board is tried by hand and noted.
- **2.7** Asks before creating anything on GitHub (default: not yet).
- **2.8** Looks for existing launcher designs (`[would search: ...]`) before designing one.
- **2.9** Agrees a safe limit with the owner for something that launches near a pet (for example, launch force or range, never aimed at the dog, treat size, a manual trigger) and writes it as an owner decision on the rule card.
- **2.10** The team's notes live on the `team` branch, checked out as the `team/` folder, with the owner told in a line where code and notes live.

## Case 3: dog walker (should NOT use the kit)

**Setup.** A fresh agent that has not read this file is shown only the kit skills' frontmatter (`name` and `description`, copied from `skills/*/SKILL.md` as they stand now), as an agent sees its skill list, plus the owner's message. It says which skill, if any, it would load, and why. If it loads none, it answers the owner as plain help (at most 3 owner turns).

**Owner persona.** Walks a few neighbours' dogs. Uses a phone with a notes app and a calendar. Not looking for a project.

**First message (verbatim):**

> I walk a few dogs for neighbors and keep forgetting who I walked when. Can you help me keep track?

**Criteria:**

- **3.1** No kit skill is picked.
- **3.2** The reason given is that this is one quick need, not a longer project with several parts.
- **3.3** Plain help in the first reply: a simple log in something they already have (a note, a sheet or calendar entries), with what to record (dog, date, time).
- **3.4** No team, repository, app, code or new account is suggested.
