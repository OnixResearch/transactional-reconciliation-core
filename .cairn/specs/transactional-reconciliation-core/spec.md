# Transactional Reconciliation Core Specification

## Purpose

Defines the `transactional-reconciliation-core` capability.

## Requirements

### Requirement: Immutable reconciliation plan
r[onix.reconciliation.immutable_plan] The core MUST produce an immutable BLAKE3-identified plan from explicit current state, desired state, normalized operations, prerequisites, and policy.

#### Scenario: Equal inputs give equal plan
r[onix.reconciliation.immutable_plan.equal]
- GIVEN two equal normalized planning inputs
- WHEN the core builds both plans
- THEN their operations and plan identities are equal

#### Scenario: Changed desired state changes plan
r[onix.reconciliation.immutable_plan.changed]
- GIVEN two planning inputs with different desired-state identities
- WHEN the core builds both plans
- THEN their plan identities are different

#### Scenario: Operation order is canonical
r[onix.reconciliation.immutable_plan.order]
- GIVEN equal independent operations in different input orders
- WHEN the core normalizes both plans
- THEN their canonical plans and identities are equal

### Requirement: Stale-plan rejection
r[onix.reconciliation.stale_plan] The core MUST reject a plan when its observed revision, desired-state identity, policy identity, or prerequisite facts are no longer current.

#### Scenario: Current plan passes
r[onix.reconciliation.stale_plan.current]
- GIVEN current observations that equal every plan precondition
- WHEN the core checks freshness
- THEN the plan remains eligible for the next command

#### Scenario: Revision drift fails
r[onix.reconciliation.stale_plan.revision]
- GIVEN a current revision that differs from the plan revision
- WHEN the core checks freshness
- THEN the next mutation or effect command is denied

#### Scenario: Policy drift fails
r[onix.reconciliation.stale_plan.policy]
- GIVEN a current policy identity that differs from the plan policy
- WHEN the core checks freshness
- THEN the next command is denied

### Requirement: Compare-and-swap publication
r[onix.reconciliation.compare_and_swap] Every control-state publication command MUST bind one exact expected revision and one exact successor revision.

#### Scenario: Exact publication passes
r[onix.reconciliation.compare_and_swap.valid]
- GIVEN a shell observation that replaced the expected revision with the exact successor
- WHEN the core classifies publication
- THEN publication is accepted

#### Scenario: Stale compare-and-swap fails
r[onix.reconciliation.compare_and_swap.stale]
- GIVEN a shell observation that the expected revision was not current
- WHEN the core classifies publication
- THEN the result is stale and no success state is produced

#### Scenario: Wrong successor fails
r[onix.reconciliation.compare_and_swap.successor]
- GIVEN a shell observation that published a revision different from the plan successor
- WHEN the core classifies publication
- THEN the result is invalid or uncertain rather than successful

### Requirement: Reserve before effect
r[onix.reconciliation.reserve_before_effect] The state machine MUST require durable publication of one exact active attempt before it emits an effect-dispatch command.

#### Scenario: Reserved attempt can dispatch
r[onix.reconciliation.reserve_before_effect.valid]
- GIVEN a current plan and a durable reservation observation for its active attempt
- WHEN the core computes the next command
- THEN it can emit dispatch for that attempt

#### Scenario: Unreserved attempt cannot dispatch
r[onix.reconciliation.reserve_before_effect.missing]
- GIVEN a current plan without a durable reservation observation
- WHEN the core computes the next command
- THEN effect dispatch is denied

#### Scenario: Foreign reservation cannot dispatch
r[onix.reconciliation.reserve_before_effect.foreign]
- GIVEN a reservation bound to another plan, operation, or attempt
- WHEN the core computes the next command
- THEN effect dispatch is denied

### Requirement: Pending unobserved recovery
r[onix.reconciliation.pending_unobserved] Recovery MUST return `PendingUnobserved` when the active reserved attempt has no exact durable terminal observation.

#### Scenario: Exact terminal settles attempt
r[onix.reconciliation.pending_unobserved.terminal]
- GIVEN a terminal observation bound to the exact active attempt
- WHEN recovery runs
- THEN the core returns the matching terminal state

