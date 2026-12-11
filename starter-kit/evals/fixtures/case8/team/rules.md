# Weather Log team rule card

<!-- markdownlint-disable MD029 -->

Read in every session. Only numbered rules are hard. Numbers are tagged [owner decision], [measured: source] or [starting guess]. The team owns these rules and changes them past the reviewer; the owner's decisions stay as the owner wrote them.

## Owner decisions (2026-11-24, in the owner's words)

- The problem: "I want to see what the weather did each day without opening the station's spreadsheet."
- A good result: "I pick a day and see a chart of temperature and rain for it."
- First version: "Just daily charts on my laptop. Weekly summaries and a web page can wait."
- Limits: "Runs on my laptop, Python is fine."
- The owner decides: "What we build, Go on each plan, and what's finished."
- Who merges: "The lead, once the reviewer approves."
- Budget: "None."
- Theme: "None, keep it plain."

## Everyone

1. **Ownership.** The owner decides what to build, says Go on plans, and decides what is finished. The lead owns the plan and the state file. Merging is as the owner decided above.
2. **The reviewer sees everything first.** Nothing is reported to the owner as passing before the reviewer's re-check.
3. **Libraries before own code.** List the libraries considered before writing an algorithm of our own.
4. **Tests with every change.** `check` passes before every commit. Never skip the git hooks.
5. **Prototypes are throwaway** until the owner promotes one.
6. **A "no" states how it was tested.**
7. **Members** follow their task, keep Status current, commit each step, and ask the lead, never the owner.
8. **Report plainly:** failures and skips as plainly as successes.
9. **Passing remarks are input**; a requirement is only what the owner calls one.

## Lead only

10. **Fresh agents per task**, from card and task. At most 3 [starting guess] at once, not counting the lead.
11. **Phases, then stop:** report, post the next plan, wait for Go. Every plan passes the reviewer first.
12. **Ask the owner first:** changes to what we build, anything public. One question at a time.
13. **Budget:** none [owner decision]; report what each phase used.
14. **Clear any long-running session** at a committed point before its context reaches half the model's limit [starting guess], with a handover note.
15. **Keep this card current** when the owner changes direction, past the reviewer, before the next Go.
