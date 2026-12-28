# 0003 - Terraform and Cloud-Init for guest provisioning

Date: 2026-12-28 (decision demonstrated by deployment).

Status: Accepted - implemented for the first management VM.

## Context

The lab needs repeatable guest provisioning and an auditable configuration history. A single physical host has limited CPU and RAM, and the first workload must remain lightweight.

## Options considered

| Option | Trade-off |
| --- | --- |
| Manual Proxmox GUI provisioning | Convenient for exploration, but changes are harder to review and reproduce. |
| Shell scripts invoking the API | Flexible, but require additional state tracking, drift detection and lifecycle logic. |
| Terraform with a Cloud-Init template | Declarative lifecycle and reviewable plans, with provider compatibility, state security and a template dependency to manage. |

## Decision

Use Terraform with the BPG Proxmox provider and a pre-created Ubuntu LTS Cloud-Init template. Run Terraform from the development workstation over the private management path. Use full cloning for the first guest, avoiding a shared base-disk dependency at the cost of extra storage. Use Cloud-Init for initial user, SSH key and network settings; reserve subsequent OS configuration for Ansible.

The template is a manually created bootstrap dependency at present. Do not claim end-to-end template automation yet.

## Consequences

The first VM can be created from declarative code, reviewed with plan and tracked in local Terraform state. Version constraints and the generated provider lock file improve reproducibility. State and saved plans may contain infrastructure details and must remain untracked and protected. Local example inputs use synthetic values; credentials are supplied separately.

Resource destruction remains possible. Unreferenced disk deletion is explicitly disabled, but that is not protection for attached disks or data. Review destructive plans and maintain validated backups.

## Validation

Observed: initialization, validation, creation plan, successful apply, running guest, completed Cloud-Init and SSH login. Post-apply plan returned exit code 0. Pending: controlled recreation, template rebuild and backup restoration.

## References

- [Day 02 journal](../journal/day-02-terraform-provisioning.md)
- [Terraform runbook](../../terraform/README.md)
- [ADR 0004](0004-scoped-api-access.md)
