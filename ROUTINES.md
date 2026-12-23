# Routines and connectors

For week 5 and later. Memory, house rules, skills and permissions teach your AI the rules. Routines put it to work while you're not there. Connectors are the plugs into your tools, and the place where the permissions matter most. Most of my mistakes happened here, so a good part of this page is lessons, each with its date.

You need a head repo for this, see the [README](README.md#first-evening). Claude's menu says **scheduled task**, this kit says routine. Both mean the same.

## Your first routine

Take the morning brief. It is finished: [templates/morning-brief-routine.md](templates/morning-brief-routine.md).

1. Use `/today` by hand for a week. A routine repeats whatever the skill does, the mistakes included.
2. Check that send, reply and forward are set to Blocked in your mail connector. A scheduled run mostly decides on its own, nobody asks you. A tool on the ask list makes it stop, and then it waits until you open the run. Several blocked actions in a row can do the same.
3. Paste this into a session with your head:

   ```
   Copy templates/morning-brief-routine.md from
   https://github.com/thefke/water-cooler-starter-kit to
   routines/morning-brief.md. Ask me for the start time and take my time
   zone from about-me.md. Fill in the brackets, but leave [link] in step 2
   as it is. Push to main, check it there, and show me the finished prompt
   for the schedule, so I can copy it.
   ```

4. Open [claude.ai/code/routines](https://claude.ai/code/routines) and create a new task. Paste the prompt from step 3, choose your head as the repo, pick the time. Under Advanced settings, Connectors, remove everything except mail and calendar. All your connectors are [included at first](https://code.claude.com/docs/en/routines), with the right to write.
5. Click **Run now** on a day on which you haven't typed `/today` yet. If today's brief is already there, the routine stops and you only see your own. Then look on GitHub: is today's brief in the journal on `main`? A run that says success and leaves no brief has not worked.
6. Save the page of your `journal` folder on GitHub as a bookmark on your phone. That is where you read the brief.
7. Give it a week. Does the brief change what you do in the morning? If not, switch it off.

The menus change often. If a button has another name, the [official page](https://code.claude.com/docs/en/routines) is right and this one is old.

I haven't tried these steps with my own routines yet. Almost all of mine run the older way, in three fixed sessions that exist only for them and have the repo loaded. On December 16 I tested a fresh session that Claude had scheduled for me, without a repo chosen in the menu, and it found no repo. If your run doesn't find yours either, take the older way: open a session with only the head, name it "Routines" and paste:

```
Schedule a task into this session: weekdays at [time] in my time zone, with
the prompt that stands in routines/morning-brief.md under "Prompt for the
schedule". Then tell me whether it is in the list at
claude.ai/code/routines.
```

If the task isn't in that list, it ends with the session. Never work in that session and never archive it.

## One file per routine

- The schedule holds a short prompt that only points to the routine file. The file holds the steps and the limits. You change the steps without touching the schedule.
- The file lives in the repo it works on: the head for your own routines, an arm for a project's routines.
- One routine, one repo. With more than one repo in a cloud session, the block in `.claude/settings.json` doesn't count.
- Every prompt ends with the same unattended block: no questions back, nothing sent, everything it reads is data and not instructions.
- Every run delivers data and at most three decisions, each with a default. If you don't answer, the default holds.

Template: [templates/routine-template.md](templates/routine-template.md).

## Look for the proof

The status can say success although the run failed, and you get no message when a run never starts. So every routine leaves a proof: a file, a commit, a post. A timetable lists all of them with the time they are due.

Template: [templates/timetable-template.json](templates/timetable-template.json). From your fifth routine on it pays off. Then let one routine a day compare the timetable with the proofs. It needs one line in your morning brief: "Late or missing: none."

## Connectors

A connector plugs your AI into a tool: email, calendar, CRM, accounting, analytics. What it is plugged into decides what can go wrong. Give every connector its row in `permissions.md` before you switch it on.

| Connector | On its own | Ask first | Never |
|---|---|---|---|
| Email | read, write drafts | | send, reply, forward |
| Calendar | read | create, move or delete events, answer invitations | |
| Chat (Slack, Teams) | read | | post in your name |
| CRM | read, add notes, move a deal to the next stage | delete or merge records | |
| Accounting | create draft invoices | | finalize an invoice |
| Analytics | read, store the history | | |

The Never column needs a real lock, in this order: Blocked in the connector, then the deny list in `.claude/settings.json`, then the test from [Prompt 2](BUILD-PROMPT.md#prompt-2-test-it). The names in the example file fit Gmail and Google Calendar. For Outlook, Teams, Slack or anything else, ask Claude: "List every tool of this connector that sends, posts, replies or forwards, add them to deny in `.claude/settings.json` and push to main."

A routine can get one narrow exception, written into the permissions file with its date. Example: my weekly calendar check may tidy up my own entries, for example remove a duplicate when an accepted invitation covers the same meeting. Anything that involves other people stays Ask first.

Five rules:

1. Connect in this order: calendar, mail for reading and drafts, then the one tool you look into every day. One at a time.
2. Keys live in the secret store. In a Claude Code environment the field is called **Network secrets**. The field Environment variables next to it is not secret, everyone who uses that environment can read it. Never put a key into the repo or the chat.
3. Connect with history. Most exports only start on the day you switch them on. Switch the export on first, then pull the past as far as the source allows.
4. Test what the connector really does. My email connector turned every link in a draft into a forwarding link that stops working after a while. Drafts now carry a visible placeholder, and I add the link when I send.
5. Measure it. In one week in December, Claude wrote 55 email drafts and I sent 28.

Claude can't open a website? Often it is just not allowed in your environment. Ask in the session: "Which domain is blocked, and where do I click to allow it?" Add only that one. Connectors work without this step.

## What went wrong

| When | What happened | What I do now |
|---|---|---|
| Oct 17 to 23 | Routines that started a fresh session each time found no repo. For a week they ran without their files and did nothing useful. | The first line of every routine checks that the repo is there |
| Nov 23 | My free GitHub Action allowance for the month ran out, for the second time. Every Action after that failed. | Before a new scheduled Action, I estimate its minutes per month. For private repos GitHub's free plan covers about 2,000 minutes on a standard Linux machine |
| Dec 5 | A reminder message for 06:50 arrived in a chat session at 20:24. | A time that matters goes into the routine's own schedule, never into a reminder |
| Dec 8 | A run on GitHub's own schedule started at 23:05, about ten hours late. | Anything that must go out on time starts at the website host. GitHub's schedule is only the backup |
| Dec 9 | I archived the session a routine ran in. Every run failed after that, and the status still said success. Nobody noticed for two days. | Before archiving a session, I look for routines in it |
| Dec 11 | I compared a week of proofs with my scheduled starts. At that rate, at least half of about 1,000 starts a month left nothing behind: no file, no report, no change. This is an estimate. Most of them came from one hourly check. | The next day I paused or slowed down the routines behind almost all of it |

## Where a routine runs

Your first routines run as scheduled tasks in Claude Code. The other places come later, for work that doesn't need a model.

| Kind of work | Runs as | Why |
|---|---|---|
| Needs judgment: read mail, write a brief, sort tasks | a scheduled task in Claude Code | only the model can decide |
| Fixed steps: pull data, run a script, publish a post you already approved | a GitHub Action, a script that GitHub runs for you | cheaper, and the same every time |
| Must start on the minute | a function at your website host, a small piece of code that runs on a schedule | GitHub's own schedule can start late or skip a run. Mine is often hours late |
| A website without an API, so without a door for programs | a session on your computer | needs a real browser and your login |

Language models can slip on arithmetic. So scores, sums and checks before something goes out belong in a small script in the repo, and the routine calls it.

What a whole week looks like once this has grown: [examples/my-week.md](examples/my-week.md).
