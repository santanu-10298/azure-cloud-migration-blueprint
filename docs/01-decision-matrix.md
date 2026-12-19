# 01. 6R Workload Migration Decision Matrix

| Strategy | Criteria | Target Azure Platform | Typical Downtime | Complexity |
| :--- | :--- | :--- | :--- | :--- |
| **Rehost** | Legacy OS/runtime, tight deadline, minimal code access | Azure Virtual Machines + Managed Disks | Low (planned cutover) | Low |
| **Replatform** | Modernize DB/web tier without full app rewrite | Azure App Service / Azure SQL MI | Low-Medium | Medium |
| **Refactor** | Strategic product needing elastic scaling &amp; containers | Docker + AKS / Container Apps | Near-zero (Blue/Green) | High |
| **Repurchase** | Commodity software (CRM, ticketing, email) | SaaS Replacement | Medium (data sync) | Medium |
| **Retire** | Unused, duplicate, or end-of-life workloads | Decommission / Archive Blob | N/A | Low |
| **Retain** | Latency-critical or regulatory on-prem constraint | Hybrid VPN / ExpressRoute | N/A | Low |

## Scoring Rubric (1-5 Scale)

Score every application across: **Business Criticality**, **Technical Debt**, **Dependency Density**, **Compliance Scope**, and **Target Benefit**. Workloads with low dependency density and low criticality enter the Pilot Wave first.
