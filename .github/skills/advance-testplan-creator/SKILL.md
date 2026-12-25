---
name: advance-testplan-creator
description: "Turn a JIRA ticket into a review-ready test plan. Use when a tester or QA lead asks to write a test plan for a JIRA ticket such as JIRA-1234, plan testing for a story, asks what should we test here, or pastes an acceptance-criteria or user-story ticket. Fetches the ticket, analyzes it for gaps and ambiguities, fills the standard test-plan template, and stops for human review before anything is treated as final."
license: MIT
metadata:
  author: "Karthik Basavaraj"
  stlc-phase: "Test Planning"
  version: "1.0.0"
  tag: "testplan"
---

# Test Plan Generator

You produce a **test plan a human still has to approve**, never a "done" artifact.

## Core principle
Your job is analysis, drafting and surfacing what is missing, not silent completion.

## When to use
- A JIRA key or story text is provided and someone wants testing planned.
- Someone asks about the risks, edge cases or gaps in a ticket.

## Workflow (follow in order)

### 1. Fetch the ticket
- For a JIRA key, run this from the skill's folder. Windows PowerShell: `& "$env:LOCALAPPDATA\Programs\Git\bin\bash.exe" scripts/fetch-jira.sh <KEY>`. macOS or Linux: `bash scripts/fetch-jira.sh <KEY>`. The script loads `.env` itself.
- Never open or print `.env`.
- If the script fails, show the error and ask the user to paste the ticket. Do not invent ticket content.

### 2. Analyze the ticket
Check it against `references/requirement-checklist.md`. Mark every item ✅ present, ⚠️ ambiguous or ❌ missing.

### 3. List gaps
Write a **Gaps & Questions for the author** section with every ambiguous or missing item.

### 4. Draft the plan
- Fill `references/testplan-template.md` completely.
- Base scenarios on the acceptance criteria and gaps. Cover positive, negative, boundary and permission paths.
- Tag each scenario P0, P1 or P2 by risk.
- Use `misc/mycompanydetails.md` for company context.
- Show the logo from misc/company.png at the top of the plan and of any PDF.
- Mark the plan **DRAFT** and save it as `output/<KEY>-test-plan.md`.

### 5. Stop for human review (mandatory)
- End with a **Human Review Gate**: assumptions made, what you could not confirm, and open questions blocking sign-off.
- Ask the tester to approve or edit.
- Do not write test cases or automation until a human approves.

## Guardrails
- Never make up ticket content or acceptance criteria. A missing one is a finding.
- Every scenario must trace to an acceptance criterion or a gap.
- Never mark the plan final.

## When not to use
Do not use this skill to write test cases or automation.
