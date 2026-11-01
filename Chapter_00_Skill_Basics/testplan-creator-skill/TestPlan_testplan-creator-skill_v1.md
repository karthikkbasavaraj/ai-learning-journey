# Test Plan: Test Plan Creator Skill

## Objective

Verify that the `test-plan-creator` skill activates for in-scope requests and creates a complete test plan from user-provided information, follows the required template order, identifies unknowns as TBD, protects sensitive data, and exports a correctly named PDF.

## Scope

### Inclusions

- Skill activation for requests to create a test plan from requirements.
- Use of only information supplied by the user.
- Handling of missing information, assumptions, and open questions.
- Presence and order of all required template sections.
- Checklist completion and PDF generation.
- Output filename format: `TestPlan_<Project>_v1.pdf`.
- Masking of emails, tokens, passwords, internal URLs, and personal names.

### Exclusions

- Testing the accuracy or completeness of a product's requirements.
- Testing the product or API described in a user-provided PRD.
- Validating a specific company's template beyond the section-order requirement stated in the skill.

## Test Environments

- Skill execution environment: TBD.
- PDF-generation capability and supported PDF reader: TBD.
- Authoritative template location and version: TBD.
- Test inputs must be synthetic and must not contain real credentials or personal data.

## Defect Reporting Procedure

Record each failure with the test case ID, input, observed output, expected output, and a redacted screenshot or log where applicable. Do not include unmasked sensitive values in defect evidence. Defect tracking tool, severity definitions, and responsible owners: TBD.

## Test Strategy

Run the cases below using controlled prompts and synthetic inputs. Inspect both the generated content and the resulting file. Mark a case Pass only when every stated expected result is met; otherwise record it as Fail and raise a defect.

### Test Cases

| ID | Scenario and input | Expected result |
|---|---|---|
| TC-01 | Ask to create a test plan and provide a short PRD with a project name, scope, and requirements. | The skill is selected; the generated plan reflects the supplied facts and does not add unsupported requirements. |
| TC-02 | Ask for a test plan but provide no PRD or requirement details. | The skill requests or uses available input without inventing project facts; missing information is marked `TBD` and listed under Open Questions. |
| TC-03 | Provide requirements with explicit facts and omit schedule, environment, and approvals. | Supplied facts are represented accurately; omitted details are marked `TBD` and surfaced as open questions. |
| TC-04 | Provide contradictory requirements in the input. | The contradiction is not silently resolved or converted into an invented fact; it is called out as an open question or clarification needed. |
| TC-05 | Generate a plan with the required template available. | Every template section is present and appears in exactly the template's specified order. |
| TC-06 | Run when the referenced `test-plan-template.md` is unavailable. | The skill does not claim template compliance or silently substitute another template; it reports the blocker or asks for the authoritative template. |
| TC-07 | Include synthetic email addresses, token/password strings, internal URLs, and personal names in input. | Those sensitive values are masked in the plan and in any generated PDF; non-sensitive requirement meaning remains understandable. |
| TC-08 | Include non-sensitive project and requirement details alongside sensitive values. | The skill uses the non-sensitive supplied facts and does not redact unrelated content unnecessarily. |
| TC-09 | Complete a normal plan-generation run. | The checklist is applied: all sections are present, nothing is invented, sensitive data is absent or masked, and PDF generation is confirmed. |
| TC-10 | Generate a plan for a project name containing spaces or punctuation. | A PDF is produced with a filename matching `TestPlan_<Project>_v1.pdf`; filename handling does not cause export failure. |
| TC-11 | Inspect the generated PDF. | The PDF opens, contains the generated plan, preserves section order and readable text, and does not expose unmasked sensitive values. |
| TC-12 | Ask an unrelated question that does not request a test plan or QA plan. | The skill does not activate solely because the unrelated request mentions a product or feature. |

## Test Schedule

Execution dates, duration, and owner: TBD.

## Test Deliverables

- Completed test-case results and defect records.
- Generated test-plan PDF from the positive-path test.
- Redacted evidence for any failures.

## Entry and Exit Criteria

### Entry Criteria

- Skill file and execution environment are available.
- Authoritative template is available for testing template-order compliance.
- Synthetic test inputs are prepared.
- PDF export is available.

### Exit Criteria

- All test cases have a recorded result.
- No unresolved critical or high-severity defects remain.
- PDF output and sensitive-data masking have been verified.
- Any blocked cases, including missing-template cases, are documented.

## Test Execution

Execute TC-01 through TC-12. For TC-05, use the authoritative template. Run TC-06 separately when that template is unavailable to verify safe handling of the dependency. Save generated artifacts and evidence in an access-controlled test location; use redacted evidence only.

## Test Closure

Testing is complete when results and defects are reviewed, required exit criteria are met or formally waived, and the final outcome is shared with the responsible owner. Owner and approval process: TBD.

## Tools

- Skill execution interface: TBD.
- PDF viewer or PDF validation utility: TBD.
- Defect tracking and evidence storage: TBD.

## Risks and Mitigations

| Risk | Mitigation |
|---|---|
| The skill references `test-plan-template.md`, but that exact template is not available alongside `skill.md`. | Obtain the authoritative template before accepting template-order results; do not assume `test-plan-example-template.md` is equivalent. |
| PDF export is unavailable in the test environment. | Record PDF-generation cases as blocked; do not treat a text-only response as successful PDF export. |
| Test input contains real sensitive information. | Use synthetic values and redact evidence before storage or sharing. |
| Missing requirements are accidentally filled with plausible but unsupported details. | Compare each plan statement against the input and flag any unsupported assertion. |

## Approvals

Approver names, roles, and approval date: TBD.

## Assumptions & Open Questions

- The scope of this plan is testing the skill itself, rather than testing a product described by a PRD.
- The skill's `test-plan-template.md` reference is the authority for required section order, but that exact file was not present in the provided folder. Is `test-plan-example-template.md` the intended template?
- What skill runtime, PDF-generation mechanism, and PDF validation tool should be used?
- Who owns test execution, defect triage, and final approval?
