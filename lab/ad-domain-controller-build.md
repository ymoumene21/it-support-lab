# Lab build: on-prem Active Directory (MF-DC01)

**What it is:** a small office network in VirtualBox on my x64 laptop, so I can practise the on-prem side of 1st line work (account lockouts, password resets, group access to shared folders, DHCP faults, mapped drives).
**Built:** 21 Dec 2026

## The setup

| Item | Value |
| --- | --- |
| Host | Lenovo laptop, AMD Ryzen 7 4800H, 16 GB RAM, Windows 11 Home, VirtualBox 7.2.24 |
| MF-DC01 | Windows Server 2025 Standard Evaluation (Desktop Experience), 3 GB RAM, 2 CPUs |
| MF-PC01 | Windows 11 Enterprise Evaluation, 4 GB RAM, 2 CPUs, TPM 2.0, Secure Boot |
| Network | VirtualBox NAT Network "MerseyNet", 10.10.10.0/24, VirtualBox DHCP off (the DC does DHCP) |
| Domain | merseyfreight.local (NetBIOS MERSEYFREIGHT) |
| DC address | 10.10.10.10 (static), gateway 10.10.10.1, DNS 127.0.0.1, forwarder 1.1.1.1 |

Both VMs were created with one VBoxManage script (VM settings, disks, the NAT Network, TPM and Secure Boot keys).

## What I built on the DC
1. Static IP, UK time zone and format, renamed to MF-DC01.
2. AD DS and DNS: `Install-WindowsFeature AD-Domain-Services -IncludeManagementTools`, then `Install-ADDSForest -DomainName merseyfreight.local -InstallDns`.
3. Checked: `Get-ADDomain` shows merseyfreight.local, MERSEYFREIGHT, PDC MF-DC01.merseyfreight.local. ADWS, DNS, KDC and Netlogon running.
4. OUs: Mersey Freight > Staff (Finance, Operations, Sales, Transport, Warehouse), Computers, Groups.
5. The 10 staff accounts, with job title and department, created by a PowerShell loop. I typed one temporary password; everyone must change it at first sign-in.
6. Security groups: SG-Finance (Aisha Khan, Daniel Hughes) and SG-Operations (Sarah Collins, Chloe Evans).
7. DHCP: scope "Mersey Office LAN" 10.10.10.100 to 10.10.10.150, 8-day lease, router 10.10.10.1, DNS 10.10.10.10, domain merseyfreight.local. Authorised in AD (`Get-DhcpServerInDC` shows mf-dc01).
8. Shares `\\MF-DC01\Finance` and `\\MF-DC01\Operations`:
   - Share permissions: Domain Admins Full, the team's group Change.
   - NTFS: inheritance removed (so the default Users access is gone), the team's group Modify, Domain Admins and SYSTEM Full.
9. GPO **GPO-Staff-Mapped-Drives** linked to the Staff OU: F: to `\\MF-DC01\Finance` for SG-Finance and O: to `\\MF-DC01\Operations` for SG-Operations (Drive Maps with item-level targeting).
10. Account lockout policy (added 22 Dec in T12): the default domain policy had LockoutThreshold 0 (never lock). Set to 5 bad passwords, 15-minute lockout and 15-minute window.
11. MF-PC01 joined to the domain on 22 Dec (T14). It is still in the default Computers container; moving it to the Computers OU is a follow-up.

## Real problems I hit and fixed
| Problem | What I saw | Fix |
| --- | --- | --- |
| VM would not boot the installer | "BdsDxe: No bootable option or device was found" | I missed "Press any key to boot from CD or DVD". Machine > Reset and pressed a key straight away. |
| DC promotion "failed" twice | `Install-ADDSForest`: "Verification of prerequisites for Domain Controller promotion failed. The specified argument 'DomainNetbiosName' was not recognized", then the same for 'InstallDNS' | `Get-ADDomain` showed the domain already existed. The first run had finished and restarted the server while I waited, and I had run the command again on a finished DC. Lesson: check before re-running. |
| Safe Mode password "do not match" twice | "Input and confirm input for SafeModeAdministratorPassword do not match" | Typed it again carefully. It matched on the third try. |
| Mapped drives missing from the GPO | Drive Maps was empty | The drives were never saved. Added F: and O: again. |
| Deleted the GPO by mistake (I thought) | The item under the Staff OU was gone | It was only the **link**. The GPO was still in Group Policy Objects. Relinked it with "Link an Existing GPO". |

On 22 Dec, after the DC had been switched off without a clean shutdown, Server 2025 showed the Shutdown Event Tracker ("Why did the computer shut down unexpectedly?") at sign-in. I cancelled it. Shut the VM down from Windows, not with VirtualBox Power off.

Before the static IP, the DC had **169.254.238.53** with no gateway (no DHCP server on MerseyNet yet). That is the same symptom as ticket T14.

## Evidence
![Server Manager on first login](../screenshots/ad-dc01-server-manager-first-login.jpg)
![OUs and Warehouse users in ADUC](../screenshots/ad-aduc-ou-structure-warehouse.jpg)
![GPO Drive Maps F: and O:](../screenshots/ad-gpo-drive-maps-f-o.jpg)
![Link deleted, GPO still exists](../screenshots/ad-gpo-link-deleted-gpo-still-exists.jpg)
