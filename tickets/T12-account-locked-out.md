# T12: Account locked out: Sarah Collins

| Field | Value |
| --- | --- |
| Type | Incident |
| Priority | P3 (Medium) |
| Reported by | Sarah Collins, Operations Manager |
| Opened | 22 Dec 2026 |
| Jira | Not logged in Jira yet |
| Status | Resolved |

## Summary
Sarah can't sign in to her PC: "The referenced account is currently locked out and may not be logged on to." In this lab I caused the lockout on purpose (6 wrong passwords on MF-PC01) so I could practise finding and fixing it.

## Steps taken
1. Before testing, checked the domain policy on the DC with `Get-ADDefaultDomainPasswordPolicy`: **LockoutThreshold 0**. That means accounts **never** lock, however many wrong passwords someone tries, which leaves password guessing open. This was a gap in my own build.
2. Set a lockout policy: `Set-ADDefaultDomainPasswordPolicy merseyfreight.local -LockoutThreshold 5 -LockoutDuration 00:15:00 -LockoutObservationWindow 00:15:00`. Checked it: threshold 5, duration and window 15 minutes. (In a real company this is a change, with its own change record.)
3. Locked MF-PC01 and entered a wrong password for Sarah 6 times. Windows showed: **"The referenced account is currently locked out and may not be logged on to."**
4. On the DC, `Search-ADAccount -LockedOut`: only Sarah Collins, LockedOut **True**, account still Enabled. Locked, not disabled, so an unlock is enough.
5. Found where the bad passwords came from: `Get-EventLog Security -InstanceId 4740 -Newest 1` showed **"A user account was locked out"** at 10:11:36, account sarah.collins, **Caller Computer Name: MF-PC01**.
6. Unlocked: `Unlock-ADAccount sarah.collins`. Checked: `Get-ADUser sarah.collins -Prop LockedOut`: Enabled True, **LockedOut False**.
7. Sarah signed in on MF-PC01 with her correct password: desktop loaded.

## Root cause
Too many wrong passwords from MF-PC01 (done on purpose for this test). With the new policy, the 5th bad password within 15 minutes locks the account.

## Resolution
Account unlocked on the DC. User signed in. Domain now has a lockout policy (5 tries, 15 minutes).

## Notes and lessons
- Locked out is not the same as disabled. Check `LockedOut` and `Enabled` before doing anything.
- Find the source before unlocking. Event 4740 on the DC gives the caller computer. If it is a PC or phone the user isn't on, an old saved password there will lock them again straight after the unlock.
- Unlock is not a password reset. If the user has forgotten the password, verify who they are first, then reset.
- With a 15-minute lockout duration, the account also unlocks itself, but the user shouldn't have to wait if the desk can check and unlock.

## Evidence
![Lockout threshold was 0](../screenshots/t12-dc-lockout-threshold-0.jpg)
![Lockout policy set to 5 tries, 15 minutes](../screenshots/t12-dc-lockout-threshold-5-set.jpg)
![Locked out on MF-PC01](../screenshots/t12-sarah-account-locked-out.png)
![Search-ADAccount: LockedOut True](../screenshots/t12-dc-search-adaccount-lockedout.jpg)
![Event 4740: caller computer MF-PC01](../screenshots/t12-dc-event-4740-caller-mf-pc01.jpg)
![Unlocked: LockedOut False](../screenshots/t12-dc-sarah-unlocked.jpg)
![Signed in after the unlock](../screenshots/t12-sarah-signed-in-after-unlock.jpg)
