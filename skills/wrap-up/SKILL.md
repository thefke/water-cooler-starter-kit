---
name: wrap-up
description: "Ends a session: results and decisions go to main, a handover is written, every open item lands in the right list. Use when I type /wrap-up, say we are done for today, or ask whether this session can be archived."
---

# Wrap up this session

Goal: everything that should last is on `main`, and this session can be archived. Under five minutes, at most three questions to me.

## 1. Where am I?

- **Head**: the repo has `lists/` and `journal/`.
- **Arm**: the repo has `STATUS.md` and `head-knowledge/`.
- Both are in this session: do the arm first, then the head.
- Neither: print the handover from step 5 here in the chat and tell me clearly that it is not saved anywhere.

## 2. Look first, then ask

Get the date with `TZ=<my time zone> date`, never guess it. A cloud machine usually runs on UTC. My time zone stands in `about-me.md` (`knowledge/00-core/`, in an arm `head-knowledge/`). Fetch the latest `main`. Then collect from this session: results, my decisions, promises to other people, open questions, and every change that is not on `main` yet. Show me the list in one message. I only correct it.

## 3. Put knowledge where it belongs

A new fact or rule goes into the one file that owns it, and the handover only mentions it. If an old sentence says something else, change that sentence. Never leave both versions standing.

In an arm: a rule that should count for all my projects goes under "For the head" in `STATUS.md`. Never write it into `head-knowledge/`, those files are copies.

## 4. Sort the open items

Every open item goes through the `task` skill, so it gets an ID and one owner. In an arm the items go into `STATUS.md`. If the same item is already there, update it. Don't commit yet, step 6 saves everything together.

## 5. Write the handover

Five lines at most, newest on top:

    ### YYYY-MM-DD, [topic]
    - Result: [what is done, with file names]
    - Decided: [decision and why, in half a sentence]
    - Open: [task IDs]
    - Learned: [one thing that would have saved time, or leave the line out]

- Head: into this week's file `journal/YYYY-Wnn.md`. The name comes from `TZ=<my time zone> date +%G-W%V`. January 1, 2027 still belongs to 2026-W53.
- Arm: into `STATUS.md` under "Handovers". Keep the last ten, older ones stay in the change history. Also update "Now" at the top, three sentences at most.

## 6. Save

1. Commit with a message that says what changed.
2. Text files only: bring your branch up to date with `main`, then push it to `main`. If another session was faster, do both again and check for double IDs as in step 9 of the `task` skill.
3. Code, data, deleted files, a conflict you can't solve without me, or a protected `main`: open a pull request, give me the link, and say that it only counts once I have merged it.
4. Check that `main` on GitHub really has the change. Don't report it before you have looked.
5. Head and arm both in this session: run `tools/mirror/mirror.sh collect <path-to-arm>` in the head and push the head too.

## 7. Last line

Either "On main, this session can be archived." or the one thing that is still missing.
