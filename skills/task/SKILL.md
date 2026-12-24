---
name: task
description: "Takes a task, decides whose turn it is and puts it into the right list with an ID, a date and a next step. Also ticks tasks off. Use when I type /task, say 'remember to', 'don't forget', 'I still have to', or say that something is done."
---

# Take a task

1. Get the date with `TZ=<my time zone> date`, never guess it. A cloud machine usually runs on UTC. My time zone stands in `about-me.md` (`knowledge/00-core/`, in an arm `head-knowledge/`).
2. Fetch the latest `main` before you give out an ID. Another session may have used the last one.
3. Search all lists for the same task. If it is there, update it instead of adding a second one.
4. Decide whose turn it is:

| Whose turn | How you can tell | In the head | In an arm (`STATUS.md`) |
|---|---|---|---|
| Mine | I have to act. No date yet? Suggest one | `lists/my-turn.md` | "My turn" |
| Someone else's | I am waiting for a client or a partner | `lists/waiting.md` | "Waiting" |
| Claude's | You can do it without me. Offer to do it right now | `lists/claude-turn.md` | "Claude's turn" |
| Nobody's | An idea without a date | `lists/someday.md` | "Someday" |

5. One task, one place. In a session with only the head, a task for a project that has its own arm waits in the head's list with the arm's name after the ID: `T-018 [website] ...`. The weekly sync (Prompt 5 of the starter kit) moves it into the arm.
6. Write one line in the format that stands at the top of the list. The next step is something I can do without thinking: "Send Kim the two dates" works, "Clarify dates" doesn't.
7. The ID comes from the line "Next free ID" (`lists/my-turn.md` in the head, `STATUS.md` in an arm). Count it up in the same change.
8. Would "Mine" get longer than 25 tasks? Show me the three oldest without a promise to anyone and ask which one moves to someday.
9. Commit "task: [ID] [three words]" and push to `main`. Called from `/wrap-up`: no commit of its own, `/wrap-up` saves everything together.
   - Another session was faster: bring your branch up to date. Then look for double IDs, even if Git reports no conflict: `grep -rhoE '^- \[.\] [A-Z]+-[0-9]+' lists | cut -c7- | sort | uniq -d` (in an arm: `STATUS.md` instead of `lists`). If your ID exists twice, your task gets the next free one. Correct "Next free ID" and push again.
   - `main` is protected: open a pull request and give me the link.

Done: tick it off with the date and half a sentence of result, and move it to "Done" at the bottom of the list. Then look for tasks that were waiting for this one.

You may write a task on your own if I said it, if I promised something to someone with a date, or if a draft of yours is waiting for me. Anything else is a suggestion, and I say yes first.
