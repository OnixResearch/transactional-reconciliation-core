# Persistence classification baseline

## Candidate

- Extraction completion: `4d8b4475252f66553eb5b81025210aec6df2e15f`
- Accepted extraction spec: `.cairn/specs/transactional-reconciliation-core/spec.md`

## Pre-change checks

`cargo test --workspace --all-targets --all-features` passed 10 tests with zero failures.

The extraction already classified effect uncertainty after a durable reservation. It did not classify an uncertain reservation commit, quarantine storage, or reconcile reopened rows.

The Lattice baseline passed scheduler, workflow, approval, repair, and crash-path suites. Redb commit errors still became ordinary store errors.

The Durable Authority State pilot had not yet selected this component.

This baseline records existing behavior only. It does not prove persistence truth, transaction atomicity, or safe uncertain-commit recovery.
