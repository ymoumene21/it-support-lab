# T11: Laptop very slow

| Field | Value |
| --- | --- |
| Type | Incident |
| Priority | P3 (Medium) |
| Reported by | Sarah Collins, Operations Manager |
| Opened | 20 Dec 2026 |
| Status | Resolved (Done) |

## Summary
User reports her laptop has been slow. (Checked on my own Windows 11 laptop: Snapdragon X Plus, 32 GB RAM, 951 GB SSD.)

## Steps taken
1. Task Manager > Performance > CPU: **up time 12 days 3 hours**, so the laptop had not been restarted in almost two weeks.
2. Task Manager > Performance: CPU 13-16%, memory **69% used (21.9 of 31.6 GB)**, disk activity under 10%. No single resource maxed out.
3. Task Manager > Processes, sorted by memory: Firefox (31 processes, about 2.8 GB), Claude (1.2 GB), ChatGPT (666 MB), VmmemWSL (633 MB, the WSL/Docker virtual machine), Discord (379 MB), Docker Desktop.
4. Task Manager > Startup apps: 8 apps enabled at startup (including Copilot, Lively Wallpaper, TranslucentTB, Edge, OneDrive and Discord). Startup impact showed "Not measured" because the laptop had not been restarted.
5. Settings > System > Storage: 600 GB free of 951 GB (63% free), Storage Sense on. Disk space is not the problem.
6. Event Viewer > Windows Logs > Application: one recent Error from source ".NET Runtime" (an app crash). No repeated errors pointing to a hardware fault.

## Root cause
No hardware fault. Slowness comes from 12 days without a restart and many memory-heavy apps running in the background (browsers with many tabs, AI desktop apps, Discord and a WSL/Docker virtual machine).

## Resolution
- Restart the laptop (clears memory and lets pending updates finish).
- Close WSL/Docker when not in use (`wsl --shutdown` frees the VmmemWSL memory).
- Disable non-essential startup apps such as Lively Wallpaper and Discord.
- Close unused browser tabs.

## Notes and lessons
- Check up time first: "restart it" fixes a lot of slow-PC calls, and long up time is easy to prove from Task Manager.
- Look at CPU, memory and disk together before blaming one app.
- If a restart doesn't help: run a Microsoft Defender scan, check Windows Update, check disk health, and escalate for more RAM or a replacement on older hardware.
- Never disable security software (SecurityHealthSystray) or anything unrecognised at startup.
