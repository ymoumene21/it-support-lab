# T05: Lost phone: can't complete MFA

| Field | Value |
| --- | --- |
| Type | Incident |
| Priority | P2 (High) |
| Reported by | Tom Price, Warehouse Supervisor |
| Opened | 19 Dec 2026 |
| Status | Resolved (Done) |

## Summary
Tom lost his phone (iPhone 13) and can't approve sign-ins. The phone had Outlook and Teams signed in, so it is a security risk.

## Steps taken
1. Verified identity by call-back to the number on record and with his manager.
2. Entra admin centre > Users > Tom Price > Revoke sessions, so the lost phone is signed out of email and Teams.
3. Authentication methods: deleted the old Microsoft Authenticator (iPhone 13) and required MFA re-registration.
4. User was not asked to set up MFA again at sign-in (see notes).
5. Turned off security defaults and created Conditional Access policy CA01 requiring MFA for all users, with the main admin excluded as a break-glass account.
6. User then registered Microsoft Authenticator on the new phone and signed in.

## Root cause
Lost device.

## Resolution
Sessions revoked, old MFA method removed, new device registered.

## Notes and lessons
- The Helpdesk Administrator role can't reset MFA. Gave the helpdesk account the Authentication Administrator role. First picked Authentication Policy Administrator, then Authentication Extensibility Administrator by mistake; spotted it from the "you don't have permission" message and corrected it.
- Security defaults only challenge MFA on sign-ins Microsoft sees as risky, so the user was not prompted to re-register. Conditional Access makes MFA required on every sign-in.
- In a real company: wipe or lock the device in Intune if it is company-owned, issue a Temporary Access Pass so the user can register the new phone, and check the sign-in logs for suspicious activity.
