# Current architecture

Status: Day 01 foundation, based on reported completed work. Work date requires review.

## System context

The documented Day 01 foundation is a repurposed ASUS VivoPC with Proxmox VE 9.3.1 and running kernel `7.0.14-31-pve`. This is historical Day 01 inventory, not evidence of the current patch status. A dedicated SSD and HDD are available. Disk capacities, attachment details, allocation and storage layout have not been recorded. No virtual machines, containers or application workloads are documented yet.

```mermaid
flowchart LR
    Client[Remote management client]
    Access[Tailscale remote access]
    subgraph Lab[Homelab physical host boundary]
        Host[ASUS VivoPC - Proxmox foundation as of Day 01]
        Disks[Dedicated SSD and HDD - roles pending review]
        Host --- Disks
    end
    Client --> Access
    Access -->|Logical management path| Host
```

The diagram shows logical connectivity, not a verified network topology. Tailscale provides the reported remote management path; its installation location and routing mode need review. The diagram does not imply a subnet router, direct host installation or any particular firewall arrangement.

## Implemented and reported validation

- Proxmox installed; running kernel verified.
- Package repositories configured and operating system updated.
- Disk health verified; tools, criteria and results are not included in the available notes.
- Remote connectivity through Tailscale reported verified. Public management-port exposure has not been independently assessed; exposure assessment and access-policy validation are pending.

These are reported Day 01 outcomes, not checks rerun for this document.

## Boundaries and operational trade-offs

The physical host is the current infrastructure foundation. Reusing it provides a concrete place to learn virtualization, but concentrates the documented lab foundation on one machine. Redundancy and recovery are not established.

Management crosses from a remote client through the Tailscale access path to the host. Keeping management ports off the public Internet is the design goal, not an independently validated property. Exposure assessment, access-policy validation and endpoint security review remain pending. Tailscale identity, enrollment, policy and recovery arrangements need documentation and review. No sensitive network identifiers are included here.

The SSD and HDD are hardware resources, not evidence of a particular storage design. Filesystems, pools, redundancy, encryption and backup arrangements are unverified. A disk-health check does not resolve those design questions.

## Pending review and future work

| Area | Missing detail or planned work |
| --- | --- |
| Inventory | Actual work date, CPU, memory, disk capacities and roles |
| Host maintenance | Repository choices, update verification and maintenance approach |
| Access | Tailscale placement, routing mode, pending exposure assessment, access-policy validation, recovery path and sanitized evidence |
| Storage and recovery | Storage layout, backup requirements and restore testing |
| Reproducibility | Configuration inventory and automated provisioning; no infrastructure code is documented |

## Decision records

- [0001 - Proxmox as hypervisor](../decisions/0001-proxmox-as-hypervisor.md)
- [0002 - Tailscale for remote access](../decisions/0002-tailscale-for-remote-access.md)
- [Day 01 journal and evidence gaps](../journal/day-01-proxmox-foundation.md)
