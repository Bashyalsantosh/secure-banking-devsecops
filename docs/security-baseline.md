# Security baseline

- Use a dedicated non-production AWS account; separate production, security, and log archive accounts in a real landing zone.
- Use federated identity, MFA, least privilege, short-lived credentials, and audited break-glass access.
- EKS API endpoint is private only; administer it through an approved private access path.
- Encrypt data at rest with customer-managed KMS keys and in transit with TLS.
- Add organization CloudTrail, Config, GuardDuty, Security Hub, and centralized immutable log retention in the next milestone.
- Restrict egress, use private endpoints, scan images and IaC, and sign release artifacts.
- Payment cryptographic keys require a dedicated payment HSM and dual-control key ceremony; generic KMS is not a substitute.
- Never use real customer data, PAN, PIN, CVV, production credentials, or real banking transaction data in this demo.