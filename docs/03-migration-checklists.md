# 03. Pre / During / Post-Migration Checklists

## Pre-Migration (`T-72h` to `T-24h`)
- [ ] Target Azure Landing Zone provisioned via Terraform and passing Checkov/Policy checks
- [ ] Compute vCPU and storage quotas verified in target region
- [ ] NSG rules, route tables, and Private DNS records reviewed
- [ ] Source DNS TTL lowered to `300s` (5 minutes)
- [ ] Full verified source backup/snapshot taken and rollback owner assigned
- [ ] Stakeholder notification and maintenance window confirmed

## During Cutover (`T-0`)
- [ ] Confirm source app quiesced / write freeze active
- [ ] Execute final replication delta sync
- [ ] Validate target VM/service health probes and dependencies
- [ ] Switch DNS / load balancer backend pool to Azure target
- [ ] Run functional smoke tests and check error logs

## Post-Migration (`T+1h` to `T+72h`)
- [ ] Run `scripts/Validate-PostCutover.ps1` and archive report
- [ ] Confirm Azure Monitor agent heartbeats and Log Analytics ingestion
- [ ] Confirm Azure Backup vault enrollment and first recovery point
- [ ] Restore normal DNS TTL (`3600s`) after stability sign-off
- [ ] Decommission temporary migration staging resources &amp; track FinOps tags
