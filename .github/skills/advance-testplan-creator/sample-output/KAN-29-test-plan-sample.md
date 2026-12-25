# Test Plan — KAN-29: Advance skill practice story

> Status: **DRAFT — pending human review.** Not approved until a QA owner signs off.
> Ticket type: Story · Priority: Medium

## 1. Scope & Objectives
- **In scope:** Login for a registered user using email and password; successful navigation to the dashboard; rejection of a wrong email or password; and account lockout after repeated failed attempts.
- **Out of scope:** Registration, password recovery, MFA, and other authentication flows are not described in KAN-29 and are excluded unless the author confirms otherwise.
- **Objective:** Verify the stated login outcomes and, after the lockout rule and unresolved requirements are clarified, test the relevant boundaries, access controls, and supported environments.

## 2. Requirement Checklist
| Area | Requirement | Status | Finding |
|------|-------------|--------|---------|
| Functional | Clear user story / goal | ✅ | Registered user wants email/password login to access the dashboard. |
| Functional | Acceptance criteria are testable | ⚠️ | AC1–2 give observable outcomes; AC3 does not define “several” failed attempts or the lock response. |
| Functional | Happy path fully described | ✅ | Valid email and password lead to the dashboard. |
| Functional | Negative / error paths described | ✅ | Wrong email or password should show an error and keep the user on the login page. |
| Functional | Boundary & empty states | ❌ | Empty fields, malformed email, and the attempt immediately before/at/after lockout are unspecified. |
| Functional | State transitions / workflow steps | ⚠️ | Failed attempts and lockout are mentioned, but counter behavior and unlock/reset transitions are not. |
| Data & environment | Required test data specified or derivable | ⚠️ | Valid and invalid credentials are implied, but no test accounts or data setup are provided. |
| Data & environment | Environment / config / feature flags named | ❌ | No test environment, configuration, or flag is identified. |
| Data & environment | External dependencies & integrations listed | ❌ | Authentication services or other dependencies are not identified. |
| Data & environment | Preconditions / setup stated | ⚠️ | A registered user is implied; account setup and starting state are not specified. |
| Non-functional | Performance / load expectations | ❌ | No response-time or load expectations are given. |
| Non-functional | Security / authorization | ⚠️ | Lockout is required, but allowed roles, protected-dashboard behavior, and lockout security details are unspecified. |
| Non-functional | Accessibility expectations | ❌ | No accessibility requirements are provided. |
| Non-functional | Internationalization / localization | ❌ | Supported locales and translated-message expectations are not provided. |
| Non-functional | Audit / logging / observability | ❌ | Logging and monitoring expectations are not provided. |
| Cross-cutting | Impact on existing features | ❌ | Regression surface is not identified. |
| Cross-cutting | Backward compatibility / migration | ❌ | Compatibility or migration expectations are not stated. |
| Cross-cutting | Mobile / responsive / browser matrix | ❌ | Supported devices, viewports, and browsers are not stated. |
| Cross-cutting | Rollback / feature-flag behavior | ❌ | Rollback or feature-flag behavior is not stated. |
| Clarity | No ambiguous wording | ⚠️ | “Several failed attempts” is not measurable. |
| Clarity | Terms defined consistently | ⚠️ | “Wrong email” and “locked” need precise meanings and outcomes. |
| Clarity | Mockups / designs linked and match the text | ❌ | No design or mockup is linked. |

## 3. Gaps & Questions for the author
| # | Area | Finding (⚠️/❌) | Question to author |
|---|------|----------------|--------------------|
| G-1 | Lockout threshold and lock response | ⚠️ AC3 says “several” failed attempts. | What exact number of consecutive failures triggers a lock, what message/behavior should the user see, and does the threshold apply per account, device, or another scope? |
| G-2 | Attempt counter and state transitions | ⚠️ Counter/reset behavior is not described. | Which attempts count (wrong email, wrong password, or both)? When does the counter reset, and what happens to the count after a successful login? |
| G-3 | Unlock and recovery | ❌ No unlock behavior is specified. | How and when can a locked account be unlocked (time-based expiry, support/admin action, or another flow)? Is password recovery in scope? |
| G-4 | Test data and setup | ⚠️ Only a registered user is implied. | Can QA use provisioned active, unregistered, and lockable accounts, and how should each account be reset between runs? |
| G-5 | Boundary and input validation | ❌ Empty and malformed inputs are not covered. | What should happen for blank email/password, malformed email, whitespace, and maximum-length values? |
| G-6 | Environment and configuration | ❌ No environment or flags are named. | Which environment should QA use, and are any authentication, lockout, or feature-flag settings required? |
| G-7 | External dependencies | ❌ Dependencies are not identified. | Which identity, email, or other external services are involved, and what test doubles or dependency-failure behavior should be used? |
| G-8 | Preconditions | ⚠️ Account state and setup are unclear. | Must the account be active, verified, or in another state before login? Are there setup steps or prerequisites? |
| G-9 | Performance and load | ❌ No target is provided. | Are there response-time, throughput, or concurrent-login targets for login and lockout handling? |
| G-10 | Security and authorization | ⚠️ Roles and protected-resource behavior are unspecified. | Which roles may log in, should a user without a session be denied direct dashboard access, and what security requirements apply to lockout and error messages? |
| G-11 | Accessibility | ❌ No requirements are given. | Which accessibility standard or specific keyboard, focus, label, and error-announcement behavior should QA verify? |
| G-12 | Localization | ❌ Locale expectations are absent. | Which locales are supported, and should login and lockout errors be localized? |
| G-13 | Audit and observability | ❌ Logging expectations are absent. | Which successful logins, failures, and lockouts must be logged or monitored, and what sensitive data must not be recorded? |
| G-14 | Regression impact | ❌ Existing-feature impact is not identified. | Which existing login, session, or dashboard behaviors are in the regression scope? |
| G-15 | Compatibility | ❌ No compatibility expectations are given. | Are there backward-compatibility requirements for existing accounts, sessions, clients, or stored account data? |
| G-16 | Browser and responsive coverage | ❌ No matrix is supplied. | Which browsers, devices, and viewport sizes must be supported? |
| G-17 | Rollback and flags | ❌ Rollback behavior is absent. | Is this feature controlled by a flag, and what should happen to login and locked accounts if it is disabled or rolled back? |
| G-18 | Ambiguous wording | ⚠️ “Wrong email” can mean malformed or unregistered email. | Does “wrong email” mean a syntactically invalid address, an address with no account, or both? Should the error differ from a wrong password? |
| G-19 | Design reference | ❌ No mockup/design is linked. | Is there an approved login/error-state design that QA should use as the expected presentation? |

