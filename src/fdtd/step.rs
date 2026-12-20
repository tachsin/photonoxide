//! The leapfrog's time step from the curl's bound, Δt = C/√b: the one place the library computes
//! it, for [`time_step`](super::time_step) and `Simulation::new` alike.
//!
//! What `proofs/` proves about it (proofs/README.md):
//!
//! - Over the reals, Δt² b = C² (`Photonoxide.Fdtd.timeStep_sq_mul_sum`), and C ≤ 1 is the
//!   stability limit every grid keeps and no larger one does
//!   (`Photonoxide.Fdtd.forall_exists_real_frequency_iff`), in
//!   `proofs/Photonoxide/Fdtd/Stability.lean`.
//! - In f64, [`step_from_bound`] is one correctly rounded square root and one correctly rounded
//!   division, fl(C / fl(√b)), and that is what `proofs/Photonoxide/Fdtd/StepRounding.lean`
//!   assumes of it, in a stated model of binary64 rounding to nearest: Δt ≤ (C/√b)(1 + 2⁻⁵²) for
//!   every b and C (`step_le`), and at C = 1, Δt < (1 + 1.5 · 2⁻⁵³)/√b (`step_lt_courant_one`),
//!   an effective Courant number up to 1 + 1.67 × 10⁻¹⁶, while Δt stays a normal f64. The
//!   rounding can put Δt above C/√b; the tests in `src/cases/fdtd/step_tests.rs` find where, in
//!   exact integer arithmetic.
//!
//! Keep it to that square root and that division, in that order: the proof is about them, and
//! every result's bits depend on them.

/// Δt = C/√b for the curl's bound `bound` = b (Σᵢ 1/Δᵢ² on Yee's grid) and the Courant number
/// `courant` = C: one correctly rounded square root and one correctly rounded division.
pub(crate) fn step_from_bound(bound: f64, courant: f64) -> f64 {
    courant / bound.sqrt()
}

/// Yee's bound Σᵢ 1/Δᵢ² for the cells `cells`, summed in their order.
pub(crate) fn yee_bound(cells: &[f64]) -> f64 {
    cells.iter().map(|d| 1.0 / (d * d)).sum()
}
