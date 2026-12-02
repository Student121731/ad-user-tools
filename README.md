# AD User Tools

PowerShell helpers for basic Active Directory and Microsoft Entra ID tasks.

These were written while practicing in a lab environment. Some require the ActiveDirectory module or Microsoft Graph module.

## Scripts

- `New-LocalUserAccount.ps1` - Create local user with standard settings
- `Get-UserInfo.ps1` - Lookup user details (local or AD if available)
- `Disable-UserAccount.ps1` - Disable account and log reason
- `Reset-ADPassword.ps1` - Password reset for AD users (requires RSAT)
- `notes/onboarding-checklist.md` - Steps I follow for new users
