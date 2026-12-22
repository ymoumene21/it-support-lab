# T22: BitLocker recovery screen, then Liam cannot sign in (MF-PC01)

| Field | Value |
| --- | --- |
| Type | Incident |
| Priority | P2 (High) |
| Reported by | Liam Doyle, Sales Executive |
| Opened | 22 Dec 2026 |
| Jira | Not logged in Jira yet |
| Status | Resolved (follow-up below) |

## Summary
Liam's laptop MF-PC01 (set up in T17) started on a BitLocker recovery screen. After the recovery key was entered, Windows kept showing "Sign in required" and Liam could not get in with his correct password. Intune could not reach the laptop either. The laptop was reset to a clean build, the old device records were removed, and it was enrolled again.

## Steps taken
1. 04:55: MF-PC01 started on "Enter the recovery key to get going again". The screen showed a Recovery Key ID.
2. As helpdesk in Intune: MF-PC01 > BitLocker recovery keys. The Key ID matched the one on the laptop's screen, so the key was the right one. BitLocker had been turned on by itself after the Entra join in T17, and the key was saved to Entra automatically.
3. The key was shown in Intune and typed on the laptop (first attempt failed because the Key ID was typed instead of the key). The laptop then started.
4. 05:50: Windows showed "Sign in required: Your device is having problems with your work or school account". Signing in with Liam's correct password came back to the same message, so Liam could not get to his desktop.
5. Intune (helpdesk): last check-in still 21/12/2026 22:48. Sent a Sync at 05:54: "Notifying device" Completed, but Policies and Applications stayed "Not started". The laptop was not talking to Intune.
6. Decided to rebuild instead of troubleshooting further: Liam needed a working laptop, and a clean rebuild was quicker. In VirtualBox, powered off MF-PC01 and restored the "Clean Win11" snapshot (Windows installed, local account, not joined).
7. Tried to delete the old record in Intune as helpdesk: **Delete was greyed out**. The Help Desk Operator role (CHG02) cannot delete devices, which is correct. Did it as the main admin instead:
   - Intune > MF-PC01 > Delete > Yes: "Delete initiated".
   - Entra > Devices > MF-PC01 > Delete > OK: the list showed 0 devices.
8. Started the clean laptop. Its clock showed the snapshot time (21/12 19:27), so ran `net start w32time` and `w32tm /resync /force`. The clock then showed 22/12/2026 06:32.
9. Ran `Update-MpSignature` to avoid the old-definitions problem from T17. The first run was stopped (the PowerShell window was closed), and the second run gave "Shutting down" (HRESULT 0x80041033). Skipped it and left Defender to update itself.
10. Connected Liam's work account from Settings > Accounts > Access work or school > Connect (signed in as Liam, password and MFA). Settings showed "Managed by Mersey Freight Ltd".
11. Checked from both sides:
    - Entra: DESKTOP-SJ1MO00, Join type **Microsoft Entra registered**, owner Liam Doyle, MDM Microsoft Intune, Compliant Yes, registered 22/12/2026 06:46.
    - Intune: DESKTOP-SJ1MO00, Managed by Intune, Ownership Personal, **Compliant**.

## Root cause
Not proven. BitLocker asks for the recovery key when the TPM no longer releases the key, usually because something about the start-up changed. After that, Windows could not use the laptop's sign-in keys either, and those are also kept in the TPM. The most likely cause is the VM's virtual TPM losing or changing its keys. This is a lab VM, so it may not happen the same way on a real laptop.

## Resolution
Laptop rebuilt from a clean image, old Intune and Entra records deleted, Liam's account connected again. Intune shows the laptop Compliant with Liam as the user.

**Follow-up:** I used the email box under Connect, not the "Join this device to Microsoft Entra ID" link. So the laptop is Entra *registered* (shows as Personal), not Entra *joined* like in T17, and its name is DESKTOP-SJ1MO00, not MF-PC01. It works for apps and remote actions, but a company laptop should be joined. To fix later: disconnect, rename to MF-PC01, and join with the link.

## Notes and lessons
- The BitLocker Key ID on the screen must match the Key ID in Intune before you give out a key. The Key ID is not the key.
- If the PC stops checking in to Intune and the user cannot sign in, a rebuild can be faster than chasing the fault. Delete the old Intune and Entra records first so you don't get duplicates.
- 1st line roles should not delete devices. Delete was greyed out for helpdesk, so an admin did it.
- On the Connect screen, the email box and the "Join this device" link do different things: registered (personal device) vs joined (company device). Check the Join type in Entra afterwards.
- After restoring a VM snapshot, fix the clock before joining it to anything.

## Evidence
![BitLocker Key ID matches in Intune](../screenshots/intune-bitlocker-key-id-matches.jpg)
![Sign in required after BitLocker recovery](../screenshots/t22-pc01-sign-in-required-after-bitlocker.jpg)
![Delete greyed out for helpdesk](../screenshots/t22-helpdesk-delete-greyed-out.png)
![Old Intune record deleted by admin](../screenshots/t22-intune-old-record-delete-initiated.jpg)
![Managed by Mersey Freight Ltd again](../screenshots/t22-pc01-managed-by-mersey-freight-registered.png)
![New Intune record, Compliant](../screenshots/t22-intune-new-record-compliant.jpg)
