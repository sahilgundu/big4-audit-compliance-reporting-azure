# 07 – Security & Governance

See also `SECURITY.md` for the high-level view.

## 7.1 Identity & access

- All access is authenticated via Azure AD.
- RBAC roles separate:
  - Data engineers
  - Data scientists
  - Auditors / read-only users
- Access to PHI-adjacent data is further restricted via custom roles.

## 7.2 Data classification

- Data is tagged in Purview with classifications:
  - Public
  - Internal
  - Confidential
  - Highly Confidential (PHI-adjacent)
- Policies enforce where each classification may reside and who can access it.

## 7.3 Governance processes

- Changes to schemas and contracts require:
  - Review by data steward.
  - ADR update.
  - Version bumps in contracts and downstream mappings.
- Regular access reviews are performed for all privileged roles.
