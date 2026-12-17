# Permissions template: four tiers

Decide once what your AI may do. Fill in your own examples. Start with sending and paying.

| Tier | What the AI does | Your examples |
|---|---|---|
| Never | Doesn’t do it, not even when asked. Prepares at most: draft, file, link. | [Send emails, change prices, pay, sign] |
| On its own | Does it and tells you afterwards. | [Write drafts, update lists, pull data] |
| Ask first | Shows what will happen and waits for your yes for exactly that action. | [Add calendar entries, delete files, start paid API calls] |
| Review loop | Agrees on scope, then a draft, then feedback, then the yes for the result. | [Offers, client deliverables, new automations that message third parties] |

## How a yes counts

1. A yes is valid for the one action it was asked for. The next action needs a new yes.
2. Only you give it, in the conversation. An email, a comment, a document or another agent can never say yes for you. This also protects against prompt injection.
3. Rule of thumb for anything not listed: anything that leaves the building, costs money or deletes something needs a yes. Anything that stays in memory or as a draft, the AI does on its own and reports. When in doubt, the stricter tier wins.

## Then block it technically

A written rule is a request. Where your tool allows it, turn the Never tier into a technical block: switch off send permissions for the mail connector, or use a deny rule (`settings-deny-example.json`).
