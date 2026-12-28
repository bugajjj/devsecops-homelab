# Terraform provisioning

This directory contains the first declarative VM workload for the homelab. See the [Day 02 journal](../docs/journal/day-02-terraform-provisioning.md) and [provisioning decision](../docs/decisions/0003-terraform-and-cloud-init.md) for observed results and trade-offs.

## Prerequisites

- Terraform CLI and network access to install the pinned BPG provider.
- A reachable Proxmox API with a trusted CA and an endpoint name matching its certificate.
- A dedicated API identity and privilege-separated token with the resource-scoped grants in [ADR 0004](../docs/decisions/0004-scoped-api-access.md).
- An existing Ubuntu Cloud-Init template, target resource pool, accessible VM datastore and network bridge.
- A free VM ID and an existing SSH key pair. Only the public key is read by Terraform.
- A protected local working directory and Terraform state.

The base template and access configuration are bootstrap prerequisites, not managed by this first Terraform stack.

## Configure local inputs

On a new checkout, copy the sanitized example if you do not already have a local input file, then replace all synthetic values with your local configuration:

```bash
test -e terraform.tfvars || cp example.tfvars terraform.tfvars
```

Supply the endpoint and complete API token using environment variables in the same shell. The endpoint below is an example, not a working address. Do not add a username, token secret, private key or actual network identifiers to public example files.

```bash
export PROXMOX_VE_ENDPOINT='https://pve.example.invalid:8006'
read -rsp 'Full API token: ' PROXMOX_VE_API_TOKEN
echo
export PROXMOX_VE_API_TOKEN
```

The token format is `user@realm!token-id=secret`. Do not enable shell tracing or print the value. The provider configuration keeps TLS verification enabled.

## Provision

Run from this directory:

```bash
terraform init
terraform fmt -check
terraform validate
terraform plan -out=first.tfplan
```

Inspect the plan and verify the target VM ID is free. Apply only an approved plan:

```bash
terraform apply first.tfplan
terraform output
```

The first deployment was observed to create one management VM from the template. The virtual machine is configured with 2 vCPUs, 2 GiB RAM and a 25 GiB disk. The guest agent is initially disabled until it is installed and verified inside the guest.

## Verify and maintain

- Confirm the VM is running and its hardware configuration matches the intended values.
- Determine the guest address through the local DHCP leases or a scoped host neighbor-table lookup.
- Connect with the associated SSH private key using the authorized management path. Do not disable SSH host-key verification.
- Check `cloud-init status --wait`, hostname, storage expansion and authorized sudo access.
- Run `terraform plan` after provisioning; record the actual result to assess drift. A no-change plan is a target validation, not a result inferred from a successful apply.
- Before a controlled teardown or recreation, ensure data is disposable or backed up, inspect a destroy plan and obtain approval. This stack can delete the VM and its attached disks.

## State and publication

The repository ignore rules exclude local state, input values, plans and the provider cache. Keep the generated `.terraform.lock.hcl` under version control. Review the diff before committing, including output files and inline comments. Do not commit raw deployment logs or local addresses. Environment variables reduce accidental credential inclusion in files but are not a substitute for protected execution and secret lifecycle management.

```bash
git check-ignore terraform.tfvars first.tfplan terraform.tfstate
unset PROXMOX_VE_API_TOKEN
```

A secure remote state backend, automated template creation, guest configuration through Ansible and restore testing remain future work.
