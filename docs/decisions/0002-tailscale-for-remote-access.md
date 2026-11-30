# 0002 - Tailscale for remote access

Date: **Review needed: actual decision date not recorded.**

Status: Accepted - implemented on Day 01.

## Context

I needed to manage the homelab remotely while keeping management ports off the public Internet. Remote management grants access to the infrastructure foundation, so connectivity and authorization both matter.

## Options and trade-offs

These are design alternatives for context, not a claim that I tested or formally compared them on Day 01.

| Option | Trade-off |
| --- | --- |
| Tailscale | Provides a private remote access approach, with identity, device enrollment and policy responsibilities and a dependency on an external service. |
| Self-managed VPN | Offers more direct control of the access service, with additional configuration, key management and maintenance work. |
| Public management endpoints | Makes management publicly reachable and conflicts with the chosen exposure boundary. |
| Local-only administration | Avoids a remote access dependency but does not meet the remote management goal. |

## Decision

I configured Tailscale for remote access and reported verified remote connectivity. Keeping management ports off the public Internet is the design goal; public exposure has not been independently assessed. Exact deployment placement, routing mode and policy configuration need review; this record does not assume how traffic reaches the host.

## Consequences

Remote management is available through the configured access path. Protecting that path requires trusted endpoints, appropriate identity security and limited authorization. A private connection does not by itself prove least-privilege access.

I also need to account for access-service availability, device removal and recovery when the normal remote path is unavailable. Those procedures have not been recorded or tested. Changing the remote access approach later would require validating the replacement path and removing obsolete access.

## Validation

Reported completed: remote connectivity through Tailscale worked. This does not establish public exposure or access-policy validation.

Pending: document connectivity evidence, perform a scoped public management-port exposure assessment and validate access policy. No independent exposure assessment is recorded. Authorization restrictions, device revocation and recovery access are follow-up checks, not completed validations. No firewall rules, public addresses or account identifiers are inferred from the reported outcome.

## References

- [Day 01 journal](../journal/day-01-proxmox-foundation.md)
- [Current architecture](../architecture/current-architecture.md)
- [Hypervisor decision](0001-proxmox-as-hypervisor.md)
