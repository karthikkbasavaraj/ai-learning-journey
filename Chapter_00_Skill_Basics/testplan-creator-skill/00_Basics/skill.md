---
name: "test-plan-creator"
description: "Creates a test plan in the MSG Global Solutions company template from a PRD or requirement details. Use when the user asks to create, draft, or generate a test plan, test strategy, or QA plan for a feature, product, or API. Output is a PDF."
version: "1.0.0"
author: "Karthik Basavaraj"
license: "MIT"
tags:
  - testplan
---
# Test Plan Creator

## When to Use
- User shares a PRD/requirements and asks for a test plan
- "Create a test plan for X"

## Core Principles

1. Use only information the user provides.
2. Missing info → write "TBD" and list under Open Questions.
3. Follow the section order in `test-plan-template.md` exactly.

## Workflow
1. Read the PRD / input.
2. Fill each template section.
3. Add "Assumptions & Open Questions".
4. Run the checklist.
5. Export to PDF.

## Output
PDF, named `TestPlan_<Project>_v1.pdf`.

## Security
Mask emails, tokens, passwords, internal URLs, personal names.

## Checklist
- [ ] All sections present  - [ ] Nothing invented
- [ ] No sensitive data     - [ ] PDF generated