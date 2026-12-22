# T20: Remote support with Quick Assist: Sarah Collins

| Field | Value |
| --- | --- |
| Type | Service request |
| Priority | P4 (Low) |
| Reported by | Sarah Collins, Operations Manager |
| Opened | 22 Dec 2026 |
| Jira | Not logged in Jira yet |
| Status | Resolved |

## Summary
Sarah asked IT to look at her screen while she showed me her print problem (T18). I connected to her PC (MF-PC01) with Quick Assist, which is built into Windows 11. I was the helper on my own laptop, and Sarah shared her screen.

## Steps taken
1. On MF-PC01, as Sarah: Start, searched "Quick Assist", opened it. It shows "Get help" with a box for a **security code from the assistant**.
2. On my laptop (the helper): opened Quick Assist, clicked **Help someone** and signed in with a Microsoft account. The helper has to sign in; the user sharing the screen does not.
3. Quick Assist gave me a short security code. The code was typed into Sarah's Quick Assist window and submitted.
4. Earlier, before the code was entered, a **User Account Control prompt for "Windows Firewall"** appeared on MF-PC01, asking for an admin user name and password. Sarah is not an admin, so she clicked **No**. I did not confirm what triggered it. The session still worked without it.
5. Session connected. On my laptop I could see Sarah's desktop (her Notepad "Test print" window). On her PC, Quick Assist showed **"Screen sharing on"** with a **Leave** button, so she could end it at any time.
6. My helper toolbar showed **"User is not in administrator mode"** and a **Request control** button. I stayed in view-only.

## Root cause
Not a fault. A request for remote help.

## Resolution
Remote screen-sharing session set up and working with Quick Assist, with the user's consent at each step.

## Notes and lessons
- Quick Assist needs the user to do something (type the code, allow sharing), so nobody can connect without them knowing. Always say who you are and what you will look at before asking for the code.
- Only ever give a code to someone you contacted through the service desk. Scammers use Quick Assist with fake "IT support" calls. Worth saying to users in KB05.
- "User is not in administrator mode" means that even with control, the helper can't answer UAC prompts on the user's side. For admin tasks, use a proper admin tool or ask 2nd line.
- In this lab I signed in as the helper with my personal Microsoft account. In a real company the helper signs in with their work account.

## Evidence
![Windows Firewall UAC prompt on the user's PC (clicked No)](../screenshots/t20-firewall-uac-prompt-denied.png)
![Helper view of Sarah's screen in Quick Assist](../screenshots/t20-quick-assist-helper-sees-sarah-screen.png)
