
$regPath = "HKLM:\SOFTWARE\Microsoft\AzureMfa"
$regName = "override_number_matching_with_otp"
$regValue = "false"

if (-not (Test-Path $regPath)) {
    New-Item -Path $regPath -Force | Out-Null
}

New-ItemProperty -Path $regPath -Name $regName -Value $regValue -PropertyType String -Force
Write-Output "Registry entry '$regName' created/updated successfully at $regPath with value '$regValue'."
