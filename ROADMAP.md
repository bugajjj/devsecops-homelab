# Roadmap

Completed outcomes are based on reported work and supplied validation evidence from Day 01 and Day 02. They have not been independently retested for this repository. Planned work does not represent deployed capabilities, and no delivery dates are committed.

## Completed

### Implementation - Day 01 foundation

- [x] Install Proxmox on the repurposed ASUS VivoPC with a dedicated SSD and HDD.
- [x] Configure package repositories and update the operating system.
- [x] Configure Tailscale remote access.

### Implementation - Day 02 provisioning

- [x] Configure a mounted HDD directory storage for backups, ISO images and container templates.
- [x] Establish a scoped Proxmox API service account and privilege-separated token.
- [x] Import the hypervisor CA and use certificate-validated API connectivity from WSL.
- [x] Prepare an Ubuntu Cloud-Init template and Terraform configuration.
- [x] Provision the first management VM using Terraform.

### Validation - reported and observed

- [x] Verify the running kernel and basic disk-health status; detailed health evidence remains to be recorded.
- [x] Verify management connectivity through Tailscale.
- [x] Verify TLS certificate validation and scoped API authentication.
- [x] Run Terraform initialization, validation, plan and successful apply.
- [x] Verify guest boot, DHCP, SSH login, Cloud-Init completion and sudo access.
- [x] Record reported backup execution; backup scope, task log and restoration remain unverified.

### Documentation

- [x] Establish repository rules, documentation structure and templates.
- [x] Document Day 01 foundation and decisions, and Day 02 provisioning evidence and decisions.
- [x] Document the current logical architecture and Terraform execution guidance.
- [x] Add targeted ignore rules and a dedicated local-artifact directory policy.

## Planned

### Implementation

- [ ] Configure the first guest with Ansible; install and validate QEMU Guest Agent before enabling it in Terraform.
- [ ] Replace the temporary root SSH jump with a scoped remote guest management path.
- [ ] Automate reproducible template construction and generalize VM provisioning where appropriate.
- [ ] Define secret rotation and protected state management, including evaluating a remote backend.
- [ ] Build a lightweight Kubernetes cluster, CI/CD and GitOps workflows.
- [ ] Add monitoring, security tooling and infrastructure quality checks appropriate to the host capacity.
- [ ] Add off-host backup protection.

### Documentation

- [ ] Confirm missing preparation dates, hardware details, selection criteria and retained checksum evidence.
- [ ] Document a threat model, publication boundaries, token lifecycle and recovery access.
- [ ] Document teardown, guest configuration management and backup/recovery procedures.
- [ ] Continue engineering journal and technical post drafts.

### Validation

- [x] Verify post-apply Terraform plan returns exit code 0.
- [ ] Capture post-reboot SSH evidence.
- [ ] Verify controlled recreation of a disposable guest and reproducibility from a clean setup.
- [ ] Review effective authorization with negative tests and validate access policy, device revocation and recovery access.
- [ ] Assess public management-port exposure with a defined scope and sanitized evidence.
- [ ] Retain detailed disk-health and update evidence; test VM backup restoration and failure recovery.
- [ ] Review publication artifacts for sensitive information and validate future workloads.
