# 0004 - Scoped API access and verified TLS

Date: 2026-12-28 (decision demonstrated by API tests and deployment).

Status: Accepted - implemented for the first Terraform workflow.

## Context

IaC automation needs access to a hypervisor that also hosts backup storage and administrative configuration. A compromised automation credential must not automatically obtain full hypervisor administration.

## Options considered

| Option | Trade-off |
| --- | --- |
| Root or global Administrator credentials | Simple integration but an unnecessarily broad impact if compromised. |
| Dedicated user with broadly inherited access | Separates identity but still grants more access than the first workflow requires. |
| Dedicated account and privilege-separated token with scoped ACLs | Narrower authorization and clearer audit boundaries; more setup and possible provider-specific permission troubleshooting. |
| Disable TLS verification | Convenient for a private certificate, but removes server identity verification. |

## Decision

Use a dedicated Proxmox identity and separate API token privileges. Assign explicit roles to both identities at the required resource paths.

| Scope | Granted capability |
| --- | --- |
| VM resource pool | VM allocation, audit, configuration, power and informational guest-agent access; pool audit |
| Source template | Read and clone, not the general VM management role |
| VM datastore | Audit and allocate space |
| Selected local network bridge | Use |
| Hypervisor node | Read-only system audit |

The backup datastore and global administrative paths are not granted to the automation identity. Use the existing Tailscale path, trust the hypervisor CA and connect using a certificate-matching hostname. Keep TLS verification enabled. API credentials are supplied through process environment variables rather than repository files.

## Consequences

This limits the automation identity's intended scope and separates API operations from interactive SSH administration. It does not establish a formal least-privilege proof: negative authorization tests and a provider operation inventory remain pending. The VM pool is not a network security boundary. Protect credentials, local state and plans, rotate tokens, and review expiry and revocation.

The local resolver mapping is a temporary dependency; an eventual DNS solution must preserve server identity validation. The root SSH jump used for the initial guest login is a temporary interactive path and is not the Terraform authentication method.

## Validation

Observed: ACL and effective token permission listings, authenticated version/template reads, verified TLS 1.3 and successful VM provisioning without broadening the initial role set during apply.

Pending: negative authorization checks, token rotation/revocation, access-policy review, public management exposure assessment and replacement of the temporary root jump. No comprehensive security audit has been performed.

## References

- [Day 02 journal](../journal/day-02-terraform-provisioning.md)
- [Remote access decision](0002-tailscale-for-remote-access.md)
- [Terraform API and TLS troubleshooting](../troubleshooting/terraform-api-connectivity-and-tls.md)
