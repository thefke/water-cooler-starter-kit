# The Missing Water Cooler: starter kit

A new hire learns the important things at the water cooler in week one. Who decides. How we write. What never goes out. Your AI has no water cooler. Every chat starts at zero.

This kit shows how to write all of that down so your AI reads it before every task. The setup is a small family of Git repositories shaped like an octopus: one head that holds the rules, one arm per project.

![The octopus: one head repo with the rules, one repo per project as its arms](octopus.png)

Works with Claude Code. The templates also work in ChatGPT or Claude projects, the octopus needs a tool that reads files from a repo.

## What's in this repo

| File | What it is |
|---|---|
| `README.md` | This explainer. Read it once, about 15 minutes |
| `BUILD-PROMPT.md` | The prompt that has Claude Code build your head repo and your first arm |
| `octopus.png`, `octopus.svg` | The diagram above |
| `templates/house-rules-template.md` | One page your AI reads first |
| `templates/permissions-template.md` | Four permission tiers and how a yes counts |
| `templates/lay-reader-test.md` | Prompt that lets a fresh chat test your pages in the reader's role |
| `templates/settings-deny-example.json` | Deny rule that blocks sending mail in a Claude Code project |
| `LICENSE` | CC BY 4.0 |

## The idea in one sentence

A folder of text files is the memory. What is on `main` counts. What is only in a chat doesn't.

A chat is a sticky note on your desk. A new session only knows what is in the repo. So every session ends by writing results and decisions into the repo.

Why repos and not chat projects:

- The memory belongs to you. If another model gets better, you connect the same repos there.
- Claude Code works directly in the files, with a full change history.
- Project docs and chat memory are invisible to Claude Code. Running both side by side gives you two truths.

## The octopus: one head, many arms

**The head** is one private repo, your OS. It holds everything that is true about you and your work:

- `CLAUDE.md`: the house rules. Short. Claude reads it first in every session.
- `knowledge/`: what you know, one folder per project. `00-core/` applies to everything.
- `lists/`: four task lists (see below) and a weekly journal.
- `skills/`: your recipes, the source for every arm.
- `tools/mirror/`: a small script that copies the shared rules into every arm.

Sensitive things stay in the head: prices, contracts, finances, the overview of all clients. The head never leaves the house.

**The arms** are one repo per project: a client, your website, your content, a product. Each arm has:

- `CLAUDE.md`: rules that only apply there. It names its head at the top. An arm may be stricter than the head, never looser.
- `README.md`: what the project is, who is involved, what gets delivered.
- `sources/`: every document from the project 1:1 as Markdown. The truth behind every number.
- `head-knowledge/`: the mirror from the head. Never edited in the arm.

**The method arm** is your craft without any client data: playbooks, checklists, templates. What you learn at client A works at client B right away, and nothing from A ends up at B. You need it once you use the same method a second time. Until then a folder in the head is enough.

Why arms are separate repos:

1. A session in a client repo only sees that client. No data from client A in an email to client B.
2. An arm can be handed over at the end. Delete `head-knowledge/` first, it holds your internals.
3. Reports and routines for a project run in its repo, with their own history.

### The mirror

A session in an arm usually doesn't have the head checked out. So a script copies exactly the files every arm needs (permissions, writing style, the project brief) into the arm's `head-knowledge/` folder, and the skills into `.claude/skills/`.

Three rules:

1. One place per fact. The source is always the head.
2. Never edit the mirror in the arm. Change it in the head, then mirror again.
3. Every copy needs a check. The script has a check mode that reports stale copies. Without it, copies go stale silently.

### Where a rule belongs

| Level | Place | Reaches | Put in it |
|---|---|---|---|
| Everywhere | Personal preferences in your AI tool's settings | every chat and session | style, hard limits, "the repo leads" |
| Head | `CLAUDE.md` and `knowledge/00-core/` | sessions with the head | facts about your work, rules for all projects |
| Project | `knowledge/<nr>-<project>/CLAUDE.md` in the head | sessions on that project | brief and context of one project |
| Arm | `CLAUDE.md` in the arm repo | sessions in that repo | rules that only apply there |
| Recipe | `skills/<name>/SKILL.md` | sessions with the head or the mirror | processes you repeat |

