# T06: Suspicious email asking to change bank details

| Field | Value |
| --- | --- |
| Type | Incident (security) |
| Priority | P2 (High) |
| Reported by | Aisha Khan, Finance Manager |
| Opened | 19 Dec 2026 |
| Jira | IT-7 (priority was set to Highest by mistake; corrected to High, which matches P2, on 22 Dec 2026) |
| Status | Resolved (Done) |

## Summary
Email "URGENT: Updated bank details for invoice payment" asking Finance to pay an invoice to new bank details through a link.

## Steps taken
1. Asked the user: did you click the link, open an attachment or enter your password? Answer: no. Told her not to reply or forward it.
2. Exchange admin centre > Mail flow > Message trace: found one email from liam.doyle to aisha.khan, delivered, no other recipients.
3. User reported it with Report > Report phishing in Outlook.
4. Confirmed the report in Microsoft Defender > Actions & submissions > Submissions > User reported (classed as a threat).
5. Noticed audit logging was off and turned it on.

## Root cause
Phishing-style email (lab simulation).

## Resolution
Email traced and reported as phishing. Advised Finance to always confirm bank detail changes by phone with a known contact.

## Notes and lessons
- First message trace failed: the recipient must be a full email address.
- IT never signs in to a user's mailbox. Guide the user to report it, and check the rest from the admin side.
- If the user had entered her password: reset it, revoke sessions, check sign-in logs and inbox forwarding rules, and escalate to security.
