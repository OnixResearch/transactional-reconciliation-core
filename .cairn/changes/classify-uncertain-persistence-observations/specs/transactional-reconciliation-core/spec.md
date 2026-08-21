# Transactional Reconciliation Core Delta

## ADDED Requirements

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
