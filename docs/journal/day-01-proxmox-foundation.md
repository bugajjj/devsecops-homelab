# Day 01 - Proxmox foundation

Date: **Review needed: actual work date not recorded.**

Status: Completed foundation work; documentation details awaiting review.

## Objective

My first goal was to turn a repurposed ASUS VivoPC into a usable homelab host and make it manageable remotely without exposing management ports to the public Internet. The available hardware includes a dedicated SSD and HDD. Capacity, memory, processor, disk roles and storage layout still need to be recorded.

## Context and decisions

I used [Proxmox as the hypervisor](../decisions/0001-proxmox-as-hypervisor.md) and [Tailscale for remote access](../decisions/0002-tailscale-for-remote-access.md). This gives the lab a virtualization foundation and a private remote management path. It also creates responsibilities: host maintenance, access control, recovery planning and eventually reproducible configuration.

This first day was hands-on foundation work. No provisioning code or repeatable installation procedure is documented yet. Capturing the decisions now gives future automation a concrete starting point.

## Work performed

- Installed Proxmox VE **9.3.1**.
- Verified the running kernel as **`7.0.14-31-pve`**.
- Configured package repositories and updated the operating system.
- Verified disk health.
- Configured remote access using Tailscale.
- Verified remote connectivity through Tailscale according to my Day 01 notes. Public management-port exposure has not been independently assessed.

## Troubleshooting and lessons learned

Getting to a working host involved more than installing the hypervisor:

| Challenge encountered | What I can record now | Engineering lesson |
| --- | --- | --- |
| Corrupted installation media | Corrupted media was encountered; the corruption mechanism and exact recovery steps were not recorded. | Treat installation media as an input worth validating before debugging the target host. |
| Windows permissions and ownership | Permission and ownership issues complicated preparation; affected paths and final changes need review. | Separate host operating system restrictions from faults in the hardware or installer. |
| USB passthrough to WSL | USB passthrough was used to work around Windows limitations; tooling and procedure need review. | A workaround adds another boundary to understand and document if the process is to be repeated. |
| Linux disk utilities | Disk utilities and troubleshooting were part of the work; commands and diagnostic output were not supplied. | Identify the target disk carefully and retain sanitized evidence before making conclusions or changes. |
| Network diagnostics | Network diagnostics were needed; symptoms, checks and intermediate results need review. | Check connectivity in stages and distinguish a successful remote connection from a complete access-control audit. |

The main lesson for me was that preparation and diagnosis are part of the infrastructure work. Next time I want a better record of the symptom, hypothesis, check and result at each step. That would make the work easier to repeat and avoid turning an eventual success into an unsupported explanation of the root cause.

## Validation and evidence

The listed Proxmox and kernel versions are historical Day 01 inventory, not evidence of the current patch status. The completed outcomes above come from my Day 01 notes. They are not new checks performed while writing this documentation.

| Check reported | Reported outcome | Evidence still needed for review |
| --- | --- | --- |
| Installed platform and running kernel | Proxmox VE 9.3.1; kernel `7.0.14-31-pve` | Sanitized version evidence and check method |
| Repository setup and OS update | Completed | Repository selection, rationale and update verification |
| Disk health | Verified | Which disks were checked, tools, criteria and sanitized results |
| Tailscale remote management | Remote connectivity reported verified; exposure and access policy not independently validated | Connectivity evidence; pending exposure assessment and access-policy validation |

No disk metrics, commands, firewall rules or diagnostic outputs are reconstructed here. Disk-health verification does not establish a backup or recovery capability.

## Security considerations

Keeping management ports off the public Internet was the design goal. A public exposure assessment remains pending. Remote access still needs appropriate device trust, identity protection and authorization; a working Tailscale connection alone does not demonstrate those controls are configured correctly.

This record omits addresses, hostnames, device identifiers, account details and credentials. The exact Tailscale placement, network path and policy settings are not yet documented. No claim is made about segmentation, firewall configuration or a comprehensive external exposure audit.

## Next steps - not completed

- Confirm the actual work date and missing hardware and storage details.
- Record sanitized validation evidence and the troubleshooting sequence while it is still recoverable.
- Document repository choices and the Tailscale deployment path, without publishing sensitive values.
- Assess public management-port exposure and validate access policy; retain sanitized scope and evidence. Review recovery access and host maintenance responsibilities.
- Define backup and restore requirements, then test recovery.
- Identify which configuration can be captured safely as code; reproducibility has not been demonstrated.

See the [current architecture](../architecture/current-architecture.md) for the documented system boundary.
