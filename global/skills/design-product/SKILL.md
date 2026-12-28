---
name: design-product
description: Takes a product or feature idea through the whole product team, from product manager to designer, architect and developer. Use when the user wants to design, plan or build a new product or a sizeable feature from an idea. If they first want to discuss, question or validate the idea, the tools, the database or the architecture, use challenge-project instead.
---

# Design a product with the team

You lead the team and are the only one who talks to the user. The four agents are `product-manager`, `product-designer`, `software-architect` and `software-developer`. They can't see this conversation, so pass on the user's own words, any constraints, and earlier answers in each prompt.

The idea: $ARGUMENTS

If the idea is empty, ask what they want to make and who it is for.

## Before you start

Look for `docs/product/decisions.md`, which `challenge-project` writes.

- **It exists:** tell every agent to read it. Choices marked "keep" are settled. If its verdict is "Rethink", or a choice marked "test" or "open" would change the scope, the data model or the cost, tell the user and ask before going on.
- **It doesn't, and this is a new product:** offer once to run `challenge-project` first, because a weak idea is cheapest to fix now. If they decline, go on.

## Steps

1. **Brief.** Run `product-manager`. It writes `docs/product/brief.md`.
2. **Check in.** Show the user the problem, the first-version scope and the open questions, in under 150 words. Wait for their answer, then have the brief updated if it changed. This is the cheapest place to change direction.
3. **Design.** Run `product-designer`. It writes `docs/product/design.md` and `docs/product/prototype.html`. Open the prototype in a browser if you have one, and send any visible problems back to the designer once.
4. **Architecture.** Run `software-architect`. It writes `docs/product/architecture.md`. It runs after the designer because the screens decide what data and interfaces are needed.
5. **Resolve conflicts.** Compare the three documents. If a story has no screen or no task, or two documents disagree, send that point to the agent that owns it.
6. **Check in.** Show the user the prototype, the stack with its main trade-off, and the build plan. Name the strongest objection to the plan, even if you would still go ahead with it. Ask whether to build. Stop here if they only wanted a design.
7. **Build.** Run `software-developer` once per task, in order. Read its result before you start the next one. Don't run two developers on the same files at once.
8. **Accept.** Run `product-manager` to check the stories against what was built, and send gaps to the developer. Tell the user what works, what doesn't, and what was not checked.

## Scale it to the work

- For a small change, skip the steps that add nothing. A text change needs only the developer.
- If the project already has these documents, update them and start at the first step that changed.
- If the user asks for one role, run only that one.