Test question: does a session need this even if it doesn't have this repo checked out? Then it belongs one level up.

## Five building blocks

| Block | What it is | Where |
|---|---|---|
| Memory | Text files with a full change history | the repos |
| House rules | The file the AI reads first | `CLAUDE.md` |
| Skills | Recipes you call with one word, like `/wrap-up` | `skills/` |
| Routines | Tasks that start on a schedule without you | one file per routine, the schedule only points to it |
| Permissions | What the AI never does, does on its own, asks first, or agrees with you in a review loop | `knowledge/00-core/permissions.md` |

## Four lists instead of one to-do list

One list mixes up whose turn it is. Every task goes into one of four files right away:

| File | Whose turn |
|---|---|
| `my-turn.md` | yours, with a due date. Keep it short so it stays honest |
| `waiting.md` | someone else's: clients, partners. With the date of the last contact |
| `claude-turn.md` | the AI's, without you. Not also on your list |
| `someday.md` | nobody's. Ideas without a date |

Every task has an ID across all four files (`T-001`), a due date or `–`, and a next step you can do without thinking.

## Permissions: four tiers

| Tier | What the AI does | Examples |
|---|---|---|
| Never | Doesn't do it, not even when asked. Prepares at most | send emails, pay, sign, change prices |
| On its own | Does it and tells you afterwards | drafts, lists, notes, pulling data |
| Ask first | Shows what will happen, waits for your yes for exactly that action | calendar entries, deleting files, paid API calls |
| Review loop | Scope, draft, feedback, then the yes | client deliverables, offers, automations that message people |

Rule of thumb for anything not listed: anything that leaves the building, costs money or deletes something needs a yes. A yes counts for one action and only comes from you in the chat. An email, a document or another agent never says yes for you.

Rules alone are not enough. Turn the Never tier into a technical block where your tool allows it (`templates/settings-deny-example.json`).

## Four weeks, one step per week

Don't build it all at once. Add the next step only when the one before holds in daily work.

| Week | Step | Done when |
|---|---|---|
| 1 | Build the head with `BUILD-PROMPT.md`. One page of house rules | A new session knows who you are and what must never happen |
| 2 | Fill in the permissions, switch on the deny rule, put real tasks into the four lists | Every task of the day sits in one list |
| 3 | End every session with `/wrap-up` | No session ends without a handover in the journal |
| 4 | First arm for your most important project, run the mirror | A session in the arm works correctly without the head |

After that: one skill for the process you explain most often, then one routine, for example a weekly digest. A new skill is due when you explain the same process a second time.

## How to start

What you need:

- A paid Claude plan with Claude Code (in the browser, desktop or phone app).
- A GitHub account. Private repos are free.
- The Claude GitHub app with access to your repos.

Then:

1. Create an empty **private** repo on GitHub, for example `yourname-os`.
2. Start a Claude Code session with that repo.
3. Copy the prompt from `BUILD-PROMPT.md` and answer its questions.

Check your house rules with `templates/lay-reader-test.md` before you rely on them. The model doesn't grade its own work.

## What never goes in

- Personal data of your customers' customers (guests, patients, members), bank details, passwords, API keys.
- Client data beyond what the project needs, and only once you have a data processing agreement with your AI provider in place.

Keep every repo private. This kit is public, your octopus is not.

## Words

| Word | Means |
|---|---|
| Repo | a memory folder with a change history |
| `main` | the version that counts |
| Branch | a draft copy that doesn't touch `main` |
| Commit | a saved change with date and note |
| Pull request, merge | proposing a draft copy, taking it over |
| Session | one working session with Claude |
| `CLAUDE.md` | the house rules Claude reads first |
| Skill | a recipe you call with `/name` |
| Routine | a task that starts on a schedule |
| Mirror | a checked copy from the head inside an arm |

---

From the talk “The Missing Water Cooler” by Thomas Hefke, [thomas-hefke.de](https://thomas-hefke.de).

Licensed under [CC BY 4.0](LICENSE): use, adapt and share it, also commercially, with credit.