#### Scenario: Missing terminal remains unknown
r[onix.reconciliation.pending_unobserved.missing]
- GIVEN a reserved attempt with no exact terminal observation
- WHEN recovery runs
- THEN the core returns `PendingUnobserved`

#### Scenario: Foreign terminal remains unknown
r[onix.reconciliation.pending_unobserved.foreign]
- GIVEN a terminal observation for another attempt
- WHEN recovery runs
- THEN the active attempt remains `PendingUnobserved`

### Requirement: Explicit retry and abandonment
r[onix.reconciliation.explicit_retry] A `PendingUnobserved` attempt MUST move only through explicit acknowledged retry or abandonment transitions.

#### Scenario: Acknowledged retry creates new attempt
r[onix.reconciliation.explicit_retry.retry]
- GIVEN a current plan, a pending attempt, and explicit duplicate-risk acknowledgement
- WHEN retry is planned
- THEN the core creates a distinct reserved attempt identity for the same logical operation

#### Scenario: Unacknowledged retry fails
r[onix.reconciliation.explicit_retry.negative]
- GIVEN a pending attempt without duplicate-risk acknowledgement
- WHEN retry is requested
- THEN retry is denied

#### Scenario: Abandonment preserves unknown outcome
r[onix.reconciliation.explicit_retry.abandon]
- GIVEN a pending attempt and explicit unknown-outcome acknowledgement
- WHEN abandonment is planned
- THEN the core records abandoned unknown without inventing effect failure

#### Scenario: Terminal attempt cannot retry
r[onix.reconciliation.explicit_retry.terminal]
- GIVEN an attempt already in a terminal state
- WHEN retry or abandonment is requested for that attempt
- THEN the transition is denied

### Requirement: Separate idempotency and attempt identities
r[onix.reconciliation.idempotency_identity] Every logical operation MUST have a deterministic idempotency identity and every dispatch MUST have a distinct attempt identity bound to it.

#### Scenario: Same operation keeps idempotency identity
r[onix.reconciliation.idempotency_identity.stable]
- GIVEN two attempts for the same exact operation inputs and generation
- WHEN identities are derived
- THEN their idempotency identities are equal and their attempt identities are different

#### Scenario: Changed operation changes identity
r[onix.reconciliation.idempotency_identity.changed]
- GIVEN two operations with different subject, input, generation, or effect scope
- WHEN idempotency identities are derived
- THEN the identities are different

### Requirement: Pure reconciliation core
r[onix.reconciliation.functional_core] The core MUST perform no persistence, atomic transaction, clock, lock, effect, cancellation, cleanup, file, process, or network operation.

#### Scenario: Explicit observations are sufficient
r[onix.reconciliation.functional_core.explicit]
- GIVEN complete in-memory state and observations
- WHEN the core plans or reduces a transition
- THEN no host service is required

#### Scenario: Command does not prove effect
r[onix.reconciliation.functional_core.non_claim]
- GIVEN an emitted dispatch command
- WHEN a consumer inspects it
- THEN it does not claim that the shell started or completed the effect

### Requirement: Crash-boundary fixtures
r[onix.reconciliation.crash_fixtures] The repository MUST publish deterministic fixtures for each supported process-death and observation boundary.

#### Scenario: Crash fixtures preserve uncertainty
r[onix.reconciliation.crash_fixtures.negative]
- GIVEN crashes before reserve, after reserve, during effect, and before terminal publication
- WHEN recovery runs for each fixture
- THEN every result matches its exact durable observations without inferred success or failure

### Requirement: Independent consumer pilots
r[onix.reconciliation.consumer_pilots] Lattice and Mantle MUST pass focused consumer pilots before stable extraction publication.

#### Scenario: Both consumers pass
r[onix.reconciliation.consumer_pilots.valid]
- GIVEN Lattice occurrence and Mantle stale-plan adapters
- WHEN both run the shared transition fixtures
- THEN both preserve storage and effect authority in their shells

