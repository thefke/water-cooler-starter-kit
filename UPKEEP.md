# Upkeep and mishaps

A system like this gets longer every month. Rules start to contradict each other, and one day Claude quotes a price from March.

## 20 minutes a month

My own house rules had grown to 3,947 words by November 2026. In two rounds I cut them to 1,497, without changing a single fact. The details moved into the files they belonged to. Six weeks later they are back at about 2,350, so it has to happen every month.

Put a date in your calendar. Do the sync first ([Prompt 5](BUILD-PROMPT.md#prompt-5-sync-head-and-arms)), then paste this into a session with your head:

```
Monthly upkeep. Read CLAUDE.md, everything in knowledge/ and routines/, all
skills, the lists, arms/ and the journal of the last four weeks. Change
nothing yet. Show me one table with at most five suggestions, each with file,
problem and the finished new text:

1. Said twice: the same rule in two files. Which file owns it?
2. Contradiction: two files that say different things.
3. Outdated: names, prices, dates or tools that have changed since. Prove it
   with a newer file, don't guess.
4. Too long: CLAUDE.md is longer than one page. What moves where?
5. Unused: a skill or a routine that left no trace this month, neither in the
   journal, the lists and reports/ nor in the commits.

Also tell me, for the lists and for arms/: tasks of mine that are overdue by
more than two weeks, people I have been waiting for without contact for a
month, notes that still stand under "For the head", and every arm whose last
handover is older than a month.

I answer with the numbers I want. Then make the changes, commit them one by
one and push to main.
```

Three habits that save most of the work:

- When a fact changes, search for the old one in all files before you close the session. "Search every file for the old price and change it everywhere."
- For every new rule, look for one that you no longer need.
- The date behind a rule tells you later whether it still counts. "Since 2026-10-28" is enough.

## When something goes wrong

| What happened | What to do |
|---|---|
| Claude ignored a rule | "Which rule did you miss, and why didn't you find it?" Usually it stands in a file that nothing points to |
| I lost track of what Claude changed | "Show me what you changed today, file by file." |
| Claude says something wrong with great confidence | "Which file told you that?" If there is one, correct the file, in the head if it is a copy. If there is none, it guessed: add the fact, or the rule to ask |
| A new session doesn't know what we decided yesterday | It isn't on `main`. Open yesterday's session and say: "Commit this and push to main." Do it soon, an idle cloud session doesn't keep unsaved work forever |
| A file is worse than before | "Show me the last five changes to [file]. Bring back the version from [date] as a new change on main." Whatever was on `main` can be brought back |
| Two sessions wrote into the same list | Git calls this a conflict. "Keep both entries, give the later one the next free ID, and push." |
| GitHub shows a pull request I don't understand | "Explain pull request [number] in three sentences: what changes, what could go wrong, your suggestion." Merge only what you understand |
| The arm ignores a shared rule | Do the sync, [Prompt 5](BUILD-PROMPT.md#prompt-5-sync-head-and-arms). The check at the end says which copy is old and whether the arm loads the shared rules at all |
| A connector delivers nothing | Disconnect and reconnect it in the [connector settings](https://claude.ai/customize/connectors/yours), then test it in a new session with one question you know the answer to |
| A password or a key got into the repo | Change it at the provider first, right now. Then delete it from the file. Deleting alone doesn't help, the history remembers |
| Client data landed in the wrong arm | Stop. Remove the file, and ask Claude what else was copied. The history still holds it, so in a serious case start a new repo from the clean files and delete the old one |
| Something went out that shouldn't have | Write to the person yourself, first. Then ask in that session: "Which tool sent this, and which rule or lock was missing?" Set the tool to Blocked, add a line to `permissions.md` in the head ("Since [date]: [tool] is blocked, because [what happened]") and run Prompt 2 again |

## The lay-reader test

You no longer see what a stranger doesn't understand. Before you rely on a page, let a fresh chat read it in the role of the reader: [templates/lay-reader-test.md](templates/lay-reader-test.md). A fresh chat finds what the one that wrote it no longer sees.
