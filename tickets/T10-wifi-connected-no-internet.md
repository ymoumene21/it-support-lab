# T10: Connected to Wi-Fi but websites won't load

| Field | Value |
| --- | --- |
| Type | Incident |
| Priority | P3 (Medium) |
| Reported by | Priya Nair, Transport Planner |
| Opened | 20 Dec 2026 |
| Status | Resolved (Done) |

## Summary
Laptop shows Wi-Fi connected, but no websites load. (Simulated on my own Windows 11 laptop by setting DNS manually to 127.0.0.1.)

## Steps taken
1. `ipconfig`: valid IP address and default gateway, so DHCP and Wi-Fi were fine.
2. `ping 8.8.8.8`: replies, so the internet connection was working.
3. `ping google.com`: "could not find host", so the problem was DNS (names not turning into addresses).
4. `nslookup google.com`: failed, and showed the query going to 127.0.0.1.
5. `ipconfig /all`: DNS Servers set manually to 127.0.0.1.
6. Settings > Network & internet > Wi-Fi > properties > DNS server assignment > set back to Automatic (DHCP).
7. `ipconfig /flushdns` in an administrator Command Prompt, then `ping google.com` replied and websites loaded.

## Root cause
DNS set manually to a wrong address.

## Resolution
DNS set back to automatic (DHCP) and DNS cache cleared. Websites load.

## Notes and lessons
- Work outwards from the PC: IP address (169.254.x.x means DHCP failed), then the gateway, then 8.8.8.8 (internet), then a name like google.com (DNS).
- `ipconfig /flushdns` needs an elevated (administrator) prompt on this machine. Normal staff don't have admin rights, so IT runs it.
- In real life wrong DNS often comes from a VPN that didn't disconnect cleanly, manual changes, malware, or a router or ISP DNS fault.
- User guide: [KB03](../kb/KB03-wifi-connected-no-internet.md).
