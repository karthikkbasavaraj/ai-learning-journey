# Test Plan — KAN-30: Reset forgotten password

> Status: **DRAFT — pending human review.** Not approved until a QA owner signs off.
> Ticket type: Story · Priority: Medium

## 1. Scope & Objectives
- **In scope:** A registered user requests a password reset link from the Forgot Password page, uses the link to set a new password, and is subject to link expiry.
- **Out of scope:** Other account recovery methods and authentication changes not specified in KAN-30.
- **Objective:** Verify the reset request, link-based password change, and expiry behavior once the expected outcomes, token rules, and password requirements are clarified.

## 2. Requirement Checklist
| Area | Requirement | Status | Finding |
|------|-------------|--------|---------|
| Functional | Clear user story / goal | ✅ | Registered user wants a password reset to regain account access. |
| Functional | Acceptance criteria are testable | ⚠️ | AC1–2 describe actions but omit confirmation/delivery and password rules; AC3 says “after some time” without a duration or expected expired-link outcome. |
| Functional | Happy path fully described | ⚠️ | Requesting a link and setting a new password are described, but email delivery, confirmation, and post-reset sign-in behavior are not. |
| Functional | Negative / error paths described | ❌ | Unknown email, failed delivery, invalid/reused link, and rejected password behavior are not specified. |
| Functional | Boundary & empty states | ❌ | Empty/malformed email, password boundaries, and just-before/at/after link expiry are unspecified. |
| Functional | State transitions / workflow steps | ⚠️ | Request, link use, password change, and eventual expiry are stated; token use count and reset/session transitions are not. |
| Data & environment | Required test data specified or derivable | ⚠️ | A registered email is required; resettable accounts and email test access are not specified. |
| Data & environment | Environment / config / feature flags named | ❌ | No environment, configuration, or feature flag is identified. |
| Data & environment | External dependencies & integrations listed | ❌ | Email delivery and any identity/reset-token service are not identified. |
| Data & environment | Preconditions / setup stated | ⚠️ | A registered user is implied; account status and setup/reset prerequisites are not stated. |
| Non-functional | Performance / load expectations | ❌ | No response-time or request-volume expectations are given. |
| Non-functional | Security / authorization | ⚠️ | A reset link is implied, but token protections, request abuse controls, user-enumeration behavior, and account/session security are unspecified. |
| Non-functional | Accessibility expectations | ❌ | No accessibility requirements are provided. |
| Non-functional | Internationalization / localization | ❌ | Supported locales and localized messages/emails are not specified. |
| Non-functional | Audit / logging / observability | ❌ | Reset request, completion, failure, and security-event logging expectations are not provided. |
| Cross-cutting | Impact on existing features | ❌ | Login, existing sessions, and password-management regression scope is not identified. |
| Cross-cutting | Backward compatibility / migration | ❌ | Compatibility expectations for existing accounts, password policies, or active sessions are not stated. |
| Cross-cutting | Mobile / responsive / browser matrix | ❌ | Supported browsers, devices, and viewports are not stated. |
| Cross-cutting | Rollback / feature-flag behavior | ❌ | Rollback or feature-flag behavior is not described. |
| Clarity | No ambiguous wording | ⚠️ | “After some time” is not measurable, and link/password outcomes are underspecified. |
| Clarity | Terms defined consistently | ⚠️ | “Reset link” and “set a new password” lack token validity/use and password acceptance definitions. |
| Clarity | Mockups / designs linked and match the text | ❌ | No design or mockup is linked. |

