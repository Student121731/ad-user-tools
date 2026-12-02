param(
    [Parameter(Mandatory=$true)]
    [string]$Username,
    [string]$NewPassword = "TempPass123!",
    [switch]$MustChange
)

if (-not (Get-Module -ListAvailable -Name ActiveDirectory)) {
    Write-Error "ActiveDirectory module not found. Install RSAT tools."
    return
}

Import-Module ActiveDirectory

$securePass = ConvertTo-SecureString $NewPassword -AsPlainText -Force

try {
    Set-ADAccountPassword -Identity $Username -NewPassword $securePass -Reset
    if ($MustChange) {
        Set-ADUser -Identity $Username -ChangePasswordAtLogon $true
    }
    Unlock-ADAccount -Identity $Username -ErrorAction SilentlyContinue
    Write-Host "Password reset for $Username completed." -ForegroundColor Green
} catch {
    Write-Error $_.Exception.Message
}
