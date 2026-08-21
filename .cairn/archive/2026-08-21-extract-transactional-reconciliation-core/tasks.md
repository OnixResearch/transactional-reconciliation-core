## Phase 1: Source and failure model

- [x] [serial] r[onix.reconciliation.source_inventory] Record exact Lattice and Mantle source transitions, receipts, and retained shell authority.
- [x] [serial] r[onix.reconciliation.crash_fixtures] Freeze crash-boundary, stale-plan, retry, and abandonment fixtures.
- [x] [serial] r[onix.reconciliation.source_revision] Create the product-neutral crate and immutable Cargo and Nix source boundary.

## Phase 2: Functional core

- [x] [serial] r[onix.reconciliation.immutable_plan] Implement normalized immutable plans and BLAKE3 identities.
- [x] [serial] r[onix.reconciliation.stale_plan] Implement freshness checks at every mutation boundary.
- [x] [serial] r[onix.reconciliation.compare_and_swap] Implement expected-successor publication commands and observation classification.
- [x] [serial] r[onix.reconciliation.reserve_before_effect] Implement reservation states and dispatch preconditions.
- [x] [serial] r[onix.reconciliation.pending_unobserved] Implement crash recovery and exact terminal-attempt binding.
- [x] [serial] r[onix.reconciliation.explicit_retry] Implement acknowledged retry and abandonment transitions.
- [x] [serial] r[onix.reconciliation.idempotency_identity] Implement separate operation and attempt identities.
- [x] [serial] r[onix.reconciliation.functional_core] Keep persistence, clocks, locks, effects, cancellation, and cleanup outside the core.

## Phase 3: Tests and pilots

- [x] [parallel] r[onix.reconciliation.crash_fixtures.negative] Add process-death fixtures before reserve, after reserve, during effect, and before terminal publication.
- [x] [parallel] r[onix.reconciliation.explicit_retry.negative] Add stale, duplicate, foreign-attempt, unacknowledged, and terminal-reuse tests.
- [x] [serial] r[onix.reconciliation.consumer_pilots] Cut Lattice and Mantle focused paths over to the shared core.
- [x] [serial] r[onix.reconciliation.source_revision] Run repository checks, crash probes, consumer pilots, Cairn validation, and all change gates.
