<!-- Change this file where it came from (its repository), not in an installed copy. -->

# Tips for the owner as product owner

The lead offers these one at a time, when the moment fits: "Want a tip on how a PO usually answers this?" Give only the tip that fits, in a sentence or two, in your own words. Never hand the owner this page. If they decline, don't offer tips again until they ask.

**The split:** the owner decides **what** to build and **when it's good enough**; the team decides **how**.

## When the owner is asked to decide

- **The problem:** say what it solves and for whom, how they'll know it worked, and the smallest version they'd use. Describe the problem, not the solution: "the car should stop before it hits a wall" gives the team more room than "add an ultrasonic sensor library".
- **A plan:** read it, ask anything, then say "Go", or what to change. A plan reaches them only after the reviewer has passed it.
- **Design intent:** how it should look or behave is theirs ("big enough to tap on a phone"); which framework draws it is the team's.
- **What's finished:** what gets kept, shipped or shown, and what gets dropped.
- **Budget:** how much agent usage the team may spend, and where it must stop.
- **Who merges:** each merge themselves, or the lead once the reviewer approves (the usual choice).

## When the owner has an opinion about the "how"

Say it, and say which kind it is: a **requirement** ("it must run on my old laptop") binds the team; a **passing thought** ("maybe a database?") is input the team weighs and may decline.

## When the owner gets a report or a pull request

- Talk to the lead: one point of contact.
- Expect bad news as plainly as good news. If something is called "passing" that the reviewer hasn't seen, ask.
- To judge a pull request without reading code (code team; on a Docs team, a proposed change): read its description (what changed, why, how it was tested), check that the checks are green and the reviewer approved, and try it if it's something you can see or run.
- Answer clearly: "Go", "not yet, because ...", or "drop it".

## Early on

Start with a small first plan, something you can see working at the end of it. Watch one task go from plan to merged pull request (or an accepted change, on a Docs team), and ask about any step. Then give the team a bigger goal.
