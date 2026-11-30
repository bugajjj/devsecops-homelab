# DevSecOps Homelab

A personal engineering lab for learning how to design, automate, secure and operate infrastructure. This repository is also my technical portfolio and engineering journal: a record of what I build, why I make particular decisions, and what I learn when things fail.

## Current status

Day 01 established the physical host and remote management foundation: a repurposed ASUS VivoPC with a dedicated SSD and HDD, with historical Day 01 inventory of Proxmox VE 9.3.1 and verified running kernel `7.0.14-31-pve`. These versions do not establish the current patch status. Package repositories were configured, the operating system was updated, disk health was checked, and remote connectivity through Tailscale was reported verified. Public management-port exposure has not been independently assessed; exposure assessment and access-policy validation remain pending.

These outcomes are recorded from my Day 01 notes; raw diagnostic output and exact configuration are not included. No infrastructure code or guest workloads are documented yet. Reproducible provisioning, backup and recovery, and access-policy validation remain future work. Repository visibility and publication have not been verified.

Start with the [Day 01 journal](docs/journal/day-01-proxmox-foundation.md) and [current architecture](docs/architecture/current-architecture.md). The accepted decisions are [Proxmox as hypervisor](docs/decisions/0001-proxmox-as-hypervisor.md) and [Tailscale for remote access](docs/decisions/0002-tailscale-for-remote-access.md). The [roadmap](ROADMAP.md) remains a high-level plan rather than an inventory of deployed capabilities; the [changelog](CHANGELOG.md) records repository changes.

## Engineering approach

- Define infrastructure as code and make changes reproducible.
- Consider security during design, implementation and operation.
- Document assumptions, alternatives and technical trade-offs.
- Validate changes and report only evidence actually collected.
- Publish sanitized examples and lessons without exposing sensitive infrastructure details.

## Repository guide

| Path | Purpose |
| --- | --- |
| [docs/journal/](docs/journal/) | Day-numbered engineering notes, outcomes and lessons |
| [docs/architecture/](docs/architecture/) | System context, boundaries and architecture |
| [docs/decisions/](docs/decisions/) | Architecture decision records |
| [docs/troubleshooting/](docs/troubleshooting/) | Investigations and verified resolutions |
| [docs/templates/](docs/templates/) | Reusable journal and decision templates |
| [content/linkedin/](content/linkedin/) | Technical post drafts based on documented work |

## Working on the lab

Start with the [project rules](AGENTS.md). Define the objective and validation criteria for each experiment, document significant decisions, then record actual results and remaining work. Keep documentation aligned with implementation.

Before publishing, review every diff for secrets, private keys, internal addresses, account identifiers and other sensitive details. Ignore rules are a convenience, not a substitute for review. Commits and pushes require my explicit approval.
