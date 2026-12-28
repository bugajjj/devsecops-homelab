# Current architecture

Status: Day 02 - first Terraform-managed guest deployed. The latest supplied deployment evidence is dated 2026-12-28; earlier work dates are partly unrecorded.

## System context

The physical foundation is a repurposed ASUS VivoPC running Proxmox VE. Day 02 inventory includes approximately 16 GB RAM, a 512 GB SSD and a 500 GB HDD. Proxmox VE 9.3.1 was observed through the API; this is historical inventory, not evidence of present patch status.

The SSD hosts the operating system and VM storage. The HDD is mounted as directory storage for backups, ISO images and container templates. The first guest is an Ubuntu LTS management VM with 2 vCPUs, 2 GiB RAM and a 25 GiB virtual disk. No Kubernetes or application workloads have been deployed as part of this recorded milestone.

```mermaid
flowchart LR
    subgraph Client [Development workstation]
        WSL[WSL - Terraform and SSH]
        VPN[Tailscale client]
        WSL --> VPN
    end
    VPN -->|Private overlay| HostVPN
    subgraph Lab [Single physical host]
        HostVPN[Tailscale]
        API[Proxmox API]
        Jump[Temporary SSH jump]
        HostVPN -->|TLS and scoped API token| API
        HostVPN -->|Interactive SSH| Jump
        API -->|Full clone and Cloud-Init| VM[First Ubuntu management VM]
        Jump -->|Guest SSH key| VM
        Template[Ubuntu Cloud-Init template] --> VM
        SSD[SSD - host and VM disks] --- API
        SSD --- VM
        HDD[HDD - backup and images] --- API
    end
```

This diagram represents logical access paths evidenced during the work, not an independently validated physical network or firewall topology. The VM connects to the existing LAN bridge and is assigned an address by DHCP. The relevant real hostnames, addresses, resource identifiers and credentials are omitted.

## Implemented and observed controls

- Tailscale provides management connectivity; Windows and WSL successfully accessed the host through the overlay.
- The API connection uses a matching certificate hostname, trusted CA and TLS verification. The local resolver mapping is a temporary prerequisite.
- A dedicated user and privilege-separated API token have scoped ACLs for guest provisioning. The template is readable and cloneable, with management rights scoped to the guest pool. Backup storage is outside that token's granted scope.
- The manually prepared Ubuntu Cloud-Init template provides the clone source; Terraform controls the first guest lifecycle and initialization.
- Guest SSH authentication succeeded using a dedicated key. A temporary interactive root jump was used; it is not the Terraform API identity.
- The HDD directory storage has a mount-point guard. Backup execution was reported; the exact scope and restore capability remain unverified.

## Operational boundaries and trade-offs

There is one physical host, no host-level redundancy, and local backups share the same device failure boundary. The guest resource pool provides authorization scope, not network isolation. Access policy, exposure assessment, negative authorization tests, off-host recovery and a protected remote Terraform state backend are not established by the current validation.

Heavy workloads must be scheduled selectively given the host CPU and RAM constraints. Ansible configuration, guest-agent integration, Kubernetes, CI/CD, GitOps and monitoring remain future work.

## Pending validation and future work

| Area | Remaining work |
| --- | --- |
| IaC | No-change plan verified; pending: controlled recreation and reproducible template build |
| Access | Scoped guest management path, formal access-policy and exposure checks, token lifecycle and recovery |
| Storage and recovery | Retain backup evidence, test isolated restoration and plan off-host copies |
| Guest operations | Ansible bootstrap, guest-agent setup and documented hardening |
| Inventory | Retain detailed health and update evidence and confirm remaining preparation dates |

## Decision records

- [0001 - Proxmox as hypervisor](../decisions/0001-proxmox-as-hypervisor.md)
- [0002 - Tailscale for remote access](../decisions/0002-tailscale-for-remote-access.md)
- [0003 - Terraform and Cloud-Init](../decisions/0003-terraform-and-cloud-init.md)
- [0004 - Scoped API access and verified TLS](../decisions/0004-scoped-api-access.md)
- [Day 01 journal](../journal/day-01-proxmox-foundation.md)
- [Day 02 journal](../journal/day-02-terraform-provisioning.md)
