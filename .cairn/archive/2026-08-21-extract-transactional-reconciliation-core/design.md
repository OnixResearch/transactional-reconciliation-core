## Context

A process can fail before publication, after publication but before effect start, during the effect, or after the effect but before terminal recording. Ordinary success and failure types cannot represent every crash boundary.

The shared core must plan and classify finite state transitions. It cannot claim database atomicity or external effect truth.

## Decisions

### Decision: Plans are immutable values

**Choice:** A plan binds the observed revision, desired-state identity, normalized operations, prerequisites, effect classes, idempotency identities, and policy profile.

**Rationale:** Execution must not reinterpret mutable desired state after review.

### Decision: Recheck freshness before each mutation boundary

**Choice:** The shell supplies current observations before reserve publication, effect dispatch, and terminal publication. The core rejects a changed revision or plan identity.

**Rationale:** A valid old plan is not authority over new state.

### Decision: Publication uses compare-and-swap facts

**Choice:** The core plans exact expected and successor revisions and classifies shell-provided compare-and-swap observations.

**Rationale:** The core can validate publication semantics without owning a database or filesystem transaction.

### Decision: Reserve before effects

**Choice:** The shell must durably publish one attempt reservation before it starts the effect. A missing reservation blocks dispatch.

**Rationale:** Restart recovery needs a durable identity for every possible external effect.

### Decision: Preserve unknown outcomes

**Choice:** If no exact terminal observation can be bound to the active attempt, recovery returns `PendingUnobserved`.

**Rationale:** Absence of a result is not proof that an effect did not occur.

### Decision: Retry and abandonment are explicit transitions

**Choice:** Retry creates a new attempt after a duplicate-risk acknowledgement and current-plan check. Abandonment records unknown outcome after explicit acknowledgement.

**Rationale:** Automatic retry can duplicate an unrecorded effect.

### Decision: Idempotency identity is separate from attempt identity

**Choice:** One logical operation has a deterministic idempotency identity. Every dispatch has a unique reserved attempt identity bound to it.

**Rationale:** Retries need stable operation correlation without reusing one attempt record.

### Decision: Core emits commands and checks observations

**Choice:** The core is a pure state machine over values. Consumer shells own persistence, atomic transactions, clocks, locks, effects, cancellation, and cleanup.

**Rationale:** A reusable core cannot claim external transaction or effect behavior.

## Risks / Trade-offs

- Consumers need durable storage that can atomically reserve control records.
- Some external systems cannot provide idempotency keys or terminal lookup.
- `PendingUnobserved` requires operator or product policy instead of automatic progress.
- A valid transition proves internal state-machine consistency only, not external effect truth.
