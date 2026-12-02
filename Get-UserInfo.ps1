param(
    [Parameter(Mandatory=$true)]
    [string]$Username
)

# Try local first
$local = Get-LocalUser -Name $Username -ErrorAction SilentlyContinue
if ($local) {
    [PSCustomObject]@{
        Source          = "Local"
        Name            = $local.Name
        FullName        = $local.FullName
        Enabled         = $local.Enabled
        Description     = $local.Description
        LastLogon       = $local.LastLogon
        PasswordExpires = $local.PasswordExpires
        PasswordRequired = $local.PasswordRequired
    }
    return
}

# Try AD if module is present
if (Get-Module -ListAvailable -Name ActiveDirectory) {
    Import-Module ActiveDirectory -ErrorAction SilentlyContinue
    $adUser = Get-ADUser -Identity $Username -Properties * -ErrorAction SilentlyContinue
    if ($adUser) {
        [PSCustomObject]@{
            Source          = "Active Directory"
            Name            = $adUser.SamAccountName
            DisplayName     = $adUser.DisplayName
            Enabled         = $adUser.Enabled
            Email           = $adUser.EmailAddress
            Department      = $adUser.Department
            Title           = $adUser.Title
            LastLogonDate   = $adUser.LastLogonDate
            LockedOut       = $adUser.LockedOut
            PasswordExpired = $adUser.PasswordExpired
            DistinguishedName = $adUser.DistinguishedName
        }
        return
    }
}

Write-Host "User $Username not found." -ForegroundColor Yellow
