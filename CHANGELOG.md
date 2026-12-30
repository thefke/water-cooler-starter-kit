# Changelog

## 2.1, December 30, 2026

New: [the Cowork mailbox](COWORK-MAILBOX.md). Claude Code in the cloud hands browser work to Cowork through a folder in Google Drive. Nothing else changed, your repos need no update.

## 2.0, December 23, 2026

Repaired:

- The example settings now also block forwarding, and they cover the tool names in the terminal and in code editors.
- The settings file doesn't count in a cloud session with more than one repo. Blocking the tools in the connector itself is now a fixed step.
- Prompt 1 pushes to `main`, before and after the questions. In version 1 your answers could get lost.
- The mirror script comes finished and tested. Scripts built from the old description could delete the name and description of a skill.
- An arm now really loads the shared rules, knows who you are, and has a place for its handovers. A weekly sync carries rules down and the status back up.
- Handing over an arm: a clean copy without history. Deleting the folder was not enough.
- "542 of 1,049 starts left no trace" was an estimate and is now called one. The delay of December 8 was about ten hours.

New:

- Start first: the README begins with the first evening and ends it with a test.
- Three finished skills: `/wrap-up`, `/task`, `/today`. Plus the morning brief as a routine.
- A filled example, a path without GitHub, a prompt for old chats and projects, monthly upkeep, help after mishaps.
- What I built after the first month, and how to decide what comes next for you.

### You built your head with version 1?

Start a session with your head and all your arms, and paste this:

```
Clone https://github.com/thefke/water-cooler-starter-kit into a temporary
folder, read only. Read CHANGELOG.md, BUILD-PROMPT.md, everything in skills/,
tools/ and templates/. Bring my repos up to version 2. No mail or
calendar work here.

In the head:
1. .claude/settings.json: take over every name from the example, deny and
   ask, both spellings. Keep what I have on top of it.
2. Replace tools/mirror/ with the kit's version and copy .gitattributes. Add
   the lines from my old mirror-list.txt that are not in the new one, and one
   line .claude/skills/[name]/ for each skill in my head that the arms have.
3. Compare my skill wrap-up with the kit's. Show me the differences and
   suggest what to take over. Add task and today. If I already have one with
   that name, compare it too.
4. about-me.md in knowledge/00-core/: add my time zone and take client names
   out, because every arm gets a copy now. permissions.md: take the wording
   from the gray box in templates/permissions-template.md and keep my own
   examples and exceptions. Move "What must never happen" and "What never
   goes in" from CLAUDE.md into it.
5. CLAUDE.md: add the three lines @knowledge/00-core/about-me.md,
   @knowledge/00-core/permissions.md and @knowledge/00-core/writing-style.md,
   each on its own.

For every arm in this session:
6. Add STATUS.md and the three @ lines from templates/arm-template.md.
7. Delete .claude/settings.json if it holds nothing but the old block for
   sending mail. If it holds more, add the head's deny and ask lines to it.
8. Run mirror.sh, then collect, then check. The last line must say "all
   copies match the head".

Show me the plan as a table first and wait for my yes. My own content stays.
Then commit and push every repo to main and check it there. At the end name
the arms that were not in this session, and tell me the clicks to block
sending in my mail connector.
```

## 1.0, December 17, 2026

First version, from the talk "The Missing Water Cooler".
