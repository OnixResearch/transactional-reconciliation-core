# Consumer integration

A consumer supplies all observations and executes all effects.

## Planning

1. Implement `Blake3IdentityDeriver` with the consumer's reviewed BLAKE3 implementation.
2. Normalize product values into stable identities.
3. Supply current revision, desired-state identity, policy identity, prerequisites, and operations.
4. Build one bounded immutable plan with the BLAKE3 identity deriver.
5. Store or review the exact plan identity.

## Publication

1. Supply current facts before the mutation boundary.
2. Request an exact publication intent.
3. Execute the compare-and-swap transaction in the consumer shell.
4. Classify the observed predecessor, successor, and content identity.
5. Stop if the outcome is stale, invalid, or uncertain.

## Persistence uncertainty

If a commit result cannot prove prior or successor state, call `classify_commit` with `OutcomeUnknown`. The decision enters quarantine and returns a reopen intent.

After the shell reopens the store, call `reconcile_read_back` with the exact observed predecessor, reservation row, missing row, or corrupt row.

Only an exact successor clears quarantine as published. An exact predecessor clears quarantine as not published. Missing, corrupt, and conflicting observations stay blocked.

Storage repair makes a store openable. It does not establish product history or effect authority.

## Effect dispatch

1. Create a distinct attempt identity.
2. Build the reservation value.
3. Publish the reservation in the consumer store.
4. Read the exact durable reservation.
5. Classify the commit and reconcile read-back when quarantine is present.
6. Request a published-reservation admission token.
7. Request a dispatch intent only after exact read-back.
8. Execute the product effect in the consumer shell.

## Recovery

An absent or foreign terminal observation produces `PendingUnobserved`. It does not prove that the effect did not occur.

Retry requires a new attempt identity, current plan facts, and duplicate-risk acknowledgement. Abandonment requires unknown-outcome acknowledgement.

## Non-claims

The core does not read a store, run a transaction, obtain time, acquire a lock, execute an effect, authorize an actor, or issue product evidence.
