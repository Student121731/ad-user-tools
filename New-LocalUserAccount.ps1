param(
    [Parameter(Mandatory=$true)]
    [string]$Username,
    [string]$FullName,
    [string]$Password = "ChangeMe123!",
    [string]$Description = "",
    [switch]$NeverExpires
)

$securePass = ConvertTo-SecureString $Password -AsPlainText -Force

$params = @{
    Name        = $Username
    FullName    = $FullName
    Password    = $securePass
    Description = $Description
}

if ($NeverExpires) {
    $params.PasswordNeverExpires = $true
}

try {
    New-LocalUser @params -ErrorAction Stop
    Add-LocalGroupMember -Group "Users" -Member $Username
    Write-Host "User $Username created successfully." -ForegroundColor Green
} catch {
    Write-Error $_.Exception.Message
}
