# Disaster Recovery design

## Target topology
- Primary region: selected only after data residency, legal, supervisory, and provider due diligence.
- Recovery region: independent network, identity, logging, encrypted backup vault, and recovery Kubernetes configuration.
- Data: encrypted cross-region backup copies and database-native replication where supported by the database vendor.

## Proposed objectives (design targets, not NRB mandates)
| Service | RTO | RPO | Validation |
|---|---:|---:|---|
| Digital channel API | 30 min | 5 min | Synthetic API and transaction test |
| Notification | 4 h | 30 min | Queue replay and deduplication |
| Reporting | 24 h | 4 h | Rebuild and reconciliation |
| Core banking | Set through BIA and CBS vendor | Set through BIA and CBS vendor | Vendor-supported recovery rehearsal |

## Recovery gates
1. Incident commander declares DR and records approval.
2. Isolate primary writes and prevent split-brain.
3. Validate backup integrity and replication lag.
4. Recover identity, network, secrets, data, then application workloads.
5. Run smoke tests, financial reconciliation, and security checks.
6. Obtain business and risk sign-off before customer traffic cutover.
7. Record achieved RTO/RPO and corrective actions.

A backup vault alone is not a DR capability. Cross-region copy, restore drills, dependency sequencing, and failback testing remain required.