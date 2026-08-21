# Producer implementation checks

## Scope

This receipt covers the pre-pilot producer implementation. Consumer pilots and lifecycle archive remain incomplete.

## Passed checks

- `cargo test --workspace --all-targets --all-features`: 10 passed, zero failed.
- `cargo clippy --workspace --all-targets --all-features -- -D warnings`: passed.
- `cargo check -p transactional-reconciliation-core --target wasm32-unknown-unknown`: passed.
- `octet-deny-all --workspace -- --all-targets --all-features`: clean with zero findings, warnings, and errors.
- Cairn validation: passed.
- Cairn proposal, design, and tasks gates: passed.
- `nix flake check -L`: passed all checks for `x86_64-linux`.

The unavailable remote builder at `10.10.10.1` did not block local Nix execution.

## Non-claims

These checks do not establish consumer compatibility, persistence truth, transaction atomicity, external effect truth, or release readiness.
