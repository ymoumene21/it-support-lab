# T18: Printer not working: Sarah Collins

| Field | Value |
| --- | --- |
| Type | Incident |
| Priority | P3 (Medium) |
| Reported by | Sarah Collins, Operations Manager |
| Opened | 22 Dec 2026 |
| Jira | Not logged in Jira yet |
| Status | Resolved |

## Summary
Sarah can't print from her PC. The print window shows an error code and the Print button is greyed out. In this lab I caused the fault on purpose by stopping the Print Spooler service on MF-PC01, because a stopped spooler is a common cause of "nothing will print" on a single PC. The lab has no physical printer, so I tested with Microsoft Print to PDF.

## Steps taken
1. Staging (on purpose, not a real fault): on MF-PC01, Sarah is not a local admin, so "Run as administrator" asked for admin credentials. The domain admin typed them in the UAC prompt. In that admin PowerShell: `Stop-Service Spooler -Force`.
2. As Sarah: Notepad, typed "Test print", Ctrl+P. The print window showed **"Your printer has experienced an unexpected configuration problem. 0x800706ba"** and "This app doesn't support print preview". The **Print button was greyed out**.
3. Checked the service in the admin PowerShell: `Get-Service Spooler | fl Name,Status,StartType` showed **Status Stopped, StartType Automatic**. Automatic means it should be running, so something stopped it.
4. Started it: `Start-Service Spooler`, then checked again: **Status Running, StartType Automatic**.
5. As Sarah: Ctrl+P again. Microsoft Print to PDF selected, no error, **Print button enabled**.
6. Printed the test page to PDF and saved it as T18-test-print. Checked from PowerShell: `dir C:\Users\sarah.collins\Documents` showed **T18-test-print.pdf, 33312 bytes, 22/12/2026 10:38**.
7. Closed the admin PowerShell so no admin window was left open on the user's PC.

## Root cause
The Print Spooler service was stopped (done on purpose for this test). Windows sends every print job through the spooler, so with it stopped no printer works, not even Print to PDF.

## Resolution
Started the Print Spooler service. Its start type was already Automatic, so it will also start after a restart. A test print to PDF worked.

## Notes and lessons
- 0x800706ba means "The RPC server is unavailable": the print window couldn't talk to the spooler service. A stopped spooler is the first thing to check.
- Check one PC or many: if every printer fails on one PC, look at that PC (spooler). If one printer fails for everyone, look at the printer or print server.
- 1st line needs admin rights on the PC to start a service. The user can't do it, which is correct.
- If the spooler keeps stopping by itself, a stuck print job is a common cause: stop the spooler, clear C:\Windows\System32\spool\PRINTERS, start it again. If it still stops, escalate to 2nd line. (Not needed here, so not tested.)

## Evidence
![Print error 0x800706ba, Print greyed out](../screenshots/t18-sarah-print-error-0x800706ba.jpg)
![Spooler Stopped, then Running](../screenshots/t18-spooler-stopped-then-running.jpg)
![Print window working again](../screenshots/t18-print-dialog-working.jpg)
![Test print saved as PDF](../screenshots/t18-test-print-pdf-saved.jpg)
