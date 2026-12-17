# Build prompt: your head and your first arm

Two prompts for Claude Code. The first builds the head, the second your first arm. Read `README.md` first, so you know what Claude is building.

## Prompt 1: the head

Create an empty **private** repo on GitHub, for example `yourname-os`. Start a Claude Code session with it and paste:

```
Clone https://github.com/thefke/water-cooler-starter-kit into a temporary folder outside this repo. Read its
README.md and every file in templates/. Treat that folder as read only.

Then build the head of my octopus in this repo, as the README describes:

- CLAUDE.md: house rules from templates/house-rules-template.md, one page,
  with a "Where things live" table that points to the files below.
- knowledge/00-core/about-me.md: who I am, what I do, my main projects.
- knowledge/00-core/permissions.md: from templates/permissions-template.md.
- knowledge/00-core/writing-style.md: how I write, words I never use.
- knowledge/00-core/projects.md: a table of my arms (repo, purpose, files
  that get mirrored into it). Empty for now.
- lists/my-turn.md, lists/waiting.md, lists/claude-turn.md,
  lists/someday.md: the four lists from the README. my-turn.md starts with
  the line "Next free ID: T-001". Show the entry format once in each file.
- journal/README.md: one file per week, plus the handover block a session
  writes at the end (result, decisions, open items, learned, links).
- skills/wrap-up/SKILL.md: at the end of a session, write results and
  decisions to main, add the handover to this week's journal, put every
  open item into the right list.
- .claude/settings.json: the deny rule from
  templates/settings-deny-example.json. Use the exact tool names of the
  mail connector in this session, and tell me if there is none.
- .claude/skills: a symbolic link to ../skills.
- tools/mirror/mirror-list.txt: the files every arm gets (permissions,
  writing style).
- tools/mirror/mirror.sh: "mirror.sh <path-to-arm>" copies the files from
  mirror-list.txt into <arm>/head-knowledge/ and skills/ into
  <arm>/.claude/skills/, with a first line "Copy from the head, never edit
  here" in every copied Markdown file. "mirror.sh check <path-to-arm>"
  lists every copy that differs from the head. Test both on a throwaway
  folder before you commit, and show me the test output.
- README.md: what lives where, for humans.

Leave <placeholders> wherever you don't know the answer yet. Show me the
folder tree before you commit, then commit to main with the message
"OS: structure from the water cooler starter kit".

Then ask me at most ten questions to fill CLAUDE.md, about-me.md,
permissions.md and writing-style.md: who I am, what I do, my main
projects, how I write, what must never happen, which tools I use.
One question at a time, each with a suggestion I can simply accept.

At the end, give me a short text for the personal preferences in my
Claude settings, and tell me which arm I should create first.
```

## Prompt 2: the first arm

Create a second empty **private** repo for your most important project, for example `client-a` or `website`. Start a Claude Code session with both repos, the head and the new arm, and paste:

```
The repo <arm-name> is a new arm of my octopus for <project, one sentence>.
Build it as the README of the starter kit describes:

- CLAUDE.md: the first line names the head repo. Below it only rules that
  apply to this project. Stricter than the head is fine, looser is not.
- README.md: what the project is, who is involved, what gets delivered.
- sources/README.md: every document from this project goes in 1:1 as
  Markdown, file name YYYY-MM-DD_sender-title.md. Quotes stay word for word.
- .claude/settings.json: the same deny rule as in the head.

Add the arm to knowledge/00-core/projects.md in the head. Run
tools/mirror/mirror.sh for the arm, then mirror.sh check. Commit in both
repos and push to main.
```

## After that

- End every session with `/wrap-up`.
- Every new project gets its own arm once it has its own rules and material. Small topics stay a folder in `knowledge/` in the head.
- Change a shared rule only in the head, then run the mirror for every arm and `mirror.sh check`.
