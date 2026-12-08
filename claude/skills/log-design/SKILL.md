---
name: log-design
description: Log design decisions and design learnings from this chat to the user's Notion page "Claude Session Design Decisions". Use when the user types /log-design, or right after a design or trade-off decision is made (architecture, libraries, testing approach, data model, infra, cost, UI direction).
---

Write this session's design decisions and learnings to Notion so the user can review them and resume the chat later.

## 1. Gather

Review the conversation, weighting the **most recent turns** most heavily: that is usually why the user called this. Earlier turns only matter if they hold a decision or learning not yet logged.

Collect two kinds of item:
- **Decisions**: something we chose (architecture, library, data model, infra, testing approach, UI direction).
- **Learnings**: design knowledge discussed even without a decision, e.g. cost models, trade-offs between approaches, rules of thumb with numbers.

Skip routine work (installs, file moves, Q&A with no design content). If there is nothing to log, say so and stop.

## 2. Find or create this session's page

Parent page: https://app.notion.com/p/42ea02d0c18c80af840bffd72f1e0934

Get the resume info with Bash: `echo "$CLAUDE_CODE_SESSION_ID"; pwd`.

Search the parent's child pages for one whose body contains this session ID.
- **Found**: fetch it, and add only items not already on it. Update the title if the session's topic has grown.
- **Not found**: create a child page.
  - **Title**: descriptive, no date: what the session was about, e.g. `Claim status updates: polling vs SSE, and cloud cost models`.
  - **Header** at the top of the body:
    - Date: today's date
    - Repo / folder: the `pwd` result
    - Resume: `cd <pwd> && claude --resume <session id>`
    - Summary: 1-2 sentences on what the session was working on

## 3. Write entries

Use these headings on the page: `## Decisions` and `## Learnings`.

Decision entry:
- **Decision**: what we chose
- **Why**: the reasoning
- **Alternatives**: what we rejected and why
- **Tradeoffs**: what we gave up

Learning entry: a bold one-line topic, then 1-4 bullets of the facts, with concrete numbers where discussed. Example:

**Cloud compute cost models**
- Serverless functions (e.g. Lambda): a per-request fee, plus run time, plus the DB or query cost behind each call. An API gateway in front adds its own per-request fee.
- Cloud hosting can be a fixed monthly server or pay-per-request (serverless).
- On-prem: cheaper over time, but a large upfront cost.
- SSE costs more than polling on serverless: each open connection keeps a function running and billing.

Keep entries short and specific. Use the user's numbers; don't invent figures.

## 4. Confirm

Reply with the page title, link, and a one-line list of what was added.
