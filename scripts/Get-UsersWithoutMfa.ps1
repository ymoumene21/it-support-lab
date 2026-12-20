<#
.SYNOPSIS
    Reports Mersey Freight users who have not registered MFA.

.DESCRIPTION
    Read-only. Uses the Microsoft Graph "authentication methods registration"
    report (needs Entra ID P1, included in Microsoft 365 Business Premium).
    Saves a CSV and prints a short summary. Changes nothing in the tenant.

.PARAMETER OutputFolder
    Where to save the CSV. Default: an "output" folder next to this script.

.PARAMETER IncludeRegistered
    Export every user, not only the ones without MFA.

.PARAMETER UseDeviceCode
    Sign in with a code at microsoft.com/devicelogin instead of a pop-up
    window. Use this if the sign-in window does not appear.

.EXAMPLE
    .\Get-UsersWithoutMfa.ps1

.EXAMPLE
    .\Get-UsersWithoutMfa.ps1 -IncludeRegistered -UseDeviceCode
#>
#Requires -Version 7.0
[CmdletBinding()]
param(
    [string]$OutputFolder = (Join-Path $PSScriptRoot 'output'),
    [switch]$IncludeRegistered,
    [switch]$UseDeviceCode
)

$ErrorActionPreference = 'Stop'

# 1. Check the Graph module is installed (see the runbook, step 1)
if (-not (Get-Module -ListAvailable -Name Microsoft.Graph.Reports)) {
    throw 'Microsoft.Graph.Reports is not installed. Follow step 1 of the runbook first.'
}

# 2. Sign in with a read-only permission (pop-up window, or a code with -UseDeviceCode)
if ($UseDeviceCode) {
    Connect-MgGraph -Scopes 'AuditLog.Read.All' -NoWelcome -UseDeviceCode
} else {
    Connect-MgGraph -Scopes 'AuditLog.Read.All' -NoWelcome
}
$context = Get-MgContext
Write-Host "Signed in as $($context.Account)"

try {
    # 3. Get the registration details for every user
    $details = Get-MgReportAuthenticationMethodUserRegistrationDetail -All

    # 4. Keep only the columns the service desk needs
    $rows = foreach ($user in $details) {
        [pscustomobject]@{
            DisplayName       = $user.UserDisplayName
            UserPrincipalName = $user.UserPrincipalName
            UserType          = $user.UserType
            IsAdmin           = $user.IsAdmin
            MfaRegistered     = $user.IsMfaRegistered
            SsprRegistered    = $user.IsSsprRegistered
            Methods           = ($user.MethodsRegistered -join ';')
            LastUpdated       = $user.LastUpdatedDateTime
        }
    }

    $withoutMfa = @($rows | Where-Object { -not $_.MfaRegistered })
    $adminsWithoutMfa = @($withoutMfa | Where-Object { $_.IsAdmin })

    # 5. Save the CSV
    if ($IncludeRegistered) { $export = $rows } else { $export = $withoutMfa }
    New-Item -ItemType Directory -Path $OutputFolder -Force | Out-Null
    $file = Join-Path $OutputFolder ('users-without-mfa-{0:yyyy-MM-dd}.csv' -f (Get-Date))
    $export | Sort-Object DisplayName | Export-Csv -Path $file -Encoding utf8

    # 6. Summary
    Write-Host ''
    Write-Host "Users checked:          $(@($rows).Count)"
    Write-Host "MFA registered:         $(@($rows).Count - $withoutMfa.Count)"
    Write-Host "MFA NOT registered:     $($withoutMfa.Count)"
    Write-Host "Admins without MFA:     $($adminsWithoutMfa.Count)"
    Write-Host "CSV saved to:           $file"
    Write-Host ''

    if ($adminsWithoutMfa.Count -gt 0) {
        Write-Warning 'One or more admin accounts have no MFA registered. Fix these first.'
    }

    $withoutMfa | Sort-Object DisplayName |
        Format-Table DisplayName, UserPrincipalName, IsAdmin, Methods -AutoSize
}
finally {
    # Always sign out, even after an error, so the next run gets a fresh token
    Disconnect-MgGraph -ErrorAction SilentlyContinue | Out-Null
}
