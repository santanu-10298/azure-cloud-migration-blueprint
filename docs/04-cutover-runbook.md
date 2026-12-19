# 04. Cutover Runbook (`T-72h` to `T+72h`)

## Roles (RACI)

| Role | Responsibility |
| :--- | :--- |
| **Migration Lead (A)** | Owns go/no-go decision, timeline calls, and executive updates |
| **Cloud Architect (R)** | Validates Landing Zone, networking, DNS, and rollback trigger |
| **App Owner (C)** | Executes functional smoke tests &amp; grants business sign-off |
| **Security / SecOps (C)** | Confirms NSGs, TLS, Key Vault access, and audit logging |
| **Ops / SRE (I/R)** | Monitors Log Analytics dashboards and executes hypercare |

## Go / No-Go &amp; Rollback Triggers

Trigger immediate rollback if **any** of the following occur during the cutover window:
1. Replication integrity check fails or data loss exceeds `RPO`.
2. Critical smoke test fails after `30 minutes` of triage.
3. Unresolvable network/TLS/identity error blocks core user journeys.

## Rollback Steps
1. Repoint DNS / traffic manager back to on-premises / previous endpoint.
2. Restore application write traffic on source environment.
3. Capture diagnostic logs from Azure target for root-cause analysis.
4. Notify Migration Lead and schedule revised wave date.