#### Scenario: Product-specific state remains outside
r[onix.reconciliation.consumer_pilots.product]
- GIVEN a shared type that requires a workflow, store path, derivation, or database record
- WHEN extraction readiness is evaluated
- THEN that type is moved into a consumer adapter

### Requirement: Immutable extraction source
r[onix.reconciliation.source_revision] Cargo and Nix consumers MUST select the same immutable reviewed `transactional-reconciliation-core` revision.

#### Scenario: Source identities agree
r[onix.reconciliation.source_revision.agree]
- GIVEN Cargo and Nix declarations
- WHEN source validation runs
- THEN both select the same full revision

### Requirement: Reviewed source inventory
r[onix.reconciliation.source_inventory] The extraction MUST record exact Lattice and Mantle source identities, semantic changes, fixtures, licenses, and retained authority.

#### Scenario: Inventory is complete
r[onix.reconciliation.source_inventory.complete]
- GIVEN the extracted source tree
- WHEN provenance validation runs
- THEN every imported mechanism maps to one reviewed source identity

### Requirement: Persistence observation states
r[onix.reconciliation.persistence_observation] The core MUST distinguish not-published, published, publication-unknown, conflicting, and quarantined persistence states.

#### Scenario: Reservation publication is observed
- GIVEN an exact successor persistence observation
- WHEN the core classifies it
- THEN the reservation becomes published

#### Scenario: Commit result is uncertain
- GIVEN a persistence result that cannot prove prior or successor state
- WHEN the core classifies it
- THEN it returns publication unknown and quarantine

### Requirement: Exact persistence identities
r[onix.reconciliation.persistence_identity] Persistence observations MUST bind plan, operation, attempt, expected predecessor, successor revision, and successor content identity.

#### Scenario: Observation names a foreign attempt
- GIVEN a persistence observation for another attempt
- WHEN classification runs
- THEN the core rejects it

### Requirement: Persistence quarantine
r[onix.reconciliation.persistence_quarantine] An uncertain, repaired, corrupt, or inconsistent observation MUST enter quarantine and emit no normal mutation or dispatch plan.

#### Scenario: Store repair is reported
- GIVEN a consumer reports local store repair
- WHEN the core handles the observation
- THEN it enters quarantine

### Requirement: Read-back reconciliation
r[onix.reconciliation.persistence_reconciliation] Reconciliation MUST classify reopened state as prior, successor, missing, conflicting, or corrupt using exact identities.

#### Scenario: Reopened state is the successor
- GIVEN a quarantined command and a matching reopened successor
- WHEN reconciliation runs
- THEN the core can classify publication as applied

#### Scenario: Reopened state conflicts
- GIVEN reopened state that matches neither prior nor successor
- WHEN reconciliation runs
- THEN the core keeps the operation blocked

### Requirement: Separate uncertainty domains
r[onix.reconciliation.uncertainty_separation] Persistence uncertainty MUST remain distinct from external effect uncertainty.

#### Scenario: Publication is unknown and no effect observation exists
- GIVEN publication-unknown state
- WHEN recovery runs
- THEN it does not create `PendingUnobserved` effect state

### Requirement: Dispatch after observed publication
r[onix.reconciliation.persistence_dispatch] The core MUST admit dispatch only for the exact active attempt in published state.

#### Scenario: Effect dispatch is requested during quarantine
- GIVEN a quarantined operation
- WHEN dispatch admission runs
- THEN dispatch is denied

### Requirement: Consumer ownership
r[onix.reconciliation.persistence_consumers] Consumer pilots MUST retain product schema, policy, authority, persistence adapters, effects, and evidence.

#### Scenario: Consumer pilot selects the core
- GIVEN an immutable published revision
- WHEN a consumer composes it
- THEN the consumer retains every product-specific decision and adapter

### Requirement: Persistence classification validation
r[onix.reconciliation.persistence_validation] The suite MUST contain positive publication and reconciliation tests plus negative uncertain, repair, corruption, conflict, missing, stale, foreign, and dispatch tests.

#### Scenario: Missing state is reopened
- GIVEN an uncertain publication and no reopened row
- WHEN reconciliation runs
- THEN the core returns the specified missing-state result without admitting dispatch