## 3. Gaps & Questions for the author
| # | Area | Finding (⚠️/❌) | Question to author |
|---|------|----------------|--------------------|
| G-1 | Request confirmation and email delivery | ⚠️ AC1 says a user can request a link but not what confirms success. | What should the page display after submission, when should the email arrive, and what should happen if delivery fails? |
| G-2 | Unknown email and privacy | ❌ Behavior for an unregistered email is absent. | Should the response be indistinguishable from a registered-email response to prevent account enumeration? What is the expected response? |
| G-3 | Link expiry | ⚠️ AC3 says “after some time.” | What is the exact expiry duration and time basis, and what message/action should an expired-link visit produce? |
| G-4 | Link/token validity | ❌ Token lifecycle is unspecified. | Is a reset link single-use? How should invalid, altered, already-used, or superseded links behave, and does requesting a new link invalidate earlier links? |
| G-5 | Password rules | ❌ No new-password acceptance policy is provided. | What minimum/maximum length, complexity, history, confirmation, and validation rules apply? |
| G-6 | Post-reset behavior | ❌ Sign-in and session effects are not described. | Should the new password be usable immediately, should the old password stop working, and are existing sessions or reset links revoked? |
| G-7 | Input validation | ❌ Empty and malformed email behavior is not stated. | What should happen for blank, malformed, whitespace-padded, and maximum-length email values? |
| G-8 | Test data and preconditions | ⚠️ Registered account is implied, but state/setup are unclear. | Which account states can request a reset, and can QA use resettable registered/unregistered accounts with controlled passwords? |
| G-9 | Environment/configuration | ❌ No environment or flags are named. | Which environment and reset/email configuration should QA use? |
| G-10 | External dependencies | ❌ Email/token services are not identified. | Which email delivery and identity/token services are involved, and how should QA access or simulate messages and delivery failures? |
| G-11 | Security and abuse protection | ⚠️ Security controls are not detailed. | What token entropy/transport protections, request rate limits, CAPTCHA or other abuse controls, and security expectations should be verified? |
| G-12 | Authorization/account status | ⚠️ Allowed account states and actors are unclear. | Can active, unverified, disabled, or locked accounts request a reset, and are any roles or restrictions applicable? |
| G-13 | Performance/load | ❌ No target is given. | Are there response-time, email-delivery, throughput, or concurrent-request targets? |
| G-14 | Accessibility | ❌ No requirements are given. | Which accessibility standard or keyboard, focus, form-label, and error-announcement behavior should QA verify? |
| G-15 | Localization | ❌ Locale requirements are absent. | Which locales must be supported for the page, messages, and reset email? |
| G-16 | Audit and observability | ❌ Logging expectations are absent. | Which request, delivery, completion, and failure events must be logged or monitored, and what data must be excluded? |
| G-17 | Regression/compatibility | ❌ Existing-flow impact is not described. | Which login, password-change, existing-account, and active-session behaviors are in scope for regression or backward compatibility? |
| G-18 | Browser/device coverage | ❌ No matrix is supplied. | Which browsers, devices, and viewport sizes should be supported? |
| G-19 | Rollback/feature flags | ❌ No rollback behavior is stated. | Is this flow controlled by a feature flag, and what should users see if it is disabled or rolled back? |
| G-20 | Design reference | ❌ No design is linked. | Is there an approved Forgot Password/reset page and email design for expected content and layout? |

