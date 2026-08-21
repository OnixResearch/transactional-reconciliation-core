# Proposal: Classify uncertain persistence observations

## Why

The extraction change models uncertainty after external effects. Consumers also need product-neutral classification when a reservation or terminal-state commit itself has an uncertain result.

Persistence uncertainty and effect uncertainty are different. A reservation can exist even when its commit result is lost. An effect must not start until that reservation is observed.

## What Changes

- Add product-neutral persistence observations for not applied, applied, outcome unknown, and corrupt or repaired state.
- Add quarantine and reopen state transitions.
- Add exact read-back reconciliation over expected predecessor and successor identities.
- Keep persistence uncertainty separate from external effect uncertainty.
- Require observed reservation publication before dispatch admission.
- Add Lattice and Durable Authority State consumer pilots after the extraction change completes.

## Dependencies

This change depends on `extract-transactional-reconciliation-core` and must not archive before that package completes.

## Non-goals

- Do not implement database transactions, synchronization, repair, or file access.
- Do not define product schemas, authority, workflow, or effect policy.
- Do not claim that supplied persistence observations are true.
