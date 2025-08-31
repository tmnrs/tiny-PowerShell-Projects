# Check for admin rights
if (-not ([Security.Principal.WindowsPrincipal] [Security.Principal.WindowsIdentity]::GetCurrent()).IsInRole([Security.Principal.WindowsBuiltinRole]::Administrator)) {
    Write-Error "This script must be run as Administrator. Right-click PowerShell and select 'Run as Administrator'."
    exit
}

# Prompt for user details
Clear-Host

# Function to get input with confirmation
function Get-ConfirmedInput($Prompt) {
    do {
        $InputValue = Read-Host $Prompt
        Write-Host "You entered: $InputValue"
        $Confirm = Read-Host "Is that correct? (Y)es or (N)o"

        # Normalize input to lower case for comparison
        $Confirm = $Confirm.Trim().ToLower()
    } while ($Confirm -ne "y" -and $Confirm -ne "yes")  # Repeat until user confirms with Yes

    return $InputValue
}

# Get first name with confirmation
$First_Name = Get-ConfirmedInput "What is the user’s First Name?"

# Get last name with confirmation
$Last_Name = Get-ConfirmedInput "What is the user’s Last Name?"

# Create username in the format: first initial + last name
$User_Name = ($First_Name.Substring(0, 1) + $Last_Name).ToLower()

# Set log file location
$Log_File = "C:\Logs\$User_Name.log"
if (!(Test-Path "C:\Logs")) { New-Item -Path "C:\Logs" -ItemType Directory | Out-Null }

Write-Output "Creating local user: $User_Name" | Tee-Object $Log_File -Append
Start-Sleep -Seconds 2

# Create password as a secure string
$Password = ConvertTo-SecureString "P@ssw0rd" -AsPlainText -Force

# Create local user account
New-LocalUser -Name $User_Name -FullName "$First_Name $Last_Name" -Password $Password -Description "Local user account" -AccountNeverExpires | Tee-Object $Log_File -Append

# Add user to 'Users' group (optional)
Add-LocalGroupMember -Group "Users" -Member $User_Name | Tee-Object $Log_File -Append

Start-Sleep -Seconds 2

# Verify user creation
Get-LocalUser -Name $User_Name | Tee-Object $Log_File -Append
