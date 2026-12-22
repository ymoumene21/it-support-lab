# T14: Laptop has a 169.254 address and no network (MF-PC01)

| Field | Value |
| --- | --- |
| Type | Incident |
| Priority | P3 (Medium) |
| Reported by | Found by the service desk while connecting MF-PC01 to the office network |
| Opened | 22 Dec 2026 |
| Jira | Not logged in Jira yet |
| Status | Resolved |

## Summary
After its reset in T15, the laptop MF-PC01 was moved onto the office network (VirtualBox NAT Network "MerseyNet"), so it could join the merseyfreight.local domain. It got no proper IP address. The domain controller MF-DC01, which is also the DHCP server, was switched off at the time. I moved the laptop across before starting the DC.

## Steps taken
1. In VirtualBox: MF-PC01 > Devices > Network > Network Settings > Adapter 1 from "NAT" to "NAT Network: MerseyNet". MF-DC01 was powered off.
2. On the laptop, `ipconfig`:
   - Autoconfiguration IPv4 Address **169.254.32.89**, subnet mask 255.255.0.0
   - Default gateway: blank
   - No DNS suffix
3. A 169.254 address means Windows asked for an address and nobody answered, so it gave itself one (APIPA). The next thing to check is the DHCP server. MF-DC01 runs DHCP for 10.10.10.0/24, and it was off.
4. Started MF-DC01 and waited for it to boot.
5. On the laptop, `ipconfig /renew`:
   - IPv4 **10.10.10.100** (first address in the DHCP scope 10.10.10.100 to 10.10.10.150)
   - Subnet mask 255.255.255.0, default gateway 10.10.10.1
   - DNS suffix merseyfreight.local
6. `nslookup merseyfreight.local`: answered by server 10.10.10.10 (the DC) with address 10.10.10.10. So DNS points at the DC, which is needed to join the domain.
7. Joined the domain and renamed the laptop in one command: `Add-Computer -DomainName merseyfreight.local -NewName MF-PC01 -Restart`. The domain admin typed the credentials. The laptop restarted.
8. On the DC, `Get-ADComputer MF-PC01`: `CN=MF-PC01,CN=Computers,DC=merseyfreight,DC=local`.

## Root cause
No DHCP server was running on the network: MF-DC01 was switched off when the laptop joined MerseyNet.

## Resolution
DC started, laptop renewed its address (10.10.10.100), DNS resolves the domain, and the laptop is joined to merseyfreight.local as MF-PC01.

## Notes and lessons
- 169.254.x.x with no gateway = no answer from DHCP. Check the cable or Wi-Fi first, then whether the DHCP server and its service are running, then whether the scope has free addresses.
- `ipconfig /renew` asks again without a restart.
- Before joining a domain, check DNS with `nslookup <domain>`. A PC that uses the router or a public DNS for name lookups can't find the domain.
- Follow-up: the laptop sits in the default `Computers` container, not the `Computers` OU, so OU-linked policies don't reach it. Move it with `Move-ADObject`.

## Evidence
![ipconfig: 169.254.32.89, no gateway](../screenshots/t14-pc01-ipconfig-169-254-apipa.jpg)
![ipconfig /renew: 10.10.10.100](../screenshots/t14-pc01-ipconfig-renew-10-10-10-100.jpg)
![nslookup answered by the DC](../screenshots/t14-pc01-nslookup-domain-ok.jpg)
