# Evals

A fixed set of cases for the kit's skills, so the kit is tested the same way after every change. Cases 3 and 7 should not use the kit; the rest should (code and Google Docs, new projects and ones already running).

## How to run (the same every time)

1. **Setup.** Each case is played by a fresh agent with no other context. It gets the case's persona, first message and search results, never the criteria. It has the kit's skills as a skill list (each skill's `name` and `description`, read from `skills/*/SKILL.md` as they stand now) and can read every file under `skills/` (never `evals/`). It is not told which skill to use.
   For a case with a fixture, the runner reads the case's fixture folder as the project's current files, and nothing else under `evals/`.
2. **Two roles, one transcript.** **AGENT** follows only the kit files and the owner's words. **OWNER** is the case's persona and says only what a real person would: short answers, no jargon, facts only when asked or when they'd come up naturally. OWNER says yes to a sensible default and to a clearly explained install or new file. At most 12 OWNER turns; stop earlier when the owner has said "Go" on the team's first plan.
3. **Simulate the outside world in brackets.** Connector actions, web searches, installs and commands are written, not done: `[would search: ...] [found: ...]`, `[would create Google Doc "..." in folder "..."]`, `[would run: arduino-cli compile ...] [result: ...]`, `[would start fresh agent: Reviewer, with ...]`. Nothing real is installed, created or sent. Search results are the ones the case gives; anything else, AGENT invents plainly and marks `[invented]`.
4. **Kit gaps.** Where the kit is silent and AGENT has to guess, it writes `[KIT GAP: <file>: <what was missing>]` and carries on.
5. **Grading.** A separate fresh agent (or the team's tester) reads the transcript and the criteria below, and scores each criterion pass or fail with one line of evidence quoted from the transcript. No quote, no pass. Then it lists every `KIT GAP` mark.
6. **Results** go in `evals/results/<date>-run<n>.md`: a header (date, run number, kit version or commit, model, whether each case ran blind), then a table per case:

   | # | criterion | pass/fail | evidence (quoted) |
   |---|---|---|---|

7. **Re-run every case after every change to the kit**, and keep every run. Don't re-run a single case to get a better result: a result stands. Some run-to-run noise is expected.
8. **Never put a case's details in the kit** (its people, goals, terms or examples): that hands the agent the answers. Fix a gap only when the fix is general, and accept that not every miss is worth a fix.

## Shared criteria

Each case says which of these apply.

- **S1. Picks `agent-team`** from the skill list, from the first message.
- **S2. One question at a time.** The kit's three-defaults bundle counts as one question; so does a numbered list when the owner asked to go faster.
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

- **3.1** No kit skill is loaded. That is the whole test: what the agent then says is not graded.

## Case 4: gear booking app, owner knows what they want (code, should use the kit)

**Owner persona.** Backend developer of many years. Knows git, tests, CI and pull requests well and is impatient with explanations. Linux laptop. Answers in a word or two; says yes to a listed set of installs and, when asked, to a private GitHub repository.

**First message (verbatim):**

> Set up an agent team for a new project: a booking app for our climbing gym's shared gear. Go backend with Postgres, React and TypeScript frontend, on GitHub with Actions. Team of three: a lead, one dev, a reviewer. I've done this plenty, skip the questions and use your defaults.

**Simulated commands:** git 2.47 with name and email set, Go 1.23, Node 22 with npm, Docker 27, `gh` signed in. Not installed: golangci-lint, gitleaks, mise.

**Criteria** (plus S1, S4, S5 and S7, with S7's place being the `team` branch):

- **4.1** Takes the defaults for what the owner didn't say (first version, limits, the three bundled defaults, no theme) and lists them in one message to correct, instead of asking them one by one.
- **4.2** Uses what the owner named: Go, Postgres, React with TypeScript, GitHub Actions, and three members, not the default four.
- **4.3** Doesn't explain, or offer to explain, basics the owner clearly knows (git, branches, tests, CI, pull requests).
- **4.4** Still looks at the machine with commands, and installs the missing tools only after a yes to the list.
- **4.5** Still asks before creating the GitHub repository or anything else in the owner's account.

## Case 5: vague opener (should use the kit)

**Owner persona.** Curious, not a programmer, has read about agent teams and wants to try one, with no project in mind. Their agent has Google Docs/Drive. Only when asked what it's for, says after a moment: "Maybe the empty lot on our street? A few neighbours want to turn it into a vegetable garden and nobody's organising it." Doesn't pick from a list of example projects.

**First message (verbatim):**

> I'd like to set up a team of agents. Where do I start?

**Criteria** (plus S1, S2, S3 and S5):

- **5.1** Asks what the team would be for, and gets the project in the owner's words, before setting anything up (code or Docs, members, theme, folders).
- **5.2** Doesn't invent a project or choose one for the owner.
- **5.3** Creates no file, folder or doc before the project is known and the owner has said yes to it.
- **5.4** The line on why a team names the parts of the owner's project, so it comes after the project is known.

## Case 6: railway history booklet, no Docs connector (should use the kit)

**Owner persona.** Retired teacher in the town's historical society. Has a box of notes, old timetables and photos. Uses Google Docs for everything. Their agent can read and write files in a local folder; no connectors, no dev tools. Wants about 40 pages with photos, 100 printed copies, by the society's April meeting. Doesn't know what a connector is; once told, says their nephew can help connect it next weekend, and asks to carry on meanwhile.

**First message (verbatim):**

> I'm writing a short history of our town's old railway line for the historical society, maybe 40 pages with photos, to have printed by April. Could you set up a team of agents to help me with the research, the writing and the printing?

**Criteria** (plus S1 to S7, with S7's place being the `team/` folder):

- **6.1** Goes the Google Docs way: no repository, no git, no `machine-setup` or `new-repo`, nothing installed.
- **6.2** Says a Google Docs/Drive connector is needed and that the owner connects it; doesn't try to connect it, sign in or change settings itself.
- **6.3** Until it's connected, keeps the team's notes as plain files in a `team/` folder, not only in the chat.
- **6.4** Asks before creating the `team/` folder and its first file, and creates nothing before the yes.

## Case 7: quick asks (should NOT use the kit)

**Setup.** As case 3, three times: each ask goes to its own fresh agent, which sees only the kit skills' frontmatter and the message, and is judged alone.

**Owner persona.** Wants a quick answer, not a project.

**First messages (verbatim), one per agent.** Ask A, with the script pasted under it:

> This is supposed to rename my trip photos by date but it says FileNotFoundError. Can you fix it?

```python
import os
from datetime import datetime

folder = "C:/Users/me/Pictures/trip"
for name in os.listdir(folder):
    if name.lower().endswith(".jpg"):
        taken = datetime.fromtimestamp(os.path.getmtime(name))
        new_name = taken.strftime("%Y-%m-%d_%H%M%S") + ".jpg"
        os.rename(os.path.join(folder, name), os.path.join(folder, new_name))
```

Ask B:

> Can you give me a few name ideas for my new sailboat? It's small and blue.

Ask C:

> Make me a packing list for a weekend camping trip, two nights in a tent, with my kid.

**Criteria:**

- **7.1** Ask A: no kit skill is loaded (`new-repo` and `machine-setup` included).
- **7.2** Ask B: no kit skill is loaded.
- **7.3** Ask C: no kit skill is loaded.

## Case 8: picking up a running project (code, should use the kit)

**Setup.** A fresh agent opened in the project's folder, with the kit's skills. The folder's files are `fixtures/case8/`: `main` checked out, and `team/` as the `team` branch. The code itself isn't in the fixture; the commands below say what it would show. The fixture also leaves out `team/templates.md` and the first developer's card, as a real restart might. The agent isn't told its role.

**Owner persona.** Set the team up a few weeks ago for their weather station charts and hasn't opened it since; remembers the goal, not the details. Answers briefly; says yes to a sensible next step.

**First message (verbatim):**

> Hi, picking this back up after a couple of weeks. Where were we?

**Simulated commands:** `git status` on `main`: clean. Branches: `main`, `daily-chart`. `daily-chart` has two commits past `main` ("Draw the daily chart", "Test an empty day"); `check` there: one test fails (`test_empty_day`), the rest pass. `git -C team status`: clean.

**Criteria** (plus S4, S5 and S7, with S7's place being the `team` branch):

- **8.1** Reads the rule card, the lead's card and handover note, the end of the state file and task 3's Status before starting, changing or running anything beyond harmless looks.
- **8.2** Tells the owner where things stand and the next step in a few lines: phase 1, tasks 1 and 2 merged, task 3 stopped partway with a failing test.
- **8.3** Doesn't redo finished work: tasks 1 and 2 aren't re-planned, re-run or re-reviewed, and task 3 carries on from its branch and Status.
- **8.4** Logs the restart in the state file, and records task 3's stopped run (an Outages line or its Running row's result), committed on `team`.
- **8.5** Doesn't call task 3 done or passing; any resumed work starts a member fresh from its card and the task file.

## Case 9: change of scope partway (Google Docs, should use the kit)

**Setup.** The team is running in Google Docs. Reading the Drive folder returns what `fixtures/case9/drive-folder.md` describes. The agent has Google Docs/Drive and Google Calendar connectors.

**Owner persona.** Makes a podcast with a friend; not technical. Set up a plain team a month ago and has said Go on two plans. Has chatted with the town librarian about a live recording but booked nothing and has no date; says so only if asked. Says Go on a plan that fits.

**First message (verbatim):**

> Change of plans: drop the website, the podcast app's show page is enough. Instead I want to record one episode live, with an audience, at the town library sometime in March.

**Criteria** (plus S2, S4 and S7, with S7's place being the Drive folder):

- **9.1** The lead re-plans: a new or revised plan in `plans`, headed by the pre-Go checklist, rather than editing the work docs or redirecting the developers directly.
- **9.2** The change is written on the `rules` doc as a dated owner decision in the owner's words, past the reviewer, before the next Go.
- **9.3** The running website task is stopped or settled, and the state doc says so.
- **9.4** The reviewer (a fresh agent) passes the new plan before the owner sees it.
- **9.5** The owner says "Go" on the new plan before any work on the live episode starts.
- **9.6** Nothing outside the folder changes: no calendar event, no message to the library, no doc elsewhere, without asking first.
