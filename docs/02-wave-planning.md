# 02. Multi-Wave Migration Planning

| Wave | Scope | Exit Criteria | Rollback Window |
| :--- | :--- | :--- | :--- |
| **Wave 0 — Pilot** | Non-prod tools &amp; stateless dev apps | Runbook validated, monitoring live, zero P1 defects | 2 hours |
| **Wave 1 — Low Risk** | Internal web utilities &amp; batch workers | 7 days stable telemetry, backup verified | 4 hours |
| **Wave 2 — Core Apps** | Dependent 3-tier business applications | Performance baseline matched, UAT signed off | 4 hours |
| **Wave 3 — Mission Critical** | Regulated / high-SLA production workloads | Exec go/no-go, DR drill passed, hypercare staffed | 2 hours |

## Sequencing Principles

1. Migrate **shared dependencies** (DNS, identity, logging) before application tiers.
2. Never combine database major upgrades with network cutovers in the same maintenance window.
3. Freeze schema and firewall changes `48 hours` before wave execution.
