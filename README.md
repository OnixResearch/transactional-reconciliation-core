# transactional-reconciliation-core

`transactional-reconciliation-core` owns product-neutral immutable planning, compare-and-swap transitions, reserve-before-effect ordering, and uncertain-outcome recovery.

The pure core emits commands and classifies observations. Consumers retain storage transactions, clocks, locks, effects, cancellation, cleanup, and product policy.

## Status

This repository is incubating. It currently owns a Cairn extraction package and no implementation.

Stable publication requires independent persistence and effect adapters.

## License

MIT. See `LICENSE`.

## References

- [Lattice](https://github.com/OnixResearch/lattice) — workflow planning and stale-plan rejection source.
- [Mantle](https://github.com/OnixResearch/mantle) — reserve-before-effect and recovery source.
- [Artifact](https://github.com/OnixResearch/artifact) — compare-and-swap binding mechanism reference.
