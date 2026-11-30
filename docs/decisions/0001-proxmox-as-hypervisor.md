# 0001 - Proxmox as hypervisor

Date: **Review needed: actual decision date not recorded.**

Status: Accepted - implemented on Day 01.

## Context

I am building a personal homelab on a repurposed ASUS VivoPC with a dedicated SSD and HDD. The first step was a host foundation for virtualization and future infrastructure experiments. Exact hardware specifications, workload requirements and storage allocation remain to be documented.

## Options and trade-offs

The following alternatives provide context for reviewing the decision; there is no record that I evaluated or tested them on Day 01.

| Option | Trade-off |
| --- | --- |
| Proxmox as hypervisor | Provides a dedicated virtualization foundation, with host maintenance and privileged management access to operate. |
| General-purpose Linux host with virtualization tools | Offers flexibility, while leaving more integration and operational conventions to define. |
| Install workloads directly on the host | Reduces the initial virtualization layer, but couples workload changes more closely to the host environment. |

## Decision

I installed Proxmox VE 9.3.1 as the hypervisor. It establishes a dedicated foundation for the lab's virtualization work. This rationale describes the role of the implemented choice; any original selection criteria or product comparison still need my review.

## Consequences

The host now provides a starting point for future guest workloads. Those workloads and their resource requirements have not been documented or validated.

I need to maintain the host, control management access and define storage and recovery procedures. One physical host concentrates failure risk; having an SSD and HDD does not by itself establish redundancy. Replacing the hypervisor later would require a migration and recovery plan for whatever state exists at that time.

The initial setup is not yet captured as code. The next reproducibility step is to inventory the actual configuration and automate suitable parts without storing secrets in the repository.

## Validation

The versions below are historical Day 01 inventory and do not establish the current patch status. Reported completed: Proxmox VE 9.3.1 installed, running kernel verified as `7.0.14-31-pve`, repositories configured, OS updated and disk health verified.

Pending review: sanitized evidence, repository choices, hardware inventory and disk-health methods and criteria. Guest provisioning, workload suitability and recovery tests are not documented as completed.

## References

- [Day 01 journal](../journal/day-01-proxmox-foundation.md)
- [Current architecture](../architecture/current-architecture.md)
- [Remote access decision](0002-tailscale-for-remote-access.md)