## 4. Test Scenarios
| ID | Priority | Type (pos/neg/boundary) | Scenario | Maps to (AC / gap) |
|----|----------|-------------------------|----------|--------------------|
| TS-1 | P0 | pos | Submit a registered user's email on the Forgot Password page and verify the agreed request confirmation and delivery of a usable reset link. | AC1, G-1 |
| TS-2 | P0 | pos | Open a valid reset link, set an author-approved new password, and verify the reset completion and agreed subsequent sign-in behavior. | AC2, G-5, G-6 |
| TS-3 | P0 | boundary | Use a reset link at the agreed expiry boundary and verify that it is accepted before expiry and rejected after expiry with the approved response. | AC3, G-3 |
| TS-4 | P1 | neg | Submit an unregistered email and verify the response and email behavior specified by the author, including consistency with the registered-email response if required. | G-2 |
| TS-5 | P1 | neg | Attempt to use expired, malformed, altered, already-used, or superseded reset links; verify the approved failure behavior and that the password is unchanged. | AC3, G-3, G-4 |
| TS-6 | P1 | boundary | Verify password acceptance/rejection at the agreed minimum and maximum lengths and for each defined complexity/history rule. | AC2, G-5 |
| TS-7 | P1 | neg | Submit blank, malformed, whitespace-padded, and maximum-length email values; verify the agreed validation response and no unintended reset. | G-7 |
| TS-8 | P1 | boundary | Request multiple reset links and verify the agreed token invalidation, single-use, and replay behavior. | G-4 |
| TS-9 | P1 | neg | Verify reset-request behavior and access to the reset flow for account states and roles designated as eligible or ineligible. | G-8, G-12 |
| TS-10 | P1 | neg | Submit repeated reset requests and verify the author-approved rate limiting/abuse controls without leaking account existence. | G-2, G-11 |
| TS-11 | P1 | pos | Verify keyboard operation, focus order, labels, and accessible error/success announcements against the approved accessibility criteria. | G-14 |
| TS-12 | P1 | pos | Verify the reset page and reset email render correctly for each supported locale and device/browser combination. | G-15, G-18, G-20 |
| TS-13 | P1 | pos | After reset, verify old/new credential behavior and session/token revocation according to the agreed security policy. | AC2, G-6, G-11, G-17 |
| TS-14 | P2 | boundary | Verify agreed response-time/load targets and required audit/monitoring events for successful, failed, and repeated reset requests. | G-13, G-16 |

Scenarios dependent on unanswered questions are **proposed coverage only**; expected results must be agreed before execution.

## 5. Test Data & Environment
- **Data:** Registered account with known current password and access to its reset email; unregistered email; resettable account/token state; candidate new passwords covering approved policy boundaries. Provisioning and reset procedures are pending G-5/G-8/G-10.
- **Environment / flags:** Not specified in KAN-30; confirm target environment, email delivery integration/test inbox, token configuration, and any feature flags (G-9/G-10/G-19).
- **Roles / permissions:** Registered user is implied. Eligible account states and any role restrictions are pending G-12.

## 6. Risks & Assumptions
- **Assumptions made:** “Registered email” means an email associated with an eligible account; the reset link is delivered out of band (likely email, based on the link workflow) but delivery mechanism is unconfirmed. No expiry duration, token policy, or password policy is assumed.
- **Risks:** AC3 cannot be tested as a precise time boundary until the expiry duration and behavior are defined. Missing token security, email integration, privacy, and password rules can block repeatable execution and security sign-off.

## 7. Entry / Exit criteria
- **Entry:** Human approval of this draft; agreed expiry duration and expired-link behavior; agreed reset-token and password rules; QA access to an agreed environment, test inbox, and resettable accounts.
- **Exit:** All approved P0 scenarios pass; approved P1/P2 scope is executed or explicitly deferred by the QA owner; failures are recorded; and no unresolved blocker remains for the agreed acceptance criteria.

## 8. Resource Allocation
- **Functional QA:** Owner and effort TBD.
- **Author / product owner:** Clarify G-1 through G-20 and approve expected behavior.
- **Engineering / environment support:** Confirm email/token integration, test configuration, account provisioning, and test-inbox access; owners TBD.

## 9. Timelines, Sprint Details
- Sprint, execution dates, and delivery milestones were not included in the ticket; QA owner to confirm.

---
## HUMAN REVIEW GATE
- **I assumed:** Only the behavior explicitly stated in the story and acceptance criteria is committed scope; scenarios for unanswered requirements remain proposals.
- **I could not confirm:** Request confirmation, email delivery details, account-enumeration behavior, expiry duration, token lifecycle, password policy, post-reset/session behavior, eligible account states, security controls, environment/test data, non-functional targets, accessibility/localization, audit expectations, regression scope, supported clients, rollback behavior, or designs.
- **Open questions blocking sign-off:** G-1 through G-20 above, especially the expiry duration and behavior, token validity/reuse rules, and password acceptance rules.
- **Approve, or edit, before I write test cases / automation.**
