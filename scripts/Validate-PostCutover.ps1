[CmdletBinding()]
param(
  [Parameter(Mandatory = $true)]
  [string]$ResourceGroupName
)

$ErrorActionPreference = 'Stop'
Write-Host "Validating post-cutover resources in $ResourceGroupName..." -ForegroundColor Cyan

Write-Host "`n[1/3] Checking Virtual Machine power states..." -ForegroundColor Yellow
az vm list -g $ResourceGroupName -d --query "[].{Name:name, PowerState:powerState, PrivateIP:privateIps}" -o table

Write-Host "`n[2/3] Checking Storage Account HTTPS & TLS 1.2 compliance..." -ForegroundColor Yellow
az storage account list -g $ResourceGroupName --query "[].{Name:name, HttpsOnly:enableHttpsTrafficOnly, MinTls:minimumTlsVersion, PublicBlob:allowBlobPublicAccess}" -o table

Write-Host "`n[3/3] Checking NSG existence..." -ForegroundColor Yellow
az network nsg list -g $ResourceGroupName --query "[].{Name:name, RuleCount:length(securityRules)}" -o table

Write-Host "`nPost-cutover validation finished." -ForegroundColor Green
