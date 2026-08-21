# Tasks: Classify uncertain persistence observations

## Core

- [x] [serial] Record the completed extraction contract and consumer failure-model baselines. r[onix.reconciliation.persistence_observation]
- [x] [serial] Add not-published, published, publication-unknown, conflicting, and quarantined states. r[onix.reconciliation.persistence_observation]
- [x] [serial] Add exact persistence observation and read-back identity contracts. r[onix.reconciliation.persistence_identity]
- [x] [serial] Add pure quarantine, reopen-plan, and reconciliation transitions. r[onix.reconciliation.persistence_quarantine] r[onix.reconciliation.persistence_reconciliation]
- [x] [serial] Keep persistence state separate from external effect state. r[onix.reconciliation.uncertainty_separation]
- [x] [serial] Admit dispatch only for the exact published active attempt. r[onix.reconciliation.persistence_dispatch]

## Tests and pilots

- [x] [parallel] Add positive publication, reopened-successor, reopened-prior, and dispatch tests. r[onix.reconciliation.persistence_validation]
- [x] [parallel] Add uncertain, repair, corrupt, conflict, missing, stale, foreign, and pre-reconciliation dispatch tests. r[onix.reconciliation.persistence_validation]
- [x] [serial] Pilot the published contract in Lattice and Durable Authority State through immutable revisions. r[onix.reconciliation.persistence_consumers]

## Closeout

- [x] [serial] Update claim boundaries and consumer guidance. r[onix.reconciliation.persistence_consumers]
- [x] [parallel] Run workspace tests, all-target Clippy, Octet, Cairn gates, consumer pilots, and Nix checks. r[onix.reconciliation.persistence_validation]

## Verification Coverage

- `Scenario: Reservation publication is observed` -> published transition test
- `Scenario: Commit result is uncertain` -> quarantine test
- `Scenario: Reopened state is the successor` -> reconciliation test
- `Scenario: Effect dispatch is requested during quarantine` -> denial test
- `Scenario: Consumer pilot uses an ambient sibling path` -> dependency rejection check
