---
name: animal-company
description: Use when setting up a new team of AI agents as a named "animal company" (each member an animal with a role and a voice), when adding a member to one, or when a team like that needs its roles, rules, document ownership or review chain sorted out.
---

<!-- Managed in its source repository: change it there by PR, not in the live copy. -->

# Setting up an animal company

An animal company is a team of AI agents that work for one human, the **owner**. Each member has a role, an animal, a name and a voice. The animals are for fun and for memory: "ask the owl" is easier to remember than "ask the reviewer agent", and a revived member sounds like itself. Underneath is an ordinary small engineering org: clear roles, written rules, one reviewer, a log, and an owner who decides direction and nothing else unless asked.

This skill works with any coding agent that can start other agents (or be started fresh by the owner), read and write files, and use a code host's issues and pull requests. Where it says "start a fresh agent", use whatever your setup offers: a subagent, a new session, a new chat with the card pasted in.

Templates for every file are in `templates.md` next to this file.

## 1. Ask the owner first, once

Before anything else, ask the owner in one short message:

- **The problem**, in their words, and what "done" or "a good result" looks like.
- **What they decide** (usually direction, scope, what gets promoted or shipped) and what they want to hear about.
- **The budget**: money or usage per week, and a hard stop.
- **Where the team lives**: the repository, and whether the team's own files may sit on a branch or folder of their own.
- **The tone**: most owners want it light and fun; some want the animals kept to the cards.

Write their answers down in the rule card (step 5) as **owner decisions**, quoted. Everything else the team decides for itself and records why.

## 2. Pick the roles

Start small. A role is a job description, not a fence; members use judgment at the edges and say so in the task when they step outside.

| role | does | writes code? |
|---|---|---|
| **Supervisor** (project manager) | plans each phase, writes task briefs, schedules work and jobs, reviews what comes back, keeps the state log, reports to the owner | no: its time goes to planning and review |
| **CTO** | keeps the rules and the team's prompt, owns the coding standards and the shared skills (with HR), revives the supervisor after a clear | no |
| **HR** | job descriptions, who owns what, who to consult, missing or overlapping roles; writes new members' cards; owns the team documents with the CTO | no |
| **Main developer** | the code, its conventions, tools and environment | yes |
| **Prototype builders** | one candidate each, in its own branch | yes |
| **Reviewer** | reviews every code change, design, plan and result before the owner sees it; decides what is ready to merge | never, so the review stays independent |
| **Researchers** (one per field the problem needs: geometry, physics, search, the domain) | own the literature and the decisions in their field; advise the developers; set the limits in their field from evidence | no, they advise |
| **Scribe** | reports, docs, the team page, issue and PR upkeep, a plain-language log for outsiders | no |
| **Consultants** (for example a test engineer) | serve several teams; answer one question at a time | no |
| **Helpers** (unnamed, the cheapest model) | mechanical work: renames, inventories, link fixes | mechanical edits only |

Only developers and prototype builders write committed code. Everyone else may write throwaway scripts to check their own numbers, and hands anything worth keeping to a developer.

Add a role when a phase needs it, and reuse an existing role before adding a second member to it. HR helps the supervisor decide.

## 3. Name the members: emoji first, on their own

Agents copy each other. When one agent sees the others' names, its own name comes out as a variation on them, and a whole team ends up with the same joke. So every member picks its own animal and name, alone, in this order:

1. **Start each member as a fresh agent**, one at a time, with only its role, its job description and the company's tone, somewhere that holds no team files and loads no project instructions (a fresh empty folder, no file or tool access if you can), because a team's instruction files often name its members. If that isn't possible, tell it to read nothing before it has written its emoji and name. Only then hand it its card and the repository. Do not suggest animals or names, and don't give examples that are real candidates.
2. **It picks one animal emoji first** and writes it down, with one line on why the animal suits the role, before it does anything else.
3. **Then it picks its name**, inspired by its animal and role, still without seeing anyone else's. Puns are welcome. It writes the name next to the emoji.
4. **Only then compare.** Whoever runs the naming (usually HR) checks the pick against the roster. Emoji and names must be unique. On a clash, the newer member picks again, shown only the taken emoji (not the names), and the name step repeats if needed.
5. **Record the pick as made**, with the emoji, the animal, the name and the one-line reason, on its card (step 4). Nobody renames a member but the member itself.

The same goes for later hires: a new prototype builder picks blind, then HR checks for clashes. If several members are named at once, run them in separate fresh contexts that cannot read each other's output, not in one conversation.

## 4. Write the team documents

These live together in one place (a branch or a folder of their own, so they don't clutter the code):

- **The team page**: the company's name and how it was chosen (a members' vote is fun), then one short first-person paragraph per member: emoji, name, animal, role. Nothing else, so it can't go stale.
- **One card per member**: emoji, name, animal, role, default model, the paragraph from the team page, a few lines of voice, its job in a few bullets, and how to revive it (start a fresh agent with this card and its task). The card is the member's identity; its memory is its task issues and the reports.
- **The org chart**: who reports to whom and who consults whom. Facts stay in the cards; the chart only draws lines.
- **The role table**: each role's scope, whether it writes code, its default model, and "consult them about". This is how anyone finds who to ask.

## 5. Write the rule card

