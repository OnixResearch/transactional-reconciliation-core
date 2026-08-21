# Consumer pilot evidence

## Shared source

- RID: `rad:z4Tky6zvC8w4Y6c4YBzNxVbq5n752`
- Revision: `606489b5f40298181214bb76bc3457b607f225d9`
- Source: `https://seed.radicle.garden/z4Tky6zvC8w4Y6c4YBzNxVbq5n752.git`

## Lattice

- Pilot commit: `149843c2378e8c3cce8f47c420c2a8a9e53d6bc1`
- Adapter path: `src/reconciliation.rs`
- Runtime boundary: exact shared reservation admission runs after the Redb occurrence claim and before scheduler effect execution.
- Passed: two adapter tests, fourteen occurrence tests, fourteen scheduler tests, scoped Clippy, and Nix source agreement.
- Retained by Lattice: workflow policy, Redb schema, transactions, attempts, authority, effects, operator actions, and receipts.

## Mantle

- Pilot commit: `0998b0e7f2e8754cbc9490d678731198866a70a5`
- Pilot path: `tests/transactional_reconciliation_pilot.rs`
- Boundary: canonical Mantle GC plan identity becomes a shared desired-state fact for exact freshness and reservation checks.
- Passed: exact-plan admission, changed-plan rejection, and Nix source agreement.
- Retained by Mantle: GC policy, path meaning, store mutation, effect authority, and evidence.

## Compatibility finding

The first direct BLAKE3 dependency could not satisfy both consumer patch cohorts. Revision `606489b5f40298181214bb76bc3457b607f225d9` uses a pure `Blake3IdentityDeriver` port instead.

Each consumer retains its reviewed BLAKE3 implementation. The shared core retains canonical framing and identity use.

## Non-claims

These pilots do not prove persistence truth, transaction atomicity, external effect truth, exactly-once behavior, or release readiness.
