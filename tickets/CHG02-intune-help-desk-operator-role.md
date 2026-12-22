# CHG02: Give the service desk the Intune Help Desk Operator role

| Field | Value |
| --- | --- |
| Type | Change (Normal) |
| Priority | P4 (Low) |
| Requested by | Younes, service desk |
| Approved by | Younes, IT lead, 21 Dec 2026 |
| Implemented by | 2nd line (Global Administrator) |
| Opened | 21 Dec 2026 |
| Jira | Not logged in Jira yet |
| Status | Closed (successful) |

## Reason
The helpdesk account can see devices in Intune, but Sync, Restart, Collect diagnostics and Delete are greyed out. 1st line needs to sync and restart devices and wipe leavers' laptops.

The helpdesk account could already read Intune because of its Entra role: Microsoft's Intune RBAC page lists the Entra Helpdesk Administrator role as read only in Intune.

## What changes
1. New Entra security group **SG-Intune-Helpdesk** (assigned membership), member: the helpdesk account.
2. Intune > Tenant administration > Roles > **Help Desk Operator** > Assignments > new assignment **"1st line service desk"**:
   - Admin group: SG-Intune-Helpdesk
   - Scope groups: All users, All devices
   - Scope tags: none

Intune roles are given to groups, not to single users, so the group is needed.

## Risk and impact
Medium. Help Desk Operator can run remote actions, including wipe, which deletes everything on a device. It can also assign existing apps and policies, but not create or edit them. No impact on users.

## Test plan
Signed in as the helpdesk account, open MF-PC01 in Intune. Sync and Restart should no longer be greyed out. Sync the device.

## Backout plan
Delete the "1st line service desk" assignment, or remove the helpdesk account from SG-Intune-Helpdesk.

## Implementation
1. Before: as the helpdesk account, MF-PC01 > ... > Remote actions: Restart, Sync, Collect diagnostics and Delete all greyed out.
2. Signed in to the Intune admin centre as the Global Administrator.
3. Groups > New group: SG-Intune-Helpdesk, Security, Assigned, member Younes Helpdesk. Intune showed "Group created".
4. Roles > Help Desk Operator > Assignments > Assign, as above. Intune showed "1st line service desk successfully created".
5. Test (as helpdesk, about 5 minutes later): Sync still greyed out.
6. Test again 20 minutes later: opening MF-PC01 as helpdesk gave "Not found" (error 404). This was not the role: the laptop had just re-enrolled and the old Intune record was gone (see T17).
7. Test next morning, as helpdesk: Sync and Run remediation enabled. Sync > Sync device: "Sync initiated. Sync will occur when the device is notified."

## Result
Test passed. The helpdesk account can run remote actions on devices. I did not record how long the role took to apply, only that it was not working after about 5 minutes and was working the next morning.

## Notes and lessons
- Least privilege: Help Desk Operator, not Intune Administrator, for day-to-day 1st line work.
- Wipe is in this role, so a real company might make a custom role without wipe, or ask for approval before every wipe.
- A role assignment is not always active straight away. Test it, don't assume it.

## Evidence
![Before: Restart greyed out for helpdesk](../screenshots/intune-helpdesk-before-role-restart-greyed.jpg)
![Group created](../screenshots/intune-sg-intune-helpdesk-created.jpg)
![Role assignment created](../screenshots/intune-role-help-desk-operator-assigned.jpg)
![After: helpdesk can sync](../screenshots/intune-helpdesk-sync-initiated.jpg)
