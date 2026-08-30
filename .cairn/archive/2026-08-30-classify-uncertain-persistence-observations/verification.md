# Verification

Date: 2026-08-30

## Core

- `cargo test --workspace --all-targets --all-features`: passed. Fourteen positive and negative integration tests passed.
- `cargo clippy --workspace --all-targets --all-features -- -D warnings`: passed.
- `cargo check -p transactional-reconciliation-core --target wasm32-unknown-unknown`: passed.
- `octet-deny-all --workspace -- --all-targets --all-features`: passed with zero findings, warnings, or errors.
- `nix flake check path:$PWD -L --option builders ''`: passed all checks.

## Consumer pilots

- Lattice revision `03ea475b96318c627d1c2f14d133a14947571a44` pins core revision `eb2bd3441753af97bfcb247cef7cc22d72675b62`.
- Lattice `cargo test --test test_scheduler_occurrences`: passed all 15 tests.
- UCAN revision `a7d2c21cbb9a262c048672e09c77c3f0825bdd2d` pins the same core revision.
- UCAN focused durable-authority tests passed 9 tests.
- UCAN Clippy and formatting checks passed.
- UCAN `nix flake check path:$PWD -L --option builders ''`: passed all checks, including 355 nextest tests.

## Lifecycle

- Cairn validation passed before closeout.
- Proposal and design gates passed.

These checks prove bounded behavior over the tested revisions. They do not prove persistence truth, transaction atomicity, authorization correctness, or external effect completion.
