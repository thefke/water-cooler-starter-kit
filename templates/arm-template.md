# Arm template: three files

An arm is one repo per project. These are the three files every arm starts with. Fill in the [square brackets].

## 1. CLAUDE.md

The three lines with `@` load the shared rules into every session. Without them the copies lie in the folder and nobody reads them. They must stand on their own, not in a code block.

```
# [Project], an arm of [yourname-os]

Who I am and the shared rules, copied from the head:

@head-knowledge/about-me.md
@head-knowledge/permissions.md
@head-knowledge/writing-style.md

## Rules that only count here
- [e.g. This client is addressed formally.]
- [Stricter than the shared rules is fine, looser is not.]

## Where things live
| Topic | File |
|---|---|
| What this project is | README.md |
| Where we stand, open tasks, handovers | STATUS.md |
| Original documents | sources/ |

Never edit anything in head-knowledge/. Those are copies. If a shared rule
is wrong, note it under "For the head" in STATUS.md.
```

## 2. README.md

```
# [Project]

- What it is: [one sentence]
- Who is involved: [name, role]
- What gets delivered: [thing, date]
- What is not part of it: [one line that saves an argument later]
```

No prices and no contracts here. They stay in the head.

## 3. STATUS.md

`/wrap-up` and `/task` write into this file. `mirror.sh collect` copies it to the head as `arms/[project].md`, so the head knows what is open everywhere.

```
# Status: [project]

Next free ID: [ABC]-001

## Now
[Three sentences: where we stand, what is next, what is stuck.]

## My turn
Format: `- [ ] ID task | due YYYY-MM-DD | next: a step I can do without thinking`

## Waiting
Format: `- [ ] ID who owes what | last contact YYYY-MM-DD | next: when and how I ask again`

## Claude's turn
Format: `- [ ] ID task | due YYYY-MM-DD or – | next: first step`

## Someday
Format: `- [ ] ID idea | noted YYYY-MM-DD`

## For the head
[Rules that should count for all projects. The weekly sync, Prompt 5, takes them over.]

## Handovers

## Done
```

Every arm has its own letters in front of the number, so two repos never give out the same ID.