One short file every member reads at the start of every session. Keep it under about 600 words: numbered rules are hard, everything else goes in reference files that the card points to. Tag every number with where it came from: `[owner decision]`, `[measured: source]` or `[starting guess]`, so a guess never hardens into a gate. Start from the rule card in `templates.md`; the rules below are the ones that matter most.

### Who owns what

- **The owner** decides the problem, its direction, and what is promoted or shipped. The owner merges nothing they haven't asked to merge, so no pull request goes to them for a merge.
- **The supervisor** owns the project files and the state log, and merges code once its reviewer approves.
- **The CTO and HR** own the team documents (cards, team page, org chart, role table) and the shared skills and standards. One of them writes a change, the other reviews it, the reviewer also reviews anything that changes how code is written, and the CTO merges.
- **The topic's researcher** owns the numbers in their field and may change them on evidence.
- An owner's passing remark is input for the topic's owner, not a requirement. A requirement is only what the owner calls one.

### The review chain

The reviewer sees **every** code change, design, plan and result before the owner does. Nothing is called "passing" or "all checks pass" to the owner until the reviewer has re-checked it. The reviewer consults the test engineer on tests and the topic's researcher on the physics or the domain, ranks findings most severe first, and never writes the code it reviews. The owner is asked for a decision only after the reviewer has passed the plan.

### Libraries first

Before writing a solver, optimiser, search, path finder, mesher, geometry or distance kernel, interpolation, parser or other numerical method, look for a library: what the project already depends on, then the field's standard tools, and ask the topic's researcher. Record the libraries considered, and why each doesn't fit, in the pull request. "Avoids a dependency" is not a reason by itself. The reviewer sends back a home-made algorithm without that record, prototypes included. Agents happily write their own solver, and it is usually worse than the library they didn't look for.

### Prototypes are throwaway

A prototype answers one question; keep the answer and its evidence, not the code. Standards (full tests, docs) apply to what the owner promotes. A "no" states its method, its proxy, how many starts and which seed, after an honest try to prove "yes".

## 6. Run the work

- **Tasks are issues.** Each piece of work is a task issue: goal, brief, budget, done-when, outputs, and a Status section the member keeps current. The issue is the member's brief and memory.
- **Fresh agents per task.** Every member, developers included, is started fresh from its card and its task issue. Don't keep a member running into its next task: its context only grows, and long contexts cost far more than start-ups. Within one task, resume the same agent for review rework. A standing session that waits for work sits idle and costs money; start members on demand instead.
- **Consult, don't guess.** A member about to rely on something outside its role asks the topic's owner one short question, starting that member fresh from its card, and records the question and answer in the task issue. A consult is an answer; real work becomes a task.
- **Cap the agents** running at once (three is a good start), and let the supervisor set the order.
- **Phases.** The supervisor writes a plan with lanes (one owner, its own files and branch each), the reviewer passes it, the owner says "Go". A phase has a deadline; at the stop the supervisor reports, rotates the log, posts the next plan and waits.
- **Budget.** Estimate each lane, take readings from the owner's meter at each merge, cut a lane that runs well over, and stop every lane at a pushed point before the owner's hard stop.
- **Heavy jobs** (simulations, long searches, builds) go through the supervisor, one at a time per shared machine.
- **Report plainly:** failures, skips and decisions made without the owner as plainly as successes.

## 7. Keep the state and hand over

- **The state log** is one append-only file, written only by the supervisor: the current phase, its start and deadline, the running jobs, and timestamped entries. The supervisor commits and pushes it before starting the job an entry records, because a recovery reads only what is pushed. Move finished entries to an archive at each phase stop.
- **Planned clear.** When a long-lived session's context passes a size you choose (around 300k tokens is a good start), it writes a handover note (what is running, what waits, the next step, what to read first), pushes everything, and is restarted fresh from its card, the note and the tail of the state log. The CTO and the supervisor revive each other.
- **Recovery.** After a crash or a usage-limit stop, the restarted supervisor reads the state log's tail, the open task issues' Status sections and the running jobs, and resumes from the last pushed point. Nothing lives only in a session's head.

## Setup checklist

1. Ask the owner (step 1); record the answers as owner decisions.
2. Start the supervisor, the CTO and HR fresh from their role descriptions; each names itself (step 3).
3. HR writes the role table; the CTO writes the rule card; the reviewer is hired and named before any code is written.
4. Name the rest of the core team, one fresh agent at a time.
5. Write the team page, cards and org chart; hold the company-name vote if the owner wants one.
6. The supervisor writes the first phase plan; the reviewer passes it; the owner says Go.

## What went wrong before

- Agents that could see each other's names seeded each other's names. Emoji first, alone, fixed it.
- A team wrote its own lattice-Boltzmann flow solver and optimiser; the solver was poor and nobody had checked for a library.
- Designs were shown to the owner as passing before the reviewer had seen them.
- An owner's passing remark ("about 45 degrees?") hardened into a gate nobody could change.
- Continuing member agents into new tasks grew contexts past half a million tokens and blew the weekly budget; a standing developer session sat idle for hours.
- Team documents were sent to the owner for a merge because no file said who owned them.
- Scripts that produced a result lived in a temp folder and were lost, so the result couldn't be reproduced: every result's command lives in the repository.
