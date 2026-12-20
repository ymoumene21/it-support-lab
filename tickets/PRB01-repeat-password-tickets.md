# PRB01: Repeat password tickets (self-service reset only on for the pilot group)

| Field | Value |
| --- | --- |
| Type | Problem |
| Priority | P3 (Medium) |
| Raised by | Younes, service desk |
| Opened | 20 Dec 2026 |
| Jira | IT-14 |
| Status | Resolved (Done) |

## Summary
The same user needed the service desk for a password twice in two days. Fixing each incident helped him on the day, but nothing stopped it happening again.

## Linked incidents
| Ticket | Jira | What happened |
| --- | --- | --- |
| [T04](T04-forgotten-password.md) | IT-5 | Forgotten password, reset by the helpdesk (19 Dec) |
| [T21](T21-cant-reset-own-password.md) | IT-13 | Tried to reset his own password, SSPR not turned on (20 Dec) |

In Jira the problem is linked with the "Problem/Incident" link type: IT-14 **causes** IT-5 and IT-13.

## Investigation
1. Entra > Password reset > Properties: "Self service password reset enabled" = **Selected**, group **SG-Finance**.
2. SG-Finance has 2 members (Aisha Khan, Daniel Hughes). The other staff can't reset their own password.
3. Password reset audit log: Tom's attempt failed with "This user is not a member of the password reset users group."

## Root cause
SSPR was left at the pilot scope (SG-Finance) after the pilot was tested in T04. Every forgotten password outside Finance turns into a service desk ticket.

## Workaround
Service desk resets the password after an identity check (call-back to the number on record).

## Permanent fix
Change [CHG01](CHG01-enable-sspr-all-users.md) (IT-15): enable SSPR for all users. Done and tested on 20 Dec 2026.

## Notes and lessons
- An incident fixes the user today; a problem record finds the cause so it doesn't come back.
- I did not link T00 (browser autofilled the wrong password) or T05 (lost MFA phone). They are sign-in tickets too, but have different causes, and SSPR would not have fixed them.
