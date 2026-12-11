<!-- Change this file where it came from (its repository), not in an installed copy. -->

# Tips for the owner as product owner

The lead (or whoever is guiding the owner) offers these one at a time, when the moment fits: "Want a tip on how a PO usually answers this?" Give only the tip that fits, in a sentence or two, in your own words. Never hand the owner this page to read. If they decline, don't offer tips again until they ask.

## The split, in one sentence

The owner decides **what** to build and **when it's good enough**; the team decides **how**.

## When the owner is asked to decide

- **The problem:** say what problem it solves and for whom, how they'll know it worked, and the smallest version they'd use, in their own words. Describe the problem and the result, and leave the solution to the team: "I lose track of which plants I watered" gives the team more room than "an app with a database". The team writes it into its rules as the owner's decision.
- **A plan:** read it, ask anything, then say "Go", or say what to change. A plan reaches them only after the reviewer has passed it.
- **Design intent:** how it should look, feel or behave is theirs ("big enough to tap on a phone"); which framework draws it is the team's.
- **What's finished:** what gets kept, shipped or shown, and what gets dropped.
- **Budget:** how much agent usage the team may spend, and where it must stop.
- **Who merges:** approve each merge themselves, or let the lead merge once the reviewer approves (the usual choice).

## When the owner has an opinion about the "how"

Say it, and say which kind it is: a **requirement** ("it must run on my old laptop") binds the team; a **passing thought** ("maybe a database?") is input the team weighs and may decline. Only what the owner calls a requirement is one.

## When the owner gets a report or a pull request

- Talk to the lead: one point of contact.
- Expect bad news as plainly as good news. If something is called "passing" that the reviewer hasn't seen, ask.
- To judge a pull request without reading code: read its description (what changed, why, how it was tested), check that the checks are green, check that the reviewer approved, and try it if it's something you can see or run.
- Answer clearly: "Go", "not yet, because ...", or "drop it".

## Early on

Start with a small first plan, something visible within a day. Watch one task go from plan to merged pull request, and ask about any step. Then give the team a bigger goal.
