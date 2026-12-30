# Operations runbook

## Daily checks
- Review CloudWatch alarms, EKS health, failed deployments, IAM changes, and backup job status.
- Confirm audit log delivery and investigate gaps.
- Review cost anomalies and unexpected public resources.

## Incident response
1. Open an incident and assign an incident commander.
2. Preserve logs and evidence before changing compromised resources.
3. Contain using approved IAM and network controls.
4. Rotate affected credentials through the approved process.
5. Validate integrity and reconcile financial transactions before restoring traffic.
6. Complete a post-incident review and track corrective actions.

## Teardown
Review terraform plan -destroy before applying. Do not destroy backup vaults or audit logs in a real environment without retention and legal-hold approval.