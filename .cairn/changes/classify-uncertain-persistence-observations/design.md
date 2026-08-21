# Design: Classify uncertain persistence observations

## Context

Reserve-before-effect ordering requires two proofs from the consumer shell. The reservation became visible under the selected persistence profile, and the effect result was later observed or remains unknown.

The core can classify supplied facts but cannot read a store or execute an effect.

## Decisions

### Decision: Persistence has its own state machine

States are `NotPublished`, `Published`, `PublicationUnknown`, `Conflicting`, and `Quarantined`.

Effect states remain separate. No convenience conversion merges the two machines.

### Decision: Observations bind exact identities

A persistence observation binds plan, operation, attempt, expected predecessor, successor revision, and successor content identity.

Read-back classifies prior, successor, missing, conflicting, or corrupt state.

### Decision: Unknown enters quarantine

An uncertain commit, repair notice, corruption report, or invalid row produces a quarantine transition. The core emits a reopen-and-observe command, not a database action.

### Decision: Dispatch admission is strict

Dispatch is admitted only for the exact active attempt in `Published`. Unknown, conflicting, quarantined, prior, or foreign state denies dispatch.

### Decision: Consumer pilots retain ownership

Lattice retains workflow and effect policy. Durable Authority State retains replay and authority policy. Both retain adapters and evidence.

## Test Design

Positive tests cover observed publication, reopened successor, reopened prior, and dispatch after exact publication.

Negative tests cover uncertain commit, repair, corrupt state, conflicting successor, missing state, stale plan, foreign attempt, and dispatch before reconciliation.

## Claim Boundary

The core proves deterministic planning and classification over values. It does not prove persistence, atomicity, external effects, or consumer integration.
