# Your guide as product owner

You're the product owner (PO): the one person the team works for. You decide **what** to build and **when it's good enough**. The team decides **how**: the code, the tools, the tests and its own rules. Like a good client, you say what you want and why, and let the experts do their jobs.

## What you decide

- **The goal.** What the project is, who it's for, and what a good result looks like. Say it in your own words; the team writes it into its rules as your decision.
- **Go or not on each plan.** The lead writes a plan for each chunk of work, the reviewer checks it, then it comes to you. Read it, ask questions, then say "Go", or say what to change.
- **Design intent.** How it should look, feel or behave, from your side. "The button should be big enough to hit on a phone" is yours. "Use this framework" is the team's.
- **What's finished.** What gets kept, shipped or shown to others, and what gets dropped.
- **The budget.** If your agent costs money or has a usage limit, tell the team how much they may use and where they must stop.
- **Who merges.** Whether you want to approve each merge yourself, or let the lead merge once the reviewer approves (the usual choice).

## What the team decides

How to build it: languages and libraries, the code's structure, tests, tools, the pipeline, and its own working rules. If you have an opinion on one of these, say so, but say whether it's a **requirement** ("it must run on my old laptop") or just a thought ("maybe a database?"). The team treats a passing thought as input and decides for itself; only what you call a requirement is binding.

## Working with the team

- **Talk to the lead.** One point of contact keeps things simple. The lead brings you only what needs your decision.
- **Expect the reviewer first.** Plans and results reach you only after the reviewer has checked them. If the team ever calls something "passing" that the reviewer hasn't seen, ask.
- **Expect plain reports.** Failures and skipped checks are reported as plainly as successes. Bad news early is good teamwork.
- **Say yes or no clearly.** "Go", "not yet, because...", "drop it". The team waits for your word on plans, and works on its own between them.

## Reading a pull request without reading code

You don't need to read code to judge a pull request:

1. **The description:** what changed, why, and how it was tested. If you can't tell what it does for you, ask.
2. **The checks:** green means format, lint, tests and the secret scan all passed. Red means not ready.
3. **The reviewer's verdict:** approved, or changes requested.
4. **Try it,** if the change is something you can see or run.

## A good first week

1. Do the guided setup (it takes one sitting).
2. Approve a small first plan: something you can see working within a day.
3. Watch one task go from plan to merged pull request, and ask the lead to explain any step you'd like to understand.
4. Then give the team a bigger goal.