## 4. Test Scenarios
| ID | Priority | Type (pos/neg/boundary) | Scenario | Maps to (AC / gap) |
|----|----------|-------------------------|----------|--------------------|
| TS-1 | P0 | pos | Submit valid credentials for a registered user and verify navigation to the dashboard. | AC1 |
| TS-2 | P0 | neg | Submit the correct email with a wrong password; verify an error is shown and the user remains on the login page. | AC2 |
| TS-3 | P0 | neg | Submit an email that does not identify the registered account with a password; verify the AC2 error and login-page outcome. Confirm malformed-email behavior separately after clarification. | AC2, G-18 |
| TS-4 | P0 | boundary | Submit failed login attempts up to the agreed threshold; verify the account is locked at the specified attempt and the specified response is shown. | AC3, G-1 |
| TS-5 | P0 | neg | While the account is locked, attempt login with otherwise valid credentials and verify the approved locked-account behavior. | AC3, G-1, G-3 |
| TS-6 | P1 | boundary | Verify the behavior on the attempt immediately before the lockout threshold and whether a successful login resets prior failures. | AC3, G-1, G-2 |
| TS-7 | P1 | boundary | Verify blank fields, malformed email, whitespace, and maximum-length inputs against the author-approved validation behavior. | G-5, G-18 |
| TS-8 | P1 | boundary | Verify locked-account behavior after the approved expiry or unlock action, including whether login becomes possible and whether the counter is reset. | AC3, G-2, G-3 |
| TS-9 | P1 | neg | Without an authenticated session, navigate directly to the dashboard; verify the access result specified by the author. | G-10 |
| TS-10 | P1 | neg | Verify login eligibility and dashboard access for each role the author identifies as allowed or disallowed. | G-10 |
| TS-11 | P1 | pos | Verify login form operation and error announcement using the approved keyboard and accessibility expectations. | G-11 |
| TS-12 | P2 | pos | Repeat the core login and error scenarios on the approved browser/device/viewport matrix. | G-16 |
| TS-13 | P2 | boundary | Verify approved response-time/load targets and that required login, failure, and lockout events are observable without exposing sensitive data. | G-9, G-13 |
| TS-14 | P2 | pos | Verify login and error-message presentation in each supported locale. | G-12, G-19 |

Scenarios dependent on unanswered questions are **proposed coverage only**; expected results must be agreed before execution.

## 5. Test Data & Environment
- **Data:** Provisioned active registered account with valid credentials; wrong-password attempt; email not associated with the account; and a resettable account for lockout-threshold and unlock testing. Account lifecycle and test-data provisioning are pending G-3/G-4.
- **Environment / flags:** Not specified in KAN-29; confirm target environment, authentication dependency configuration, and any feature flags (G-6/G-7/G-17).
- **Roles / permissions:** Registered user is implied. Role matrix and direct-dashboard authorization expectations are pending G-10.

## 6. Risks & Assumptions
- **Assumptions made:** “Valid email and password” means credentials belonging to a registered account. “Wrong email” is treated as an email that does not identify that account; malformed input is kept as a separate clarification-dependent case. No lockout threshold or duration is assumed.
- **Risks:** AC3 cannot be verified as a precise boundary until the threshold, lock response, and unlock/reset behavior are defined. Missing environment, security, and test-data details may block execution or make results non-repeatable.

## 7. Entry / Exit criteria
- **Entry:** Human approval of this draft; clarified expected results for AC3 and required input boundaries; QA access to the agreed environment and provisioned/resettable test accounts.
- **Exit:** All approved P0 scenarios pass; approved P1/P2 scope is executed or explicitly deferred by the QA owner; failures are recorded; and no unresolved blocker remains for the agreed acceptance criteria.

## 8. Resource Allocation
- **Functional QA:** Owner and effort TBD.
- **Author / product owner:** Clarify G-1 through G-19 and approve expected behavior.
- **Engineering / environment support:** Confirm integrations, test configuration, account provisioning, and reset/unlock support; owners TBD.

## 9. Timelines, Sprint Details
- Sprint, execution dates, and delivery milestones were not included in the ticket; QA owner to confirm.

---
## HUMAN REVIEW GATE
- **I assumed:** Only the behavior explicitly stated in the story and acceptance criteria is committed scope; scenarios for unanswered requirements remain proposals.
- **I could not confirm:** Lockout threshold/duration/reset, exact error content, input validation, roles, test environment/data, integrations, non-functional targets, supported clients/locales, design, regression scope, compatibility, and rollback behavior.
- **Open questions blocking sign-off:** G-1 through G-19 above, especially the measurable lockout rule and account recovery/reset behavior.
- **Approve, or edit, before I write test cases / automation.**
