# SECURITY – Compliance Reporting – Big-4 Audit & Consulting Firm (Azure)

This repo describes a **sanitized architecture** only. No real client data or secrets are stored here.

---

## 1. Threat model (high level)

- Sensitive data: de-identified healthcare-style transactions, compliance events, access logs.
- Main risks:
  - Unauthorized access or misuse of PHI-adjacent data.
  - Data exfiltration via misconfigured network or keys.
  - Inadequate auditability for regulatory enquiries.

---

## 2. Core controls

1. **Identity & Access Management (RBAC)**
   - Principle of least privilege for all Azure resources.
   - Separate roles for:
     - Data engineer
     - Data scientist
     - Auditor / read-only user
   - Just-in-time elevation for production access.

2. **Network security**
   - Private endpoints / **Private Link** for Synapse, Snowflake, and storage.
   - No direct public internet access to data planes.
   - Jump boxes or VPN required for administrative access.

3. **Encryption & secret management**
   - Encryption at rest using platform keys and customer-managed keys via **Azure Key Vault** where required.
   - TLS enforced for all connections (in-transit encryption).
   - Secrets stored only in Key Vault or Snowflake secrets, never in code.

4. **Data minimization & masking**
   - PHI is replaced with surrogate keys or masked for non-production environments.
   - Only minimum required fields are loaded into analytics layer.

5. **Row/Column-level security**
   - Synapse and Snowflake enforce:
     - Row-level policies (e.g., facility-level segregation).
     - Column-level protection for sensitive attributes.

6. **Audit & logging**
   - Authentication and data access logged via:
     - Azure Activity Logs & Diagnostics
     - Snowflake access history
   - Logs retained for a minimum of regulatory period (e.g., 7+ years).

---

## 3. Responsible disclosure

This repository is an educational case study.  
If you believe you have found a security issue in the **described patterns**, contact the maintainer listed in `CODEOWNERS` or raise an issue in a private channel.

Do **not** include real secrets, customer identifiers, or PHI in any examples or pull requests.
