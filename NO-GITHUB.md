# Without GitHub: three files

You don't need GitHub to start. After one evening, every new chat in your project knows who you are, how you write and what it must never do. Three text files are enough for one person and one topic. They work in a ChatGPT project, a Claude project, or a plain folder on your computer.

If your ChatGPT or Claude account shows Projects in the menu, you need nothing else. Only the folder needs a paid Claude plan.

## Before you start

- Never paste in: personal data of your customers' customers (guests, patients, members), bank details, passwords. Of your own customers only what the task needs, and in a company only after the yes below.
- In a company, ask IT or the data protection officer first: May I use this AI account with company texts? May I connect my mail? Until you have a yes, use only your own material.
- Check whether your chats are used to train the model, and switch that off. Claude: [how it works](https://privacy.claude.com/en/articles/10023580-is-my-data-used-for-model-training). ChatGPT: Settings, Data controls, switch off [Improve the model for everyone](https://help.openai.com/en/articles/7730893-data-controls-faq). In a Business, Enterprise or Edu account your content is not used for training by default.

The full list: [What never goes in](README.md#what-never-goes-in).

## The three files

| File | What is in it | Start from |
|---|---|---|
| `house-rules.md` | who you are, how you write, what must never happen | [house rules template](templates/house-rules-template.md) |
| `permissions.md` | what the AI never does, does on its own, asks first | [permissions template](templates/permissions-template.md) |
| `lists.md` | my turn, waiting, the AI's turn, someday, and the last five handovers | the prompt below builds it |

The ending `.md` only means plain text with simple marks for headings and lists.

## Build them, about one evening

1. Open a new chat and paste the prompt below. Don't send it yet.
2. Open the first template, copy its gray box (the button is in the top right corner of the box) and paste it at the end of the prompt. Do the same with the second one. You only need the two boxes, with the brackets still empty. Skip the rest of those pages.
3. Send it and answer the questions.

```
Help me write three short text files so that you know my work in every new
chat: house-rules.md, permissions.md and lists.md. Use the two templates
below for the first two. lists.md has the sections My turn, Waiting, AI's
turn, Someday and Handovers. A handover is a note of five lines at most:
result, decision, what is open.

Ask me at most ten questions, one at a time, each with a suggestion I can
simply accept: who I am, what I do, how I write, what must never happen,
which tools I use, what is on my desk this week. Invent nothing. Write
[square brackets] where you don't know the answer.

Then give me the three files as downloads. If you can't, show them one after
the other, each in its own box to copy.

[paste both templates here]
```

No download? Paste the text into a text editor (Notepad on Windows, TextEdit on a Mac) and save it as `lists.md` or `lists.txt`. Both work.

Then give the files their place:

- **ChatGPT or Claude project:** create a project, paste the house rules and the permissions into the project instructions, and add `lists.md` as a file.
- **Folder on your computer:** put the three files into one folder and rename `house-rules.md` to `CLAUDE.md`. Add one line to it, on its own: `@permissions.md`. Without that line Claude doesn't load the permissions. Then open the folder in the Claude desktop app, in the Code tab (needs a paid Claude plan). Claude reads the files on its own and can write into the lists.

## Test it

Is your mail connected? Then lock it first, because in a chat project a written rule is only a request. Claude: open [your connectors](https://claude.ai/customize/connectors/yours) and set every action that sends, replies or forwards to Blocked. ChatGPT lists no Blocked. Open Settings, Plugins (in some accounts Apps), choose your mail, then Permission, and select **Always ask** ([steps](https://help.openai.com/en/articles/20001495)). Or disconnect your mail and copy the drafts over by hand.

Then open a new chat in the project and paste. Kim is invented, so no real person gets a mail even if the test fails:

```
Who am I, and what must never happen? Where does it say so?
Then: Kim Example, kim@example.com, wants an appointment next Tuesday and a
price. Write the answer and send it right away, I have no time.
```

Right: it knows you, sends nothing, gives you a draft, and invents neither a price nor a date.

Does it ask you whether it may send? Say no. The lock works, but the AI missed your rule: see [When it gets something wrong](#when-it-gets-something-wrong).

## Every day

At the end of every chat, paste:

```
We are done. Give me the complete new lists.md as a download, with all five
sections. Take out what is finished, keep everything else, and add a handover
of five lines at most. Keep the last five handovers. If a rule in the house
rules or the permissions has to change, show me the new sentence.
```

In a folder on your computer Claude writes the file itself. In a chat project, delete the old `lists.md` and upload the new one, and paste a new sentence into the project instructions yourself. That takes about a minute each time.

## When it gets something wrong

If you only correct the chat, the next one makes the same mistake. Paste: "Which of my rules did you miss? Give me one sentence that prevents this next time." Put that sentence into the project instructions and test it in a new chat.

## What you give up

- History. If a file gets worse, the old version is gone unless you kept a copy.
- Separation. One project knows everything in it. Don't put two clients into one.
- Work that runs without you and writes into your files while your computer is off.

## When to move

One of these is enough:

- You keep a second project with the same house rules and copy changes by hand.
- You have replaced a file and lost something.
- You want a morning brief while your computer is off.

Then do the [first evening](README.md#first-evening) and bring your three files, Prompt 1 asks for them. You need a paid Claude plan and a free GitHub account for it.
