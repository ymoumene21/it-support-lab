# IT Support Home Lab - Mersey Freight Ltd

A hands-on lab running first-line IT support for a made-up 10-person logistics company in Liverpool,
using **Microsoft 365 Business Premium**, **Microsoft Entra ID**, **Exchange Online**, **SharePoint**,
**Microsoft Defender** and **Jira Service Management**. All people and data are made up.

## What I set up

| Area | What I did |
| --- | --- |
| Accounts | 10 staff created (3 by hand, 6 by CSV bulk import, 1 through a new-starter ticket) with job title, department and manager |
| Least privilege | Separate helpdesk account with only the Helpdesk Administrator and Authentication Administrator roles for daily work |
| Groups | Security group `SG-Finance`, Microsoft 365 group `Sales Team`, distribution list `All Staff`, Teams team `Operations` |
| Mailboxes | Shared mailbox `accounts@` with Full Access and Send As given on manager approval |
| MFA | Security defaults replaced by Conditional Access policy `CA01 - Require MFA for all users`, with a break-glass admin excluded |
| Self-service password reset | Enabled for a pilot group (SG-Finance) and tested end to end with Microsoft Authenticator |
| SharePoint | Finance site shared with `SG-Finance` only; access requests go to the data owner |
| Security | Phishing report tested in Defender (User reported submissions); audit logging turned on |
| Windows and networking | Diagnosed a DNS fault with ipconfig, ping, nslookup and tracert; used Task Manager, Event Viewer and Services (Print Spooler) |
| Ticketing | Jira Service Management with custom request types (shared mailbox or site access, suspicious email) and resolution values |

## Priorities

| Lab | Jira | Meaning |
| --- | --- | --- |
| P1 | Highest | Business stopped |
| P2 | High | A team is stopped, or a security risk |
| P3 | Medium | One person affected |
| P4 | Low | A request or question |

## Tickets

| ID | Ticket | Type | Priority | Status |
| --- | --- | --- | --- | --- |
| [T00](tickets/T00-helpdesk-cant-sign-in.md) | Helpdesk admin can't sign in | Incident | P3 | Resolved (Done) |
| [T01](tickets/T01-new-starter-ryan-byrne.md) | New starter: Ryan Byrne | Service request | P4 | Resolved (Done) |
| [T02](tickets/T02-cant-open-outlook-or-teams.md) | Can't open Outlook or Teams | Incident | P3 | Resolved (Done) |
| [T03](tickets/T03-access-to-accounts-shared-mailbox.md) | Access to the accounts@ shared mailbox | Service request | P4 | Resolved (Done) |
| [T04](tickets/T04-forgotten-password.md) | Forgotten password | Incident | P3 | Resolved (Done) |
| [T05](tickets/T05-lost-phone-mfa-reset.md) | Lost phone: can't complete MFA | Incident | P2 | Resolved (Done) |
| [T06](tickets/T06-suspicious-email-reported.md) | Suspicious email asking to change bank details | Incident (security) | P2 | Resolved (Done) |
| [T07](tickets/T07-outlook-not-showing-new-email.md) | Outlook not showing new emails | Incident | P3 | Resolved (Done) |
| [T08](tickets/T08-access-to-finance-sharepoint-site.md) | Access to the Finance SharePoint site | Service request | P4 | Resolved (Won't do) |
| [T09](tickets/T09-deleted-file-onedrive.md) | Deleted an important file from OneDrive | Incident | P3 | Resolved (Done) |
| [T10](tickets/T10-wifi-connected-no-internet.md) | Connected to Wi-Fi but websites won't load | Incident | P3 | Resolved (Done) |
| [T11](tickets/T11-laptop-very-slow.md) | Laptop very slow | Incident | P3 | Resolved (Done) |

## Knowledge base

- [KB01: How to reset your own password](kb/KB01-reset-your-own-password.md)
- [KB02: How to restore a deleted file in OneDrive](kb/KB02-restore-deleted-file-onedrive.md)
- [KB03: Wi-Fi connected but websites won't load](kb/KB03-wifi-connected-no-internet.md)

## Real problems I hit and fixed

- Browser autofilled the wrong admin's password, so the helpdesk account couldn't sign in (T00).
- Jira couldn't resolve tickets because the new site had no resolution values; added them in admin settings (T00).
- Picked the wrong Entra role twice (Authentication Policy / Extensibility Administrator) before assigning Authentication Administrator, spotted from the permission error (T05).
- A user wasn't asked to re-register MFA because security defaults only challenge risky sign-ins; fixed with Conditional Access (T05).
- An unlicensed user couldn't be added to a distribution list because he had no mailbox (T02).
- Global Admin couldn't open a private SharePoint site until added as site admin (T08).
