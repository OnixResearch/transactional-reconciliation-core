## Why

Lattice records durable claims before effects and preserves `PendingUnobserved` uncertainty after crashes. Mantle uses immutable plans and rejects stale execution.

These mechanics apply to deployment, schedulers, package stores, infrastructure control, and any workflow that publishes state before an irreversible effect.

## What Changes

- Extract a product-neutral `transactional-reconciliation-core` from reviewed Lattice and Mantle mechanics.
- Build immutable BLAKE3-identified plans from explicit current and desired state.
- Reject stale plans before publication or effects.
- Model compare-and-swap publication through exact expected and observed revisions.
- Require durable reserve-before-effect ordering.
- Preserve `PendingUnobserved` when an effect result is not durably known.
- Require explicit retry or abandonment with duplicate-risk and unknown-outcome acknowledgements.
- Bind operations and attempts to deterministic idempotency identities.
- Keep persistence, transactions, clocks, effect execution, locks, and cleanup in consumer shells.
- Prove product neutrality with Lattice and Mantle pilots.

## Impact

- **Sources**: Lattice scheduler occurrence recovery and Mantle immutable plan execution
- **New component**: product-neutral `transactional-reconciliation-core`
- **Consumers**: Lattice, Mantle, deployment systems, package stores, schedulers, and infrastructure controllers
- **Compatibility**: consumer databases, operation meanings, and effect implementations remain outside the core
