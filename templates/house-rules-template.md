# House rules template

One page your AI reads before every conversation. Copy the gray box, fill in the brackets and paste it into the instructions of a ChatGPT or Claude project, or save it as `CLAUDE.md` in a Claude Code folder. Put it into the general settings of your account only if it should count in every chat. ChatGPT has a length limit there, a project takes more.

Keep it to one page. Details go into their own files, this page says where they are. A filled one: [the bike workshop](../examples/bike-workshop/CLAUDE.md).

```
# House rules: [Company or team]

## Who we are
[Two sentences: company, team, customers, what you sell. Who is "I" in these files.]

## How we write
- [Formal or casual, how you address customers.]
- [Length: e.g. "At most two short paragraphs before the point."]
- Never: [three phrases you hate, e.g. "We are thrilled", "Don't hesitate to reach out"].
- Sign-off: [exact sign-off].

## What must never happen
1. [e.g. No email goes out. You write a draft, I send.]
2. [e.g. No price that is not in the price file. If it's missing, ask.]
3. [e.g. No customer data with names in any tool we haven't approved.]

## What never goes in
[Bank details, passwords, keys, personal data of our customers' customers.]

## Where things live
| Topic | File or place |
|---|---|
| What you may do | permissions.md, or the part "Permissions" in these instructions |
| Prices, products | [file] |
| Open tasks | [file] |
| [Recurring process] | [skill file] |

## At the end of every session
Write results and open questions into [file]. The next session only knows what is in the files.
```

In a head repo built with [Prompt 1](../BUILD-PROMPT.md#prompt-1-the-head), the two sections "What must never happen" and "What never goes in" stand in `permissions.md`, because every arm gets a copy of that file.

Check it with the lay-reader test (`lay-reader-test.md` in this folder) before you rely on it.
