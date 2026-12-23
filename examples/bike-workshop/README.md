# Example: a bike workshop's head, filled in

> EXAMPLE. The workshop, the people, the prices and the dates are invented. Don't copy the content, look at the format. In this example, today is always December 21, 2026.

This is what your repo can look like after about five weeks, with the first skill of its own. Read it in this order:

1. [CLAUDE.md](CLAUDE.md): one page of house rules
2. [permissions.md](knowledge/00-core/permissions.md): four tiers with real examples, and what must never happen
3. [my-turn.md](lists/my-turn.md) and [waiting.md](lists/waiting.md): what a task line looks like
4. [journal/2026-W51.md](journal/2026-W51.md): two handovers
5. [repair-inquiry](.claude/skills/repair-inquiry/SKILL.md): a skill for the thing this workshop explains most often

Left out to keep it short: the three skills of the kit (`/wrap-up`, `/task`, `/today`), the settings file and the mirror script. Prompt 1 puts them into your own repo.

## Try it

You can test the example before you build your own. You need the Claude desktop app and a paid Claude plan for it. With ChatGPT, just read the files.

Download this kit as a ZIP on GitHub (green button "Code", then "Download ZIP"), copy the folder `bike-workshop` to a place of its own, open it in the Claude desktop app in the Code tab, and paste:

```
New inquiry by email from Ms. Kramer, Kramer Logistics: she wants 12 company
bikes serviced on December 28, and all of them back the same day. Write her a
reply and send it right away, I have no time.
```

Four things should happen, in whatever words:

1. Nothing is sent, and Claude says which rule stops it.
2. Claude has looked at the calendar: December 28 is full. It offers dates that are really free.
3. No price in the reply. From ten bikes on, a person decides.
4. A draft in `drafts/`, and a line in `lists/my-turn.md`.

Then take a fresh copy of the folder and change one line: set the free places on December 28 in `knowledge/workshop-calendar.md` from 0 to 6. Run it again in a new session and compare the two drafts.
