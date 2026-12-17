# Proofs

Properties of photonoxide's Rust that are proved, not only tested (AGENTS.md, "Proofs go through
Charon, Aeneas and Lean, never Kani"). [Charon](https://github.com/AeneasVerif/charon) extracts the
Rust from the crate, [Aeneas](https://github.com/AeneasVerif/aeneas) translates it into a pure Lean
model, and the theorems are stated and proved in [Lean](https://lean-lang.org) against that model.
Nothing here is built or run by the library or the program.

- [`Photonoxide/Cells.lean`](Photonoxide/Cells.lean): the model of
  [`src/fdtd/cells.rs`](../src/fdtd/cells.rs), **generated**, never edited by hand.
- [`Photonoxide/CellsProofs.lean`](Photonoxide/CellsProofs.lean): the theorems about it.
- [`extract.sh`](extract.sh): makes the model again, with the pinned Charon and Aeneas.
- `lakefile.toml`, `lake-manifest.json`, `lean-toolchain`: the Lean project, which requires Aeneas's
  Lean library (its models of Rust's integers and its tactics) at the pinned commit, and Mathlib
  through it.

## What is proved

The FDTD grid's cells ([`src/fdtd/cells.rs`](../src/fdtd/cells.rs)): a grid of nx × ny × nz cells,
whose fields hold one value per cell, cell (i, j, k) at index (k ny + j) nx + i. `Simulation`'s
constructors refuse a grid whose `count` is `None`, and its `inside` and `index` (in
[`src/fdtd.rs`](../src/fdtd.rs)) call these functions. For a `usize` of 32 or 64 bits:

| Theorem | What it says |
| --- | --- |
| `inside_eq`, `inside_iff` | [`inside`](../src/fdtd/cells.rs) never fails, and holds exactly when i < nx, j < ny and k < nz. |
| `count_fits` | [`count`](../src/fdtd/cells.rs) returns `Some(nx ny nz)` when the product fits in a `usize`. |
| `count_overflows` | `count` returns `None` when it doesn't. |
| `count_some` | `count` returns `Some(n)` only with n = nx ny nz. |
| `index_ok` | [`index`](../src/fdtd/cells.rs) computes (k ny + j) nx + i without overflow or panic when i < nx and that value fits. |
| `index_spec` | On a grid whose `count` is `Some(n)`, the index of every cell inside is computed without overflow or panic, and is below n. |
| `index_injective` | On such a grid, two cells inside with the same index are the same cell. |
| `index_surjective` | Every m < nx ny nz is the index of a cell inside: with `index_injective`, the index is a bijection from the cells onto 0 .. nx ny nz. |

Each rests on Lean's standard axioms only (`propext`, `Classical.choice`, `Quot.sound`): the end of
`CellsProofs.lean` checks `#print axioms` for each with `#guard_msgs`, so `lake build` fails if a
`sorry` or another axiom creeps in.

## What isn't

- Floating point: none of this is about `f64`. A theorem about f64 numbers would say what it
  assumes of them (exact reals, or a stated model of rounding), and the tests still check the bits.
- That the model means what the Rust means: Charon and Aeneas are trusted for that.
- The rest of FDTD's indexing: the kernel's own loops, the smoothing's and the monitors' decoding
  of an index back to (i, j, k), the adjoint's design region (`src/fdtd/adjoint.rs`, its `index`
  over a sub-box), and FDFD's `Grid3d::index` and `Grid3d::cells`, which the same arithmetic would
  cover once they call these functions.

## The versions

| Tool | Version |
| --- | --- |
| Aeneas | commit [`ab0f217`](https://github.com/AeneasVerif/aeneas/commit/ab0f2177190919e93e9ad19ede397c239ab229eb), release `nightly-2026.12.17-ab0f217` |
| Charon | 0.1.343, commit [`bea3fcc`](https://github.com/AeneasVerif/charon/commit/bea3fcc27f625ee05ffe2a1acd1d761e8d2f32b9) (Aeneas's `charon-pin`), on its nightly Rust (nightly-2026-11-25) |
| Lean | v4.36.0 (`lean-toolchain`, Aeneas's) |

`extract.sh` refuses any other Charon or Aeneas. To move to a newer Aeneas, change its commit in
`lakefile.toml` (then `lake update`), `lean-toolchain` to its `backends/lean/lean-toolchain`, the
two versions in `extract.sh` and the table above, Charon to the commit its `charon-pin` names,
and make the model again: one pull request.

## Checking and making again

```sh
just proofs            # Mathlib's built files (lake exe cache get), then lake build
just proofs-extract    # the model made again from the Rust (CHARON and AENEAS, else on PATH)
```

`just proofs` needs [elan](https://github.com/leanprover/elan) only. `just proofs-extract` needs
Charon built from its commit (`cargo build --release` in its `charon/` folder, after
`git submodule update --init`; its own `rust-toolchain` file installs its nightly Rust) and
Aeneas's release binary for the commit (`aeneas-<system>.tar.gz` of the release above), on Linux or
macOS. Charon builds the crate with its nightly Rust in `target/charon` (or `$CARGO_TARGET_DIR`).

A change to `src/fdtd/cells.rs` makes the model again, in the same pull request: CI's Proofs
workflow (`.github/workflows/proofs.yml`) makes it from the Rust and fails when it isn't the
committed file, and runs `lake build`, on every pull request that touches `proofs/` or
`src/fdtd/cells.rs`.
