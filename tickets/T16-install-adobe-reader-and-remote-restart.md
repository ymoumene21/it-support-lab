# T16: Install Adobe Acrobat Reader for Liam, then restart his laptop remotely

| Field | Value |
| --- | --- |
| Type | Service request |
| Priority | P4 (Low) |
| Reported by | Liam Doyle, Sales Executive |
| Opened | 22 Dec 2026 |
| Jira | Not logged in Jira yet |
| Status | Resolved |

## Summary
Liam needs Adobe Acrobat Reader to open customer PDFs. Staff are not local admins, so apps are pushed from Intune. I wanted 1st line (the helpdesk account) to be able to do this kind of request without a Global Admin, so I set it up in two parts: an admin adds approved apps once, and the service desk assigns them to people through a group. I also tested restarting the laptop from Intune.

## Steps taken
1. **Main admin, one-off setup:**
   - Intune > Apps > Windows > Add > Microsoft Store app (new). Searched for and picked Adobe Acrobat Reader DC (ADOBE INC., package XPDP273C0XHQH2). Install behaviour System, owner Mersey Freight IT, note "Approved app. 1st line assigns it to users on request (T16)". Saved with no assignment (created 22/12/2026 04:39).
   - Entra > Groups > New group: **APP-Adobe-Reader**, Security, Assigned membership, owner Younes Helpdesk, no members.
2. **Helpdesk, the actual request:**
   - As group owner, added Liam to APP-Adobe-Reader: "Member successfully added".
   - Acrobat Reader > Properties > Assignments > Edit > Required > added group APP-Adobe-Reader > Save: "Microsoft Store app (new) saved". So the Help Desk Operator role can assign apps.
   - Sync at 04:44: "Notifying device" Completed, but Policies and Applications stayed "Not started". The laptop had not checked in since the night before. That turned into T22 (BitLocker recovery, laptop rebuilt).
3. After the rebuild in T22, Liam's laptop showed up again as DESKTOP-SJ1MO00. Intune > device > All apps: Adobe Acrobat Reader DC, Resolved intent **Required install**, status "Waiting for install status" (06:54). I did not have to assign anything again, because the assignment is on the group, not on the device.
4. **Helpdesk, remote restart:** device > ... > Remote actions > Restart > Restart device: "Restart initiated. Restart will occur when the device is notified" (06:58). On the same menu, Delete is greyed out for helpdesk.
5. At 07:01 the restart was still "Pending" and the last check-in was 06:53. The laptop had not picked up the command. Asked Liam to sync from the laptop: Settings > Accounts > Access work or school > his account > Info > Sync.
6. Checked again at 07:20:
   - Laptop: Adobe Acrobat shortcut on the desktop, and a fresh desktop after the restart.
   - Intune > device: "Restart: Completed", Restart Complete at 07:02, last check-in 07:06.
   - Intune > Acrobat Reader: Device status Installed 1, Failed 0. Device install status: DESKTOP-SJ1MO00, liam.doyle, app version 26.003.

## Root cause
Not a fault. A standard software request. The restart waited because Intune only sends a command when the device checks in.

## Resolution
Acrobat Reader installed on Liam's laptop by Intune, assigned by 1st line through the APP-Adobe-Reader group. Remote restart done by 1st line from Intune. No Global Admin needed for the request itself.

## Notes and lessons
- Assign apps to a group, not to a device. When the laptop was rebuilt in T22, Acrobat was still assigned to Liam without anyone touching it.
- Splitting the work keeps 1st line safe: the admin decides which apps are approved; the service desk only adds people to the app's group.
- "Required" installs automatically. "Available" would put it in Company Portal for the user to install.
- A remote restart only happens when the device next checks in, so a laptop that is off or broken will not restart.

## Evidence
![Acrobat Reader added by admin](../screenshots/intune-app-acrobat-reader-added.jpg)
![APP-Adobe-Reader group, owner Helpdesk](../screenshots/intune-group-app-adobe-reader-owner-helpdesk.jpg)
![Helpdesk adds Liam to the group](../screenshots/intune-helpdesk-adds-liam-to-app-group.jpg)
![Helpdesk assigns Acrobat as Required](../screenshots/intune-helpdesk-assigns-acrobat-required.jpg)
![Helpdesk remote actions: Restart](../screenshots/t16-helpdesk-remote-actions-restart.png)
![Restart initiated](../screenshots/t16-helpdesk-restart-initiated.jpg)
![Restart completed](../screenshots/t16-helpdesk-restart-completed.jpg)
![Acrobat installed: 1 device, 0 failed](../screenshots/t16-intune-acrobat-installed-1.jpg)
![Device install status](../screenshots/t16-intune-acrobat-device-install-status.jpg)
![Acrobat on Liam's desktop](../screenshots/t16-pc01-acrobat-installed-desktop.jpg)
