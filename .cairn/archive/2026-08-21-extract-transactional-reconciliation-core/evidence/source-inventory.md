# Reviewed source inventory

## Lattice

- Repository: `https://github.com/OnixResearch/lattice`
- Revision: `c513d94d89e901ffa56ae67f375f973e55958e42`
- License boundary: root runtime code is `AGPL-3.0-or-later`; workspace pure-core code declares `MIT`.
- Reviewed paths:
  - `src/scheduler/admission.rs`
  - `src/scheduler/admission/model.rs`
  - `src/scheduler/shell.rs`
  - `src/store/admission.rs`
  - `tests/test_scheduler_occurrences.rs`
  - `tests/test_choregraph_effect_authority.rs`
- Adapted semantics: deterministic occurrence identity, reserve-before-effect ordering, exact active-attempt recovery, `PendingUnobserved`, explicit retry, and acknowledged abandonment.
- Retained by Lattice: workflow identity, Redb schema, transactions, run allocation, authority, effect execution, operator commands, and receipts.

## Mantle

- Repository: `https://github.com/OnixResearch/mantle`
- Revision: `43f07de505a52e5b192536121009741f55703029`
- License boundary: `AGPL-3.0-or-later`.
- Reviewed paths:
  - `src/source_built_fixed_point.rs`
  - `crates/crunch-store/src/gc.rs`
- Adapted semantics: immutable plan identity, stale plan rejection, and current-fact checks before mutation.
- Retained by Mantle: derivation meaning, store paths, filesystem operations, build effects, cleanup, policy, and evidence.

## Extraction boundary

No source file was copied into this repository. The implementation adapts reviewed owner-controlled semantics under the user-authorized OnixResearch reuse grant.

This grant does not change either public license. It does not apply to unrelated recipients or third-party material.
