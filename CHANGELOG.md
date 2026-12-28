# Changelog

Entries describe completed repository changes. Planned work belongs in [ROADMAP.md](ROADMAP.md).

## Unreleased

### Day 02 - secure Terraform provisioning

- Document the first Terraform-managed Ubuntu VM, the observed deployment result and guest validation.
- Record decisions for Cloud-Init provisioning and scoped API access with verified TLS.
- Document the mounted HDD storage, reported backup execution and remaining recovery validation.
- Update the architecture and roadmap to reflect implemented guest provisioning and explicitly pending checks.
- Add Terraform execution guidance, synthetic example inputs and API connectivity/TLS troubleshooting notes.

### Added

- Day 01 engineering journal covering the Proxmox foundation, reported validation, troubleshooting and lessons learned.
- Current architecture with a sanitized Mermaid diagram and explicit boundaries around unverified configuration.
- Accepted decision records for Proxmox as hypervisor and Tailscale remote access, including trade-offs and follow-up checks.

### Updated

- Repository overview and documentation indexes to reflect the reported Day 01 foundation.
- Roadmap separates completed implementation, documentation and reported checks from planned work.
- Security claims separate remote connectivity from pending public exposure and access-policy assessments.
- Software versions are historical Day 01 inventory; missing dates and selection criteria remain explicit.
- Journal guidance and template use the day-NN-description.md convention.
- Ignore rules protect additional sensitive local artifacts while allowing sanitized examples outside protected directories.

## Repository initialization

### Added

- Project rules for engineering, documentation, security and approval.
- Repository overview and phased roadmap.
- Documentation directories for journal entries, architecture, decisions and troubleshooting.
- Reusable journal and architecture decision templates.
- Directory for LinkedIn technical drafts.
- Ignore rules for local configuration, secrets and generated artifacts.

No infrastructure was implemented as part of repository initialization. Day 01 infrastructure work is documented separately above.
