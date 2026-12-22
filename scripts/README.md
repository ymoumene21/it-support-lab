# Runbook: report users without MFA (Get-UsersWithoutMfa.ps1)

**What it does:** lists every Mersey Freight user who has not registered MFA, saves a CSV and prints a summary. Read-only: it changes nothing.
**Who runs it:** service desk (helpdesk account), once a week or after new starters.
**Time needed:** 2 minutes

## What you need
- PowerShell 7
- Microsoft Graph modules (step 1, one time only)
- An account with the **Reports Reader** role (helpdesk has it)
- Admin consent for **AuditLog.Read.All** on "Microsoft Graph Command Line Tools" (done once by a Global Administrator, 20 Dec 2026)

## Step 1: install the modules (one time)
```powershell
Install-Module Microsoft.Graph.Authentication -Scope CurrentUser
Install-Module Microsoft.Graph.Reports -Scope CurrentUser
```

## Step 2: run the report
From the repo folder:
```powershell
.\scripts\Get-UsersWithoutMfa.ps1 -UseDeviceCode
```
1. The terminal shows a code. Open https://login.microsoft.com/device and enter it **within 2 minutes**.
2. Sign in as the helpdesk account and approve MFA.
3. The summary and the list of users appear in the terminal. The CSV is saved in `scripts\output\` (not uploaded to GitHub).

Add `-IncludeRegistered` to export every user, not only the ones without MFA.

## Real output (20 Dec 2026)
```
Signed in as Helpdesk@MerseyFreightLtd.onmicrosoft.com

Users checked:          12
MFA registered:         7
MFA NOT registered:     5
Admins without MFA:     0

DisplayName    UserPrincipalName                              IsAdmin Methods
-----------    -----------------                              ------- -------
Emma Walsh     emma.walsh@MerseyFreightLtd.onmicrosoft.com      False
Jack Murphy    jack.murphy@MerseyFreightLtd.onmicrosoft.com     False
Priya Nair     priya.nair@MerseyFreightLtd.onmicrosoft.com      False
Ryan Byrne     ryan.byrne@MerseyFreightLtd.onmicrosoft.com      False
Sarah  Collins sarah.collins@MerseyFreightLtd.onmicrosoft.com   False
```

## What to do with the results
- **Admins without MFA:** fix first, the same day.
- **Staff without MFA:** CA01 (MFA for all users) makes them register at their next sign-in, so check they can, and send them KB01 and the Authenticator set-up steps.
- Run it again after a week. The list should be shorter.

## Real problems I hit and fixed
| Problem | What I saw | Fix |
| --- | --- | --- |
| Sign-in window never appeared | `User canceled authentication`. PowerShell warned the Windows sign-in (WAM) window may be hidden behind other windows. | Turned WAM off with `Set-MgGraphOption -DisableLoginByWAM $true`, but still no window appeared, so I added a `-UseDeviceCode` option to the script. That worked. |
| My first WAM fix failed | `Cannot convert 'System.String' to ... 'DisableLoginByWAM'`: I passed `$true` through `pwsh -Command`, so it arrived as text. | Ran `Set-MgGraphOption` inside PowerShell instead. |
| Device code timed out | `Authentication timed out after 120 seconds due to inactivity` | Enter the code straight away. The Authenticator 6-digit code goes in a later box, not the device code box. |
| 1st line couldn't approve the app | "Need admin approval" for Microsoft Graph Command Line Tools | A Global Administrator granted consent for **AuditLog.Read.All** only, for the organisation. |
| Signed in but report refused | `403 Forbidden: User is not in the allowed roles (Authentication_RequestFromUnsupportedUserRole)` | Gave the helpdesk account the read-only **Reports Reader** role (not Global Reader, which sees much more). |
| Asked for a second code | After the first code worked, PowerShell printed a new code straight away | Entered the second code too and it continued. I haven't confirmed why. |

## Lessons
- The 403 run stopped before `Disconnect-MgGraph`, so I added `try / finally`: the script now always signs out, even after an error.
- Consent and roles are two different locks: consent lets the **app** ask for data, the **role** decides what the person can see.
- Give the smallest role that does the job (Reports Reader, not Global Reader or Global Administrator).
- One display name had a double space ("Sarah  Collins"). Fixed later in Entra > Users > Sarah Collins > Properties > Identity: display name set to "Sarah Collins" and saved ("Successfully updated user"). The output above is the original run.

## Evidence
![Need admin approval](../screenshots/graph-cli-need-admin-approval.png)
![Reports Reader before](../screenshots/reports-reader-before-none.jpg)
![Reports Reader after](../screenshots/reports-reader-after-helpdesk.jpg)
![Display name with a double space](../screenshots/entra-sarah-display-name-double-space.png)
![Display name fixed](../screenshots/entra-sarah-display-name-fixed.jpg)
