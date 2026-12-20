# CHG01: Enable self-service password reset for all users

| Field | Value |
| --- | --- |
| Type | Change (Normal) |
| Priority | P3 (Medium) |
| Requested by | Younes, service desk (from problem PRB01) |
| Approved by | Younes, IT lead, 20 Dec 2026 |
| Implemented by | 2nd line (Global Administrator) |
| Opened | 20 Dec 2026 |
| Jira | IT-15 |
| Status | Resolved (Done) |

## Reason
Permanent fix for problem [PRB01](PRB01-repeat-password-tickets.md): staff outside SG-Finance can't reset their own password.

## What changes
Entra admin centre > Password reset > Properties > Self service password reset enabled: **Selected (SG-Finance)** to **All**.

## Risk and impact
Low. No downtime. Staff who have not registered a reset method may be asked to register at next sign-in. All staff already use Microsoft Authenticator because of CA01 (MFA for all users).

## Test plan
Tom Price (not in SG-Finance) uses aka.ms/sspr and should get past the "not turned on" error.

## Backout plan
Set "Self service password reset enabled" back to Selected with SG-Finance. Takes under 2 minutes.

## When
Sunday 20 Dec 2026, outside office hours.

## Implementation
1. Approval recorded in Jira before any work.
2. Signed in as the Global Administrator (the helpdesk account gets error 401 on this page).
3. Checked Authentication methods first: 1 method required to reset.
4. Properties: changed Selected to All and saved. Entra showed **"Password reset policy saved"**.
5. Test: Tom used aka.ms/sspr and got **"Your password has been reset"**. Test passed, backout not needed.

## Evidence
![Before: Selected, SG-Finance](../screenshots/sspr-before-selected-sg-finance.jpg)
![After: All, policy saved](../screenshots/sspr-after-all-saved.jpg)
![Test passed](../screenshots/sspr-tom-reset-success.jpg)

## Notes and lessons
- Every change has a reason, a risk, a test plan and a backout plan written down before you touch anything.
- Before and after screenshots prove what changed.
- Next step: tell staff about [KB01](../kb/KB01-reset-your-own-password.md) now that everyone can use it.
