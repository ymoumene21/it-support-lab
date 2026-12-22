# T13: Access to the Finance shared folder: Sarah Collins

| Field | Value |
| --- | --- |
| Type | Service request |
| Priority | P3 (Medium) |
| Reported by | Sarah Collins, Operations Manager |
| Opened | 22 Dec 2026 |
| Jira | Not logged in Jira yet |
| Status | Resolved |

## Summary
Sarah needs the Finance folder (`\\MF-DC01\Finance`) for month-end. She gets "You do not have permission". Access to Finance needs approval from the Finance data owner. In this lab I played both the service desk and the approver.

## Steps taken
1. Signed in on MF-PC01 as Sarah (MERSEYFREIGHT\sarah.collins). File Explorer > This PC: only **Operations (O:)**, no F: drive. That is right for her groups: the mapped-drives GPO gives F: to SG-Finance and O: to SG-Operations.
2. Opened `\\MF-DC01\Finance`: **"Windows cannot access \\MF-DC01\Finance. You do not have permission to access \\MF-DC01\Finance."** The fault is real and matches the report.
3. On the DC, `Get-ADGroupMember SG-Finance`: Aisha Khan and Daniel Hughes only. The Finance share and its NTFS permissions are given to SG-Finance, so she needs to be in that group.
4. After approval: `Add-ADGroupMember SG-Finance -Members sarah.collins`. The group now lists Aisha Khan, Daniel Hughes and Sarah Collins.
5. Opened the share again straight away, while still signed in: **still Access denied**.
6. Asked her to sign out and in. The share was **still denied**. Checked instead of guessing:
   - `whoami /groups`: only **SG-Operations**. No SG-Finance.
   - `query user`: her session's logon time was **09:40**, before the change. `klist` showed a new Kerberos ticket from 09:54.
   - So she had not really signed out. The PC was locked and unlocked, which gets a new ticket but keeps the old Windows token.
7. Signed her out properly (`logoff`) and she signed in again.
8. This PC now shows **Finance (F:)** and Operations (O:). F:\ opens with no error (the folder is empty).

## Root cause
Sarah was not a member of SG-Finance, which is the group that has access to the Finance share. After adding her, the access only works from a new sign-in, because Windows builds the list of a user's groups (the token) at sign-in.

## Resolution
Sarah added to SG-Finance after approval. After a full sign-out and sign-in she has the F: drive and can open the Finance folder.

## Notes and lessons
- Give access through the group, not to the person directly. When she leaves, removing her from groups removes the access.
- After a group change, the user must **sign out and back in**. Locking and unlocking is not enough. `whoami /groups` shows what the current session really has.
- `query user` shows when the session started, a quick way to check whether someone really signed out.
- Get approval from the data owner before giving access to a team's files, and note it on the ticket.

## Evidence
![Before: only the O: drive](../screenshots/t13-sarah-this-pc-o-drive-only.jpg)
![Finance: You do not have permission](../screenshots/t13-sarah-finance-access-denied.jpg)
![DC: laptop joined, SG-Finance before](../screenshots/t13-dc-pc01-joined-sg-finance-before.jpg)
![Sarah added to SG-Finance](../screenshots/t13-dc-sarah-added-to-sg-finance.jpg)
![Still denied before signing out](../screenshots/t13-sarah-still-denied-before-signout.jpg)
![whoami /groups: SG-Operations only](../screenshots/t13-sarah-whoami-groups-operations-only.jpg)
![query user: session from 09:40](../screenshots/t13-sarah-query-user-logon-0940-same-session.jpg)
![After sign-in: F: and O: drives](../screenshots/t13-sarah-f-and-o-drives-after-signin.jpg)
![F: opens](../screenshots/t13-sarah-finance-f-opens.jpg)
