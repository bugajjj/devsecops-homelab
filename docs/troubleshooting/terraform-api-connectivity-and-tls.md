# Terraform API connectivity and TLS

## Symptoms

- SSH to the hypervisor's LAN address from WSL timed out.
- The private overlay connection was available in Windows, but WSL reachability had not yet been established.
- The hypervisor certificate included its configured hostname and LAN address, but not its Tailscale IP.
- A HEAD request returned HTTP 501. A GET request without credentials returned HTTP 401.

## Investigation and resolution

1. TCP tests from Windows to the overlay IP on the SSH and API ports succeeded.
2. SSH from WSL to the same overlay IP succeeded. The earlier timeout was associated with using the LAN address rather than the working overlay path. No WSL networking change or second Tailscale client was needed.
3. The public hypervisor CA certificate was copied over SSH and imported into the WSL trust store.
4. The certificate subject alternative names were inspected; a local hostname mapping directed the matching name to the overlay IP.
5. The API was tested with GET rather than HEAD, without disabling TLS certificate validation.
6. A scoped API token was then used for authenticated version and template reads.

## Verification

- TLS 1.3 negotiated and the certificate hostname and trust chain were verified.
- An unauthenticated GET returned HTTP 401 as expected; authenticated requests returned JSON data.
- Terraform later created the management VM successfully using the same API authentication method.

Exact IP addresses, certificate fingerprints, account names and token values are omitted.

## Lessons and follow-up

Separate routing, transport reachability, certificate trust, hostname verification, authentication and authorization. A successful connection does not establish a complete access-control audit. Replace the temporary local hostname mapping with a managed DNS solution, assess management exposure and document independent SSH host-key verification before relying on the access path long-term.
