param(
    [Parameter(Mandatory=$true)]
    [string]$Username,
    [string]$Reason = "Account disabled"
)

$local = Get-LocalUser -Name $Username -ErrorAction SilentlyContinue
if ($local) {
    Disable-LocalUser -Name $Username
    Write-Host "Local account $Username disabled. Reason: $Reason" -ForegroundColor Green
    return
}

if (Get-Module -ListAvailable -Name ActiveDirectory) {
    Import-Module ActiveDirectory -ErrorAction SilentlyContinue
    try {
        Disable-ADAccount -Identity $Username -ErrorAction Stop
        Set-ADUser -Identity $Username -Description $Reason
        Write-Host "AD account $Username disabled. Reason: $Reason" -ForegroundColor Green
        return
    } catch {
        Write-Error $_.Exception.Message
    }
}

Write-Host "Could not find or disable user $Username" -ForegroundColor Red
