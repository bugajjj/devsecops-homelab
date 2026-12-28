# DevSecOps Homelab

A personal engineering lab for learning how to design, automate, secure and operate infrastructure. This repository is also my technical portfolio and engineering journal: a record of what I build, why I make particular decisions, and what I learn when things fail.

## Current status

Day 01 established the physical Proxmox host and Tailscale remote management foundation. Day 02 added a dedicated HDD directory storage, scoped API access, certificate-validated management connectivity and the first Terraform-provisioned Ubuntu management VM using a Cloud-Init template. The first apply created one resource in 27 seconds; guest boot, initialization and SSH login were observed.

Historical inventory and measured results are documented in the journals, not presented as a current patch or security audit. Backup execution was reported but restore testing remains pending. The post-apply plan confirmed no drift. Controlled recreation, access-policy validation and public management-port exposure assessment remain open. No publication or deployment beyond the reported work is assumed.

Start with the [Day 01 journal](docs/journal/day-01-proxmox-foundation.md), [Day 02 journal](docs/journal/day-02-terraform-provisioning.md) and [current architecture](docs/architecture/current-architecture.md). Review the [decision records](docs/decisions/), [Terraform runbook](terraform/README.md), [roadmap](ROADMAP.md) and [changelog](CHANGELOG.md).

## Engineering approach

- Define infrastructure as code and make changes reproducible.
- Consider security during design, implementation and operation.
- Document assumptions, alternatives and technical trade-offs.
- Validate changes and report only evidence actually collected.
- Publish sanitized examples and lessons without exposing sensitive infrastructure details.

## Repository guide

| Path | Purpose |
| --- | --- |
| [terraform/](terraform/) | Declarative VM provisioning and local execution guidance |
| [docs/journal/](docs/journal/) | Day-numbered engineering notes, outcomes and lessons |
| [docs/architecture/](docs/architecture/) | System context, boundaries and architecture |
| [docs/decisions/](docs/decisions/) | Architecture decision records |
| [docs/troubleshooting/](docs/troubleshooting/) | Investigations and verified resolutions |
| [docs/templates/](docs/templates/) | Reusable journal and decision templates |
| [content/linkedin/](content/linkedin/) | Technical post drafts based on documented work |

## Working on the lab

Start with the [project rules](AGENTS.md). Define the objective and validation criteria for each experiment, document significant decisions, then record actual results and remaining work. Keep documentation aligned with implementation.

Before publishing, review every diff for secrets, private keys, internal addresses, account identifiers and other sensitive details. Ignore rules are a convenience, not a substitute for review. Commits and pushes require my explicit approval.
