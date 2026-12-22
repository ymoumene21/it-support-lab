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
| Self-service password reset | Piloted with SG-Finance, then rolled out to all users through a change request (CHG01) and tested |
| SharePoint | Finance site shared with `SG-Finance` only; access requests go to the data owner |
| Security | Phishing report tested in Defender (User reported submissions); audit logging turned on |
| Windows and networking | Diagnosed a DNS fault with ipconfig, ping, nslookup and tracert; used Task Manager, Event Viewer and Services (Print Spooler) |
| Ticketing | Jira Service Management with custom request types (shared mailbox or site access, suspicious email) and resolution values |
| PowerShell (Microsoft Graph) | Read-only script that reports users without MFA, run as the helpdesk account with least privilege (Reports Reader role, admin consent for one permission). See the [runbook](scripts/README.md) |
| AI and automation | Staff guide [Using Copilot safely](ai/copilot-safe-use.md) based on what the tenant really has (Copilot Chat with enterprise data protection), and a [Power Automate flow](ai/new-starter-flow.md): new starter form posts in Teams and raises a Jira ticket by email, tested end to end |
| ITIL in Jira | SLAs per priority on an office-hours calendar, a 2nd line queue, Problem and Change work types, one escalated incident, one problem record and one change request |
| On-prem Active Directory | Windows Server 2025 domain controller in VirtualBox with AD DS, DNS and DHCP, OUs by department, 10 staff accounts, security groups, Finance and Operations shares with NTFS permissions, a GPO that maps drives by group, an account lockout policy, and a Windows 11 laptop joined to the domain (T12, T13, T14). See the [build notes](lab/ad-domain-controller-build.md) |
| Intune | Windows 11 laptop Entra joined and enrolled in Intune, compliance policy CP01 checked setting by setting, the Intune Help Desk Operator role for the service desk through a group, an app pushed through a group that 1st line manages, a remote restart, and a BitLocker recovery that ended in a rebuild (T16, T17, T22, CHG02) |
| Leavers and assets | Leaver process done in order: block sign-in, revoke sessions, wipe the laptop from Intune, convert the mailbox to shared for the manager, remove groups, then remove the licence (T15). Kit tracked in an [asset register](lab/asset-register.csv) |

## Priorities and SLAs

SLA clocks run on office hours only (Mon to Fri, 09:00 to 17:00, UK bank holidays off). The resolution clock pauses while we wait for the customer.

| Lab | Jira | Meaning | First response | Resolution |
| --- | --- | --- | --- | --- |
| P1 | Highest | Business stopped | 30 minutes | 4 hours |
| P2 | High | A team is stopped, or a security risk | 1 hour | 8 hours (1 working day) |
| P3 | Medium | One person affected | 4 hours | 24 hours (3 working days) |
| P4 | Low | A request or question | 8 hours | 40 hours (5 working days) |

## ITIL basics (in my own words)

- **Incident:** something that worked has stopped working. Goal: get the user working again fast. Example: T21, a user can't reset his password.
- **Service request:** the user asks for something standard, and nothing is broken. Example: T03, access to a shared mailbox.
- **Problem:** the cause behind one or more incidents. Goal: find it and stop the incidents coming back. Example: PRB01, two password tickets from the same cause.
- **Change:** a planned change to a live system, with a risk, a test plan and a backout plan, approved before anyone touches it. Example: CHG01, SSPR for all users.

**Escalation:** if 1st line can't fix it (no permission or no skill), add the `2nd-line` label and an internal note with everything already checked. The ticket moves to the "2nd line (escalated)" queue.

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
| [T21](tickets/T21-cant-reset-own-password.md) | Can't reset own password (escalated to 2nd line) | Incident | P3 | Resolved (Done) |
| [PRB01](tickets/PRB01-repeat-password-tickets.md) | Repeat password tickets | Problem | P3 | Resolved (Done) |
| [CHG01](tickets/CHG01-enable-sspr-all-users.md) | Enable self-service password reset for all users | Change | P3 | Resolved (Done) |
| [T12](tickets/T12-account-locked-out.md) | Account locked out (found the source PC with event 4740) | Incident | P3 | Resolved |
| [T13](tickets/T13-access-to-finance-shared-folder.md) | Access to the Finance shared folder (group, then a real sign-out) | Service request | P3 | Resolved |
| [T14](tickets/T14-no-network-169-254-address.md) | Laptop has a 169.254 address (DHCP server off), then joined to the domain | Incident | P3 | Resolved |
| [T15](tickets/T15-leaver-liam-doyle.md) | Leaver: Liam Doyle (block, revoke, wipe, shared mailbox, licence) | Service request | P3 | Resolved |
| [T16](tickets/T16-install-adobe-reader-and-remote-restart.md) | Install Adobe Acrobat Reader and restart the laptop remotely (Intune) | Service request | P4 | Resolved |
| [T17](tickets/T17-new-laptop-setup-liam-doyle.md) | New laptop setup: Liam Doyle (Entra join and Intune) | Service request | P4 | Resolved |
| [T18](tickets/T18-printer-not-working-print-spooler.md) | Can't print: error 0x800706ba (Print Spooler stopped) | Incident | P3 | Resolved |
| [T20](tickets/T20-remote-support-quick-assist.md) | Remote support session with Quick Assist | Service request | P4 | Resolved |
| [T22](tickets/T22-bitlocker-recovery-then-cannot-sign-in.md) | BitLocker recovery screen, then can't sign in (laptop rebuilt) | Incident | P2 | Resolved |
| [CHG02](tickets/CHG02-intune-help-desk-operator-role.md) | Give the service desk the Intune Help Desk Operator role | Change | P4 | Closed (successful) |

