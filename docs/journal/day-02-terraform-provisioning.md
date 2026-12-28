# Day 02 - Secure Terraform provisioning

Date: **2026-12-28 (successful deployment and guest validation); the preparation took place across earlier sessions, whose exact dates are not fully recorded.**

Status: First VM provisioned and accessed successfully. Post-apply drift validation completed. Reproducibility and backup recovery validation remain open.

## Objective

Move from manually managed virtualization to declarative infrastructure provisioning. Create one Ubuntu management VM from a reusable Cloud-Init template using a dedicated, scoped API identity, private management connectivity and verified TLS.

Success criteria for this iteration: create the guest from code without administrative API credentials, boot it, confirm guest initialization, and log in using an SSH public key. Additional validation criteria include a captured no-change plan, repeatable provisioning from a clean checkout and recovery testing.

## Context and decisions

The lab runs on a single repurposed host with approximately 16 GB RAM, a 512 GB SSD and a 500 GB HDD. The first guest is deliberately small to preserve resources for future workloads. See [current architecture](../architecture/current-architecture.md), [ADR 0003](../decisions/0003-terraform-and-cloud-init.md) and [ADR 0004](../decisions/0004-scoped-api-access.md).

Terraform runs in Ubuntu WSL, not on the hypervisor. The BPG Proxmox provider communicates with the host's API over Tailscale. The base image and its conversion to a template are an initial manual bootstrap; template creation is not yet automated.

## Work performed

- Wiped the secondary HDD after identifying the intended disk, created a dedicated directory storage and limited permitted content to backups, ISO images and container templates. The mount-point safeguard was enabled in the resulting storage configuration. Backup execution was reported; a task log and restore test are not available.
- Created a dedicated Proxmox service account, a privilege-separated API token, custom roles and a VM resource pool. Grants cover VM lifecycle within the pool, clone/read access to the template, disk allocation on the VM datastore, bridge usage and node read access. No global Administrator grants or backup-storage grants were assigned to the Terraform identity.
- Prepared an Ubuntu 24.04 LTS cloud-image template with a Cloud-Init drive and DHCP. The exact image checksum result was not retained in the supplied evidence.
- Installed the Terraform CLI and selected the BPG provider. Initialized and validated the configuration, then generated a saved creation plan.
- Imported the hypervisor CA into the WSL trust store and added a local hostname mapping to the private overlay address. Used a hostname matching the certificate SAN and kept provider TLS verification enabled.
- Authenticated API requests with the scoped token and successfully read the platform version and template configuration.
- Created the first management VM with 2 vCPUs, 2 GiB configured RAM, a 25 GiB SSD-backed virtual disk, DHCP, Cloud-Init user initialization, an SSH public key and automatic startup.
- Identified the guest's DHCP address by matching its virtual NIC MAC address against the host neighbor table and an ARP scan. Logged into the guest through an SSH jump via the hypervisor using a passphrase-protected guest key.

## Validation and evidence

These checks were performed in the lab and their outcomes were supplied during the work. They were not independently rerun while preparing this documentation.

| Check | Observed outcome |
| --- | --- |
| Proxmox API version | 9.3.1; historical inventory, not a current patch assessment |
| Terraform CLI / provider | Terraform 1.17.3 on Linux amd64; bpg/proxmox 0.127.0 |
| Storage status | Dedicated HDD directory active and mounted; mount-point check configured |
| Backup execution | Reported by the operator; exact backup object, log and restore outcome not recorded |
| Remote connectivity | TCP connectivity to SSH and the API over Tailscale succeeded; WSL SSH also worked |
| API TLS | TLS 1.3, matching certificate SAN, CA verification succeeded |
| Unauthenticated request | HTTP 401, as expected for the version endpoint without credentials |
| Token validation | Authenticated API version and template configuration requests succeeded |
| Terraform init / validate | Provider installed, dependency lock file created, configuration valid |
| Terraform plan | 1 to add, 0 to change, 0 to destroy |
| Terraform apply | 1 added, 0 changed, 0 destroyed; creation completed in 27 seconds |
| Guest configuration | Running; 2 vCPUs, 2048 MiB RAM, 25 GiB disk; expected Cloud-Init drive and network configuration present |
| Guest login | Ubuntu 24.04.5 LTS; SSH key login succeeded through the jump host |
| Cloud-Init | status: done |
| Guest storage | 25 GiB virtual disk; root partition expanded to approximately 24 GiB |
| Privilege elevation | Non-interactive sudo check succeeded inside the guest |

Sanitized excerpt of the Terraform evidence:

```text
Plan: 1 to add, 0 to change, 0 to destroy.
Creation complete after 27s
Apply complete! Resources: 1 added, 0 changed, 0 destroyed.
```

The measured time is a single deployment observation, not a benchmark. The operator reported that the environment was working after the reboot discussion; no separate post-reboot login output was supplied. Post-apply Terraform plan returned exit code 0 on 2026-12-28.

## Troubleshooting and lessons learned

- A LAN-only address was initially used from WSL. Switching to the existing Tailscale endpoint resolved reachability without installing another VPN client or changing WSL networking.
- A certificate can be trusted yet still fail hostname verification. A matching hostname and imported CA preserved TLS verification rather than bypassing it.
- Read-only API tests validated authentication and template visibility, but only the actual apply demonstrated that the permissions sufficed for this VM creation workflow.
- Planning before applying exposed a provider default that could delete unreferenced VM disks during destruction. The configuration explicitly disabled this behavior. It does not prevent deletion of a managed VM or its attached disks.
- The guest agent was intentionally disabled for the first clone. Guest IP discovery and SSH verification were handled separately; the agent installation belongs in configuration management.
- A temporary root SSH jump is functional but not the target access model. The lab still needs a least-privilege guest management path and a documented host-key trust procedure.

See the [remote access and TLS investigation](../troubleshooting/terraform-api-connectivity-and-tls.md).

## Next steps

- Capture post-reboot SSH evidence.
- Automate or document reproducible template construction and test controlled recreation of an expendable guest.
- Review API token lifecycle, access-policy restrictions, recovery access, management-port exposure and negative authorization tests.
- Validate a backup of the new VM and test restoration to an isolated guest; plan an off-host copy.
- Securely manage local Terraform state and evaluate a protected remote backend when needed.
- Configure the guest with Ansible, install and validate QEMU Guest Agent, then enable it in Terraform.
- Replace temporary administrative jump access with a scoped management route.
- Review the documentation and source diff for sensitive material before committing or publishing.

See the [Terraform runbook](../../terraform/README.md) for safe repeat execution.
