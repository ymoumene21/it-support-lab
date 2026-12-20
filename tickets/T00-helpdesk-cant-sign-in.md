# T00: Helpdesk admin can't sign in

| Field | Value |
| --- | --- |
| Type | Incident |
| Priority | P3 (Medium) |
| Reported by | Younes Helpdesk, IT |
| Opened | 18 Dec 2026 |
| Jira | IT-1 |
| Status | Resolved (Done) |

## Summary
The helpdesk admin account could not sign in to the Microsoft 365 admin centre: "Your account or password is incorrect".

## Steps taken
1. Checked the error: account or password incorrect.
2. Noticed the browser was autofilling the main admin's saved password into the helpdesk sign-in.
3. From the main admin account: Active users > Younes Helpdesk > Reset password, with change required at next sign-in.
4. Signed in with the temporary password, set a new one and registered MFA (Microsoft Authenticator).

## Root cause
The browser autofilled another account's saved credentials.

## Resolution
Admin password reset with a forced change at next sign-in. User signed in successfully.

## Notes and lessons
- Logged in Jira as a service request; it should have been an incident.
- Jira could not resolve tickets at first because the new site had no resolution values. Added Done, Won't do and Duplicate in Jira admin settings.
