[CmdletBinding()]
param(
  [Parameter(Mandatory = $true)]
  [string]$SubscriptionId,
  [string]$Location = 'centralindia'
)

$ErrorActionPreference = 'Stop'
Write-Host "Checking Azure CLI login..." -ForegroundColor Cyan
$account = az account show --query "{id:id,name:name,state:state}" -o json | ConvertFrom-Json
if (-not $account) { throw "No active Azure CLI session. Run 'az login' first." }

az account set --subscription $SubscriptionId
Write-Host "Active Subscription: $SubscriptionId" -ForegroundColor Green

Write-Host "Checking compute vCPU quota in $Location..." -ForegroundColor Cyan
az vm list-usage --location $Location --query "[?contains(name.value, 'cores')].{Name:name.localizedValue, Current:currentValue, Limit:limit}" -o table

Write-Host "Readiness check complete." -ForegroundColor Green
