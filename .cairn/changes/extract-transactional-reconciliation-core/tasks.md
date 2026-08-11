## Phase 1: Source and failure model

- [ ] [serial] r[onix.reconciliation.source_inventory] Record exact Lattice and Mantle source transitions, receipts, and retained shell authority.
- [ ] [serial] r[onix.reconciliation.crash_fixtures] Freeze crash-boundary, stale-plan, retry, and abandonment fixtures.
- [ ] [serial] r[onix.reconciliation.source_revision] Create the product-neutral crate and immutable Cargo and Nix source boundary.

## Phase 2: Functional core

- [ ] [serial] r[onix.reconciliation.immutable_plan] Implement normalized immutable plans and BLAKE3 identities.
- [ ] [serial] r[onix.reconciliation.stale_plan] Implement freshness checks at every mutation boundary.
- [ ] [serial] r[onix.reconciliation.compare_and_swap] Implement expected-successor publication commands and observation classification.
- [ ] [serial] r[onix.reconciliation.reserve_before_effect] Implement reservation states and dispatch preconditions.
- [ ] [serial] r[onix.reconciliation.pending_unobserved] Implement crash recovery and exact terminal-attempt binding.
- [ ] [serial] r[onix.reconciliation.explicit_retry] Implement acknowledged retry and abandonment transitions.
- [ ] [serial] r[onix.reconciliation.idempotency_identity] Implement separate operation and attempt identities.
- [ ] [serial] r[onix.reconciliation.functional_core] Keep persistence, clocks, locks, effects, cancellation, and cleanup outside the core.

## Phase 3: Tests and pilots

- [ ] [parallel] r[onix.reconciliation.crash_fixtures.negative] Add process-death fixtures before reserve, after reserve, during effect, and before terminal publication.
- [ ] [parallel] r[onix.reconciliation.explicit_retry.negative] Add stale, duplicate, foreign-attempt, unacknowledged, and terminal-reuse tests.
- [ ] [serial] r[onix.reconciliation.consumer_pilots] Cut Lattice and Mantle focused paths over to the shared core.
- [ ] [serial] r[onix.reconciliation.source_revision] Run repository checks, crash probes, consumer pilots, Cairn validation, and all change gates.
