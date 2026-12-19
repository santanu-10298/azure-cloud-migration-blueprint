<div align="center">

# Azure Cloud Migration Blueprint (CAF)

**Decision matrices, wave planning, cutover runbooks, and PowerShell readiness &amp; validation scripts aligned to Microsoft CAF**

![CAF](https://img.shields.io/badge/Microsoft_CAF-Aligned-0078D4?style=for-the-badge&logo=microsoftazure&logoColor=white)
![PowerShell](https://img.shields.io/badge/PowerShell_7-5391FE?style=for-the-badge&logo=powershell&logoColor=white)
![Runbooks](https://img.shields.io/badge/Cutover_Runbooks-T--72h_to_T%2B72h-10B981?style=for-the-badge)
![License](https://img.shields.io/badge/License-MIT-00D2FF?style=for-the-badge)

</div>

---

## End-to-End Migration Lifecycle

```mermaid
flowchart LR
  A["1. Assess & Inventory"] --> B["2. 6R Decision Matrix"]
  B --> C["3. Landing Zone Ready"]
  C --> D["4. Pilot Wave"]
  D --> E["5. Production Waves 1-3"]
  E --> F["6. Post-Cutover Validation"]
  F --> G["7. Hypercare & Optimization"]
```

## Repository Structure

```text
azure-cloud-migration-blueprint/
├── .gitignore
├── LICENSE
├── README.md
├── docs/
│   ├── 01-decision-matrix.md
│   ├── 02-wave-planning.md
│   ├── 03-migration-checklists.md
│   └── 04-cutover-runbook.md
├── templates/
│   └── wave-tracker.csv
└── scripts/
    ├── Test-AzureReadiness.ps1
    └── Validate-PostCutover.ps1
```

## Quick Start

```powershell
# 1. Verify Azure CLI session, region quotas, and baseline readiness
./scripts/Test-AzureReadiness.ps1 -SubscriptionId "<SUBSCRIPTION_ID>" -Location "centralindia"

# 2. After wave cutover, validate VM power states, NSGs, storage TLS, and logs
./scripts/Validate-PostCutover.ps1 -ResourceGroupName "rg-platform-prod-centralindia-01"
```

## Related Portfolio Repositories

- [azure-terraform-landing-zone](https://github.com/santanu-10298/azure-terraform-landing-zone)
- [azure-devsecops-pipelines](https://github.com/santanu-10298/azure-devsecops-pipelines)
- [azure-finops-governance-automation](https://github.com/santanu-10298/azure-finops-governance-automation)
