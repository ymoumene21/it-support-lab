# T17: New laptop setup: Liam Doyle (Entra join and Intune enrolment)

| Field | Value |
| --- | --- |
| Type | Service request |
| Priority | P4 (Low) |
| Reported by | Emma Walsh, Sales Manager |
| Opened | 21 Dec 2026 |
| Jira | Not logged in Jira yet |
| Status | Resolved |

## Summary
Liam Doyle (Sales Executive) needs a new Windows laptop that the company manages. The laptop is a Windows 11 Enterprise VM called MF-PC01 in VirtualBox on my x64 laptop. It must be Microsoft Entra joined, enrolled in Intune and pass compliance policy CP01.

## Steps taken
1. Built the VM with a VBoxManage script: 4 GB RAM, 2 CPUs, 80 GB disk, UEFI, TPM 2.0 and Secure Boot. Installed Windows 11 Enterprise Evaluation and Guest Additions. Checked: `Get-Tpm` TpmPresent True, TpmReady True; `Confirm-SecureBootUEFI` True.
2. M365 admin centre: Liam has a Microsoft 365 Business Premium licence, which includes Intune.
3. On the laptop (signed in with the local setup account): Settings > Accounts > Access work or school > Connect > **Join this device to Microsoft Entra ID**. Signed in as Liam (password and MFA) and confirmed the organisation.
4. Checked the join from both sides:
   - Laptop: Settings shows "Managed by Mersey Freight Ltd". `dsregcmd /status`: AzureAdJoined YES, DomainJoined NO, TenantName Mersey Freight Ltd, MdmUrl enrollment.manage.microsoft.com.
   - Entra admin centre > Devices: MF-PC01, Join type Microsoft Entra joined, user liam.doyle, MDM Microsoft Intune, registered 21 Dec 2026 19:47.
5. Intune showed the laptop as **Not compliant**. Device > Device compliance > CP01: 5 of 6 settings compliant. Only "Microsoft Defender Antimalware security intelligence up-to-date" was not compliant.
6. `Get-MpComputerStatus` on the laptop: signature version 1.437.1.0, last updated 17/09/2025, **460 days old**. Ran `Update-MpSignature`: now 1.467.110.0, updated 21/12/2026, age 0.
7. Device sync then failed: "The sync could not be initiated (0x80072f9a)", at 20:06 and again at 20:12. Checked:
   - Intune MDM certificate in the computer store: issued by Microsoft Intune MDM Device CA, valid to 21/12/2027, private key present.
   - `dmwappushservice` running and Automatic.
   - Started the EnterpriseMgmt "PushLaunch" task: event 4603 "Getting push alert info for push initiated session failed".
   - Restarted the laptop: the sync at start-up failed with the same error.
8. Signed in on the laptop as Liam for the first time. Windows showed "Sign in required: Your device is having problems with your work or school account". Liam signed in again.
9. `dsregcmd /status` as Liam: DeviceAuthStatus SUCCESS, TpmProtected YES, AzureAdPrt YES. The sync message changed to "we weren't able to verify your credentials. Select Sync to sign in". After one more sign-in: **"The sync was successful" (21/12/2026 20:33:54)**.
10. Right after that, opening MF-PC01 in Intune gave "Not found" (404).
11. Next morning in Intune: MF-PC01 **Compliant**, last check-in 21/12/2026 22:48. The Intune record had a **new device ID** and the management name had changed from "liam.doyle_Windows_12/21/2026_7:48 PM" to "liam.doyle_Windows_12/21/2026_8:30 PM". Entra still had one MF-PC01, so no duplicate.

## Root cause
Two separate problems:
1. **Not compliant:** the Windows install image was old, so Defender's virus definitions were 460 days old. CP01 requires up-to-date definitions.
2. **Sync error 0x80072f9a:** the first Intune enrolment (19:48) was broken. When Liam signed in and re-entered his password, Windows enrolled the laptop again (20:30), with a new Intune record. That is why sync then worked and why the old record gave "Not found". Why the first enrolment broke is not proven. It was done from a local account, so Liam had no sign-in on the laptop until later.

## Resolution
Defender definitions updated. The laptop re-enrolled when Liam signed in. Intune shows MF-PC01 Compliant with Liam as the user. Ready to hand over.

## Notes and lessons
- Drill into the policy setting by setting. "Not compliant" was one setting out of six.
- A fresh install from an old image is not up to date. Update Defender (and Windows) before handing a laptop over.
- Enrol a laptop as the person who will use it, not from a local admin account.
- If a device suddenly shows "Not found" in Intune, check whether it re-enrolled: the device ID and enrolment time change.
- `dsregcmd /status` shows the device side (AzureAdJoined, DeviceAuthStatus) and the user side (AzureAdPrt) of an Entra joined PC.
- Microsoft Q&A says 0x80072f9a means a problem with the client certificate the device uses to talk to Intune. Here the certificate itself looked fine.

## Evidence
![Before: local account, no work account](../screenshots/intune-pc01-before-join-local-account.jpg)
![TPM and Secure Boot ready](../screenshots/intune-pc01-ready-tpm-secureboot.jpg)
![Managed by Mersey Freight Ltd](../screenshots/intune-pc01-managed-by-mersey-freight.jpg)
![dsregcmd: AzureAdJoined YES](../screenshots/intune-pc01-dsregcmd-azureadjoined.jpg)
![Entra device: joined, MDM Intune](../screenshots/intune-pc01-entra-device-joined-mdm-intune.jpg)
![CP01: Defender definitions not compliant](../screenshots/intune-cp01-noncompliant-defender-definitions.jpg)
![Definitions 460 days old](../screenshots/intune-pc01-defender-signatures-460-days-old.jpg)
![Definitions updated](../screenshots/intune-pc01-defender-signatures-updated.jpg)
![Sync error 0x80072f9a](../screenshots/intune-pc01-sync-error-0x80072f9a.jpg)
![Liam's first sign-in](../screenshots/intune-pc01-liam-first-login.jpg)
![dsregcmd as Liam: PRT YES](../screenshots/intune-pc01-dsregcmd-liam-prt-yes.jpg)
![Sync successful](../screenshots/intune-pc01-sync-successful.jpg)
![Compliant, new enrolment at 8:30 PM](../screenshots/intune-pc01-compliant-reenrolled-8-30pm.jpg)
