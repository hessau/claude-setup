---
name: "write-requirements"
description: "Builds a product requirements document (PRD) from an idea, notes, a transcript or existing code, asking only the questions that matter. Use to write, draft, expand or update requirements, a PRD, a spec or user stories."
---

# Write product requirements

Turn what the user has into requirements that a designer can design from, a developer can build from, and a tester can check, without coming back to ask what was meant.

The request: $ARGUMENTS

If there is nothing to work from, ask what they want to make and who it is for.

## 1. Gather

Read what the user gave you, then any `docs/product/` files, README and code that show what already exists. Keep three things apart as you read: what the user **said**, what you can **see** in the files, and what you are **guessing**. The document has to keep them apart too, because a guess that reads like a decision gets built.

If the request is a solution ("add a dashboard"), find the need behind it. If a claim about the market or a law matters, look it up and cite the page. If you can't, mark it as unchecked.

## 2. Ask, once

Ask at most five questions, in one message, and only those whose answer would change the scope, the data that is stored, the cost, or who the product is for. Give each a suggested answer, so the user can reply "yes to all". Common ones: who the first user is, what must be in the first version, what success looks like, and which limits are fixed (platform, budget, date).

Decide everything smaller yourself and record it as an assumption. If the user can't answer now, or says to just write it, use your suggested answers, record them as assumptions, and continue. Put the questions in your final message, so they still get asked.

## 3. Write

Save to `docs/product/brief.md`, unless the user names another place or already keeps requirements elsewhere. The product agents and `/design-product` read that file, so one document serves everyone. If it exists, update it and keep its numbers: never renumber or reuse an S, R, A or Q number, because other documents point to them.

Choose the first version before you write it. Must means the goal fails without it, so most first versions have three to five Must stories. Something useful that the goal survives without goes under Should or "Not in this version", even if every similar product has it.

Match the length to the product, because nobody checks a long document: about 400 words for a feature, 1,000 for a small app and 2,000 for a product with several roles or with money or health data. If you run over, cut scope before you cut clarity.

Use these sections, and leave out any that does not apply. If the request was only a line or two, say at the top that everything outside Constraints is a proposal.

- **Problem**: who has it, when it happens, what they do today, and what that costs them.
- **Target user**: one primary user, described by situation. List other roles only if they can do or see different things.
- **Goal and measure**: one outcome, how it is measured, and the target. If there is no known starting value, say so.
- **Constraints**: what the user already fixed, in their words.
- **Stories**: S1, S2 and so on, in priority order, each marked Must, Should or Could. Format below.
- **Rules and data**: the rules that apply across stories, numbered R1, R2: calculations, limits, permissions, states and who can change them. For each thing the product stores, say where it comes from, who can see it, and what happens when it is deleted.
- **Quality needs**: only those this product really has, such as speed, offline use, accessibility, languages, privacy or security. Each needs a number or a pass/fail test.
- **Not in this version**: what is left out, and why.
- **Dependencies and risks**: outside services, approvals, and privacy, legal and money risks, each with what happens if it goes wrong.
- **Assumptions**: A1, A2, each guess that matters and what changes if it is wrong. Group small default numbers into one entry.
- **Open questions**: Q1, Q2, each with the stories it affects and who can answer it. Only questions with no sensible default go here. If you assumed an answer, it belongs under Assumptions, not in both.

### Story format

```markdown
### S2. Split a bill unevenly (Must)
As someone who ate less than the others, I want to pay only for my part, so that I don't overpay.

- When the shares entered add up to the bill total, the app shows what each person owes.
- When the shares don't add up to the total, the app shows the difference and does not let the user finish.
- When a share is left empty, the app treats it as 0 and shows that person as paying nothing.
```

Write each criterion as "When <situation>, <what the product does>", one behavior per line. Cover the normal case, then only the failures likely in that story, such as nothing there yet, wrong input, a failed connection, no permission or doing it twice. Three to five lines is usually enough. Describe what the user can observe, not the screen layout or the technology, because those belong to the designer and the architect.

## 4. Check your own work

Before you hand it over, fix what you find:

- Could two people read a criterion and build different things? Replace words such as fast, easy, secure, relevant and "as needed" with a number, a list or an example.
- Does every story serve the goal, and does the goal have the stories it needs?
- Follow each thing the product stores from creation to deletion. Is a step missing? Someone who can create something usually needs to correct and remove it. Use the simplest way that works, or say it is left out.
- Do any two statements disagree?
- Is every number either from the user, from a source, or listed under Assumptions?

## 5. Hand over

In under 150 words, tell the user where the file is, what is in the first version, what you left out, and up to three questions: the unanswered ones, or the assumptions most likely to be wrong. Suggest one next step: `/find-requirement-gaps` for a second look, or `/design-product` to continue to design. Name only a command that is installed.

Never invent user research, quotes, metrics or market sizes.