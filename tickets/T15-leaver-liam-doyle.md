# T15: Leaver: Liam Doyle

| Field | Value |
| --- | --- |
| Type | Service request |
| Priority | P3 (Medium) |
| Reported by | Emma Walsh, Sales Manager |
| Opened | 22 Dec 2026 |
| Jira | Not logged in Jira yet |
| Status | Resolved |

## Summary
Liam Doyle (Sales Executive) has left. His manager Emma Walsh asked for his access to be removed today, his email kept for the team, and his laptop returned and wiped.

## Steps taken
Done in this order so nothing is lost: lock the account first, keep the data, remove the licence last.

1. **Checked the account first** (Entra, as helpdesk): account enabled, 3 groups, 1 licence, no admin roles.
2. **Blocked sign-in** (helpdesk): Entra > Users > Liam Doyle > Edit properties > Settings > untick Account enabled > Save: "Successfully updated user". Account status: Disabled. The Helpdesk Administrator role could do this for a normal user.
3. **Revoked sessions** (helpdesk): ... > Revoke sessions > Yes: "Successfully revoked sign-in sessions for Liam Doyle". This signs him out of apps that were already open, not only new sign-ins.
4. **Wiped the laptop** (helpdesk, Intune): DESKTOP-SJ1MO00 > Wipe, both options left unticked so it is a full factory reset: "Wipe initiated". The laptop picked it up and showed "Resetting this PC 28%" at 07:46. The reset was slow (29% after about 10 minutes). By 08:45 it was back at Windows first-time setup ("Let's set things up for your work or school"), and Intune showed 0 devices: once a wipe is complete, Intune removes the device record by itself. (Intune listed two Wipe actions as Pending, although I clicked once.)
5. **Converted the mailbox to shared** (main admin): Microsoft 365 admin centre > Users > Liam Doyle > Mail > Convert to shared mailbox > Convert: "Mailbox has been converted". First tried in the Exchange admin centre, but its convert screen had no Confirm button. That browser session was signed in as helpdesk, which may be why (not proven).
6. **Gave his manager access** (main admin): Teams & groups > Shared mailboxes > Liam Doyle > Members > Add members > Emma Walsh: "Saved". Emma can open Liam's mailbox in Outlook.
7. **Checked his OneDrive**: 0 MB used, so there was nothing to hand over. OneDrive is kept for 30 days after the account is deleted.
8. **Removed his groups** (main admin): Manage groups > All Staff, APP-Adobe-Reader, Sales Team > Remove > Yes: "Saved". The page says distribution list changes can take up to an hour to show. Checked in Entra a few minutes later: "Not a member of any groups".
9. **Removed his licence** (main admin): Licenses and apps > untick Microsoft 365 Business Premium > Save changes: "Your changes have been saved". Licences free went from 13 to 14 of 25. This was done after step 5 on purpose: a shared mailbox under 50 GB needs no licence, but removing the licence from a user mailbox first starts a 30-day countdown, after which the mailbox is deleted.
10. **Equipment:** in this lab the only kit is the laptop VM. It is recorded in the [asset register](../lab/asset-register.csv) as returned, wiped and to be reissued, not disposed.

## Root cause
Not a fault. A standard leaver request.

## Resolution
Liam is locked out, signed out everywhere, out of all groups and unlicensed. His mail is in a shared mailbox that Emma Walsh can open. His laptop is wiped back to factory settings and recorded in the asset register as returned and ready to reissue.

## Notes and lessons
- Order matters: block, revoke, wipe, keep the data (shared mailbox, OneDrive), then remove the licence.
- Block sign-in alone does not end sessions that are already open. Revoke sessions as well.
- Do not delete the account straight away. A blocked account with a shared mailbox keeps the mail for the team and costs no licence.
- The leaver's laptop is Personal in Intune (see T22), but it is company kit, so Wipe is right. For a real personal device you would use Retire, which removes only company data.
- If a returned device is going to be thrown away, not reused: wipe it, record the disposal in the asset register, and send it to a licensed WEEE recycler that gives a certificate of data destruction. Keep the certificate with the asset record.

## Evidence
![Before: enabled, 3 groups, 1 licence](../screenshots/t15-liam-before-enabled-3-groups-1-licence.jpg)
![Groups before](../screenshots/t15-liam-groups-before.jpg)
![Helpdesk blocks sign-in](../screenshots/t15-helpdesk-blocks-sign-in-disabled.jpg)
![Helpdesk revokes sessions](../screenshots/t15-helpdesk-revoked-sessions.jpg)
![Wipe options left unticked](../screenshots/t15-helpdesk-wipe-confirm-options-unticked.jpg)
![Wipe initiated](../screenshots/t15-helpdesk-wipe-initiated.jpg)
![Laptop resetting](../screenshots/t15-pc01-resetting-this-pc-28.jpg)
![Laptop back at first-time setup](../screenshots/t15-pc01-wiped-back-to-setup.png)
![Intune: 0 devices after the wipe](../screenshots/t15-intune-0-devices-after-wipe.jpg)
![Mailbox converted to shared](../screenshots/t15-mailbox-converted-to-shared.jpg)
![Emma Walsh added to the shared mailbox](../screenshots/t15-shared-mailbox-emma-member.jpg)
![OneDrive empty](../screenshots/t15-onedrive-empty-0mb.jpg)
![Groups removed](../screenshots/t15-groups-removed-saved.jpg)
![Entra: not a member of any groups](../screenshots/t15-entra-not-member-of-any-groups.jpg)
![Licence before](../screenshots/t15-licence-before-business-premium.jpg)
![Licence removed](../screenshots/t15-licence-removed.jpg)
