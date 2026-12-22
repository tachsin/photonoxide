# Proofs

Properties of photonoxide's Rust that are proved, not only tested (AGENTS.md, "Proofs go through
Charon, Aeneas and Lean, never Kani"). [Charon](https://github.com/AeneasVerif/charon) extracts the
Rust from the crate, [Aeneas](https://github.com/AeneasVerif/aeneas) translates it into a pure Lean
model, and the theorems are stated and proved in [Lean](https://lean-lang.org) against that model.
Beside them, proofs of a method's mathematics, over the reals or over a stated model of
floating-point rounding, each naming the Rust it backs (`Photonoxide/Fdtd/`): Aeneas doesn't
translate f64 arithmetic, so these are not about a model of the code, and say so. Nothing here is
built or run by the library or the program.

- [`Photonoxide/Cells.lean`](Photonoxide/Cells.lean): the model of
  [`src/fdtd/cells.rs`](../src/fdtd/cells.rs), **generated**, never edited by hand.
- [`Photonoxide/CellsProofs.lean`](Photonoxide/CellsProofs.lean): the theorems about it.
- [`Photonoxide/Fdtd/Stability.lean`](Photonoxide/Fdtd/Stability.lean): the FDTD stability limit,
  over the reals.
- [`Photonoxide/Fdtd/StepRounding.lean`](Photonoxide/Fdtd/StepRounding.lean): the FDTD time step's
  rounding, in a stated model of binary64.
- [`extract.sh`](extract.sh): makes the model again, with the pinned Charon and Aeneas.
- `lakefile.toml`, `lake-manifest.json`, `lean-toolchain`: the Lean project, which requires Aeneas's
  Lean library (its models of Rust's integers and its tactics) at the pinned commit, and Mathlib
  through it.

## What is proved

### The FDTD grid's cells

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

### The FDTD stability limit

[`Photonoxide/Fdtd/Stability.lean`](Photonoxide/Fdtd/Stability.lean), over the reals, for any
finite set of axes (1D, 2D and 3D at once), in a uniform medium of index n: Taflove and Brodwin's
dispersion relation n² sin²(ωΔt/2)/Δt² = Σᵢ sin²(kᵢΔᵢ/2)/Δᵢ² (A. Taflove, M. E. Brodwin, IEEE
Trans. Microw. Theory Tech. 23, 623 (1975), doi:10.1109/TMTT.1975.1128640) and the time step
Δt = C/√(Σᵢ wᵢ) of [`step_from_bound`](../src/fdtd/step.rs), which `fdtd::time_step` (wᵢ = 1/Δᵢ²)
and `Simulation::new` (the weights of `bloch::curl_bound`) call. s = (Δt/n)·√(Σᵢ sin²(kᵢΔᵢ/2)/Δᵢ²).

| Theorem | What it says |
| --- | --- |
| `timeStep_sq_mul_sum` | Δt² Σᵢ wᵢ = C². |
| `courantS_le`, `courantS_le_one` | With aᵢ ≤ wᵢ on every axis, s ≤ C/n, and s ≤ 1 at 0 < C ≤ 1 and n ≥ 1. |
| `relation_arcsin` | At s ≤ 1, ω = (2/Δt) arcsin s satisfies the relation: `fdtd::grid_frequency`'s real branch. |
| `exists_real_frequency_iff` | A real ω satisfies the relation exactly when s ≤ 1. |
| `yee_exists_real_frequency` | At 0 < C ≤ 1 and n ≥ 1, every real wavevector has a real frequency on Yee's grid. |
| `curlBound_exists_real_frequency` | The same with one-cell Bloch axes, weighted as `bloch::curl_bound` weights them. |
| `courantS_nyquist` | At the wavevector kᵢ = π/Δᵢ, s = C/n: the bound is reached. |
| `not_exists_real_frequency_nyquist` | In vacuum at C > 1, that wavevector has no real frequency: it grows. |
| `forall_exists_real_frequency_iff` | In vacuum, every wavevector has a real frequency exactly when C ≤ 1: `Simulation::new`'s guard is the bound that holds on every grid, and no larger one does. |
| `nyquist_mem_of_even` | A periodic grid with an even number of cells carries kᵢ = π/Δᵢ. |
| `sin_sq_lt_one_of_odd` | One with an odd number never reaches sin²(kΔ/2) = 1 (such a grid can have a limit of its own slightly above 1). |
| `complex_frequency` | Past the limit, ω = (2/Δt)(π/2 + i arcosh s) solves the relation over ℂ: the root `fdtd::grid_frequency` returns there. |

### The FDTD time step's rounding

[`Photonoxide/Fdtd/StepRounding.lean`](Photonoxide/Fdtd/StepRounding.lean). In f64,
[`step_from_bound`](../src/fdtd/step.rs) computes Δt = fl(C / fl(√b)), b = Σᵢ wᵢ: one correctly
rounded square root and one correctly rounded division (IEEE 754's, which Rust's `f64::sqrt` and
`/` are). The model it assumes: a positive binary64 value is m·2ᵉ with an integer 2⁵² ≤ m < 2⁵³
and any integer e (the normal range, the exponent unbounded: the results stay normal, as every
grid's do), and a correctly rounded result is a binary64 value nearest to the exact one (round to
nearest even is one; any tie rule will do). With u = 2⁻⁵³, for every real b > 0 and C > 0:

| Theorem | What it says |
| --- | --- |
| `step_le` | Δt ≤ (C/√b)(1 + 2u): the rounded step passes the exact C/√b by less than two units of round-off. |
| `step_lt_courant_one` | At C = 1, Δt < (1 + 1.5u)/√b: an effective Courant number below 1 + 1.67 × 10⁻¹⁶. |

Δt can pass C/√b: at b = 25 and C = 1, √25 = 5 exactly and 1/5 rounds up. The library's tests
([`src/cases/fdtd/step_tests.rs`](../src/cases/fdtd/step_tests.rs)) check that the machine's
square root is the correctly rounded one the model assumes, compare Δt with C/√b exactly in
integers, exhaustively over windows of the inputs where the bounds are tightest and on millions of
random and chosen ones, and find how close the rounding comes to the bounds (δ = 1.957u for any C,
1.492u at C = 1). What it means for a run: past s = 1 + δ the mode kᵢ = π/Δᵢ grows by about
1 + 2√(2δ) a step, about 1 + 4 × 10⁻⁸ at C = 1, 4 % over 10⁶ steps, and from round-off to the
field's size only near 10⁹ steps; it needs C = 1, a uniform medium of index 1 with no loss, and a
periodic grid with an even number of cells along every axis. The library keeps C = 1 and documents
it as marginal in f64 (`fdtd::time_step`, the methods page). Yee's sum Σᵢ 1/Δᵢ² is rounded too, and
so are the update's own coefficients: neither is in this bound.

Each theorem in the two files rests on Lean's standard axioms only (`propext`,
`Classical.choice`, `Quot.sound`), checked as for the cells.

## What isn't

- Floating point, but for the time step's rounding: the cells' theorems are about integers, the
  stability limit's about the reals. The rounding's theorems assume the binary64 model stated
  above (nothing checks that Rust's `/` and `sqrt` are IEEE 754's but the tests, on the machine
  they run on), and the tests still check the bits.
- That the stability and rounding theorems' definitions mean what the Rust computes: they are
  written by hand from it, not extracted.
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
