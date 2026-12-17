//! The cells of an FDTD grid of nx × ny × nz: whether (i, j, k) is one of them, its index in a
//! field's values, (k ny + j) nx + i with i fastest, and how many there are.
//!
//! Integer arithmetic on `usize` and nothing else, so that it can be proved: `proofs/` extracts
//! this file with Charon, Aeneas translates it to Lean, and the theorems there show that the
//! index maps the grid's cells one to one onto 0..nx ny nz, without overflow once [`count`] is
//! `Some` (proofs/README.md). Keep it free of imports and of anything but integers: the proofs'
//! crate compiles this file alone, and a change here is proved again in the same PR.

/// Whether (i, j, k) is a cell of a grid of `nx` × `ny` × `nz` cells.
pub(crate) fn inside(nx: usize, ny: usize, nz: usize, i: usize, j: usize, k: usize) -> bool {
    i < nx && j < ny && k < nz
}

/// The index of cell (i, j, k) in a field's values on a grid of `nx` × `ny` × nz cells,
/// (k ny + j) nx + i: i fastest, then j, then k. On the grid's cells it is below nx ny nz, and
/// doesn't overflow when [`count`] is `Some`.
pub(crate) fn index(nx: usize, ny: usize, i: usize, j: usize, k: usize) -> usize {
    (k * ny + j) * nx + i
}

/// The number of cells, nx ny nz, or `None` when it is more than a `usize` holds. Exactly: when
/// nx ny alone overflows, the product is still 0 if nz is.
pub(crate) fn count(nx: usize, ny: usize, nz: usize) -> Option<usize> {
    match nx.checked_mul(ny) {
        Some(m) => m.checked_mul(nz),
        None => {
            if nz == 0 {
                Some(0)
            } else {
                None
            }
        }
    }
}