## Knowledge base

- [KB01: How to reset your own password](kb/KB01-reset-your-own-password.md)
- [KB02: How to restore a deleted file in OneDrive](kb/KB02-restore-deleted-file-onedrive.md)
- [KB03: Wi-Fi connected but websites won't load](kb/KB03-wifi-connected-no-internet.md)
- [KB04: I can't print](kb/KB04-printer-not-working.md)
- [KB05: Share your screen with IT (Quick Assist)](kb/KB05-screen-sharing-with-it-quick-assist.md)
- [KB06: My account is locked out](kb/KB06-account-locked-out.md)

## Scripts

- [Get-UsersWithoutMfa.ps1](scripts/Get-UsersWithoutMfa.ps1): reports users who haven't registered MFA. First run found 5 of 12 users without MFA. [Runbook](scripts/README.md)

## Real problems I hit and fixed

- Browser autofilled the wrong admin's password, so the helpdesk account couldn't sign in (T00).
- Jira couldn't resolve tickets because the new site had no resolution values; added them in admin settings (T00).
- Picked the wrong Entra role twice (Authentication Policy / Extensibility Administrator) before assigning Authentication Administrator, spotted from the permission error (T05).
- A user wasn't asked to re-register MFA because security defaults only challenge risky sign-ins; fixed with Conditional Access (T05).
- An unlicensed user couldn't be added to a distribution list because he had no mailbox (T02).
- Global Admin couldn't open a private SharePoint site until added as site admin (T08).
- My first 2nd line queue filtered on the "Escalated" status, but the Incident workflow has no such status, so escalated incidents would never show. Changed the queue to also match the `2nd-line` label (T21).
- A Jira ticket created without a request type couldn't take comments (404) until I set the request type (T21).
- The helpdesk account got error 401 on the SSPR settings: 1st line roles can't change that policy, so the fix had to go to 2nd line (T21).
- Graph PowerShell as the helpdesk account: first "Need admin approval" (fixed with admin consent for one read permission), then 403 "User is not in the allowed roles" (fixed with the read-only Reports Reader role). See the [runbook](scripts/README.md).
- Power Automate couldn't list any Teams teams because the IT admin wasn't a member of the Operations team; added it as a member and used the team ID while membership synced. See the [flow write-up](ai/new-starter-flow.md).
- Most incidents T00 to T11 were logged in Jira as "Service request" because the "Get IT help" request type creates service requests.
- Domain controller promotion "failed" twice with "argument not recognized". `Get-ADDomain` showed the first run had already worked, so I was re-running it on a finished DC. See the [build notes](lab/ad-domain-controller-build.md).
- Thought I had deleted a GPO, but it was only the link under the OU. Relinked it.
- A new laptop showed Not compliant: Defender definitions were 460 days old because the install image was old. Updated them (T17).
- Intune sync failed with 0x80072f9a. A restart did not fix it. When the user signed in and re-entered their password, the laptop re-enrolled with a new Intune record and sync worked (T17).
- After giving the helpdesk the Intune Help Desk Operator role, remote actions were still greyed out a few minutes later. They worked the next morning (CHG02).
- The laptop started on a BitLocker recovery screen. The Key ID matched in Intune, so the key was right, but afterwards the user still couldn't sign in and the laptop stopped checking in. Rebuilt it from a clean snapshot, deleted the old Intune and Entra records as admin (Delete is greyed out for helpdesk) and enrolled it again (T22).
- When I reconnected the laptop I used the email box under Connect instead of the "Join this device" link, so it came back Entra registered (Personal), not joined. Still to fix (T22).
- A remote restart stayed "Pending" because the laptop had not checked in. A sync from the laptop picked it up (T16).
- Converting a leaver's mailbox to shared in the Exchange admin centre showed no Confirm button (that session was signed in as helpdesk). Did it from the Microsoft 365 admin centre as admin instead (T15).
- The domain's account lockout threshold was 0, so accounts could never lock. Set 5 tries and 15 minutes (T12).
- After adding a user to a group she still got Access denied, even after a "sign-out". `query user` showed the session was still the old one (the PC had only been locked). A real sign-out fixed it (T13).
