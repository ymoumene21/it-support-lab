# T21: Can't reset own password (self-service reset not turned on)

| Field | Value |
| --- | --- |
| Type | Incident |
| Priority | P3 (Medium) |
| Reported by | Tom Price, Warehouse Supervisor |
| Opened | 20 Dec 2026 |
| Jira | IT-13 |
| Status | Resolved (Done) |

## Summary
Tom tried to reset his own password at aka.ms/sspr and got: "You can't reset your own password because password reset isn't turned on for your account."

## Steps taken
1. Reproduced it at aka.ms/sspr with Tom's account: same error.
2. Entra admin centre > Groups > SG-Finance > Members: only Aisha Khan and Daniel Hughes. Self-service password reset (SSPR) was set to "Selected: SG-Finance", so Tom was outside the pilot.
3. Tried to change the SSPR scope with the helpdesk account: Entra > Password reset showed **"You don't have access", error code 401**. Helpdesk Administrator and Authentication Administrator can't change the SSPR policy.
4. Replied to Tom with a workaround (call the desk for a reset after an identity check) and **escalated to 2nd line**: added the label `2nd-line` and an internal note listing checks 1 to 3. The ticket appeared in the "2nd line (escalated)" queue.
5. This was Tom's second password ticket in two days (see T04), so I raised problem PRB01 (IT-14).
6. 2nd line made change CHG01 (IT-15): SSPR enabled for all users.
7. Tom tried aka.ms/sspr again: **"Your password has been reset"**.

## Root cause
SSPR was only enabled for the pilot group SG-Finance. The Entra Password reset audit log showed Tom's attempt as a failure: "This user is not a member of the password reset users group."

## Resolution
SSPR enabled for all users through change CHG01. User reset his own password successfully.

## SLA
First response target 4h, resolution target 24h, both on office hours (Mon to Fri 09:00 to 17:00). Raised on a Sunday, so both clocks were due from Monday 09:00. Resolved the same day: both met.

## Evidence
![SSPR error for Tom](../screenshots/sspr-not-enabled-tom.jpg)
![Helpdesk account gets 401 on Password reset](../screenshots/sspr-settings-helpdesk-no-access.jpg)
![Audit log: not a member of the password reset group](../screenshots/sspr-audit-tom-not-in-group.jpg)
![Tom resets his own password](../screenshots/sspr-tom-reset-success.jpg)

## Notes and lessons
- When escalating, pass on what you already checked (exact error, group membership, what you tried and the error you got), so 2nd line doesn't start again.
- The Entra Password reset audit log gives the reason for every failed reset. Check it first next time.
- I first created the Jira ticket without a request type, and adding comments failed (404). Setting the request type to "Report a system problem" fixed it.
- I expected my first public reply to stop the "Time to first response" clock, but Jira stopped it when the ticket was resolved. Worth checking the SLA stop condition.
