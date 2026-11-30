# Roadmap

Completed infrastructure outcomes below are reported from Day 01 notes. They have not been independently retested for this repository. Planned work does not represent deployed capabilities, and no delivery dates are committed.

## Completed

### Implementation - reported Day 01 foundation

- [x] Install Proxmox on the repurposed ASUS VivoPC with a dedicated SSD and HDD.
- [x] Configure package repositories and update the operating system.
- [x] Configure Tailscale remote access.

### Validation - reported Day 01 checks

- [x] Verify the running kernel and disk health; detailed evidence remains to be recorded.
- [x] Verify remote connectivity through Tailscale; this does not establish public exposure or access-policy validation.

### Documentation and repository safeguards

- [x] Establish project rules, documentation structure and templates.
- [x] Record the Day 01 journal, architecture diagram and accepted hypervisor and remote-access decisions.
- [x] Document troubleshooting challenges, trade-offs and missing evidence.
- [x] Add targeted ignore rules and a dedicated local-artifact directory policy.

## Planned

### Implementation

- [ ] Select and provision future guest workloads; none are documented as deployed.
- [ ] Capture suitable infrastructure configuration as code and automate provisioning.
- [ ] Define and implement secret handling and management access controls after reviewing the existing configuration.
- [ ] Implement backups and appropriate observability after requirements are defined.
- [ ] Automate quality and security checks appropriate to the eventual infrastructure code.

### Documentation

- [ ] Confirm missing dates, original selection criteria, hardware inventory and storage roles.
- [ ] Expand learning objectives, resource constraints and workload success criteria.
- [ ] Document a threat model and review public-documentation boundaries.
- [ ] Record sanitized repository choices, access configuration and validation evidence.
- [ ] Document provisioning prerequisites, maintenance, teardown and recovery procedures.
- [ ] Define backup and recovery requirements.
- [ ] Continue journal and troubleshooting records; draft technical posts from documented work.

### Validation

- [ ] Assess public management-port exposure with a defined scope and sanitized evidence; no independent assessment is recorded.
- [ ] Validate access policy, device revocation and recovery access.
- [ ] Retain sanitized evidence for version, update and disk-health checks.
- [ ] Verify automated provisioning and reproducibility.
- [ ] Test backup restoration and failure recovery.
- [ ] Validate future workloads and review publication artifacts for sensitive information.
