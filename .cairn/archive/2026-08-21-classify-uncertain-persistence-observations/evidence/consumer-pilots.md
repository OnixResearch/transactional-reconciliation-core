# Persistence consumer pilots

## Shared source

- RID: `rad:z4Tky6zvC8w4Y6c4YBzNxVbq5n752`
- Candidate revision: `3942ec2a1b7a74fff71ad5e0bf7dc022216685e0`

## Lattice

- Pilot commit: `5491f4f8105489e15aa964a12f033070b7d3091b`
- Cargo and Nix select the candidate revision.
- Normal scheduler dispatch requires exact published-reservation admission.
- A focused test classifies an uncertain publication as quarantined, then clears it only after exact successor read-back.
- Scheduler occurrence, daemon, operator, and scoped Clippy checks pass.
- Lattice retains Redb, workflows, attempts, authority, effects, operator actions, and receipts.

## Durable Authority State

- Pilot commit: `6b5cbb18e618b6bf1411af1cc9f59070a3c1beca`
- Cargo and Nix select the candidate revision.
- The existing after-commit lost-observation fault becomes a shared publication-unknown decision.
- Reopen observes the exact Redb replacement and shared reconciliation clears quarantine as published.
- Workspace tests, Clippy, Octet, Nix, and source agreement pass.
- Durable Authority State retains replay, revocation, Redb, synchronization, repair, authority policy, and receipts.

## Non-claims

These pilots do not prove observation truth, storage atomicity, repair completeness, external effect truth, or release readiness.
