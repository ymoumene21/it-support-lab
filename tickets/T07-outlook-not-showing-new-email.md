# T07: Outlook not showing new emails

| Field | Value |
| --- | --- |
| Type | Incident |
| Priority | P3 (Medium) |
| Reported by | Chloe Evans, Office Administrator |
| Opened | 20 Dec 2026 |
| Status | Resolved (Done) |

## Summary
Chloe is expecting an email from Liam ("Delivery schedule") and can't see it.

## Steps taken
1. Admin centre > Health > Service health: Exchange Online healthy, so not a Microsoft outage.
2. Message trace from liam.doyle to chloe.evans: delivered.
3. Checked Outlook on the web: the email is in the inbox, so the mailbox is fine.
4. Next steps for desktop Outlook: Send/Receive, check it shows Connected, restart Outlook, Office Quick Repair, then recreate the Outlook profile.

## Root cause
Mailbox fine; any issue would be local to desktop Outlook.

## Resolution
Email confirmed delivered and visible in Outlook on the web.

## Notes and lessons
- Check the quick things first next time: the Focused/Other tabs, Junk and inbox rules.
