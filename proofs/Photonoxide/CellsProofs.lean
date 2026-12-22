import Photonoxide.Cells

/-!
# The FDTD grid's cells

Proofs about `src/fdtd/cells.rs`, against the model Aeneas made of it (`Photonoxide/Cells.lean`).
A grid has `nx × ny × nz` cells; a field holds one value per cell, cell `(i, j, k)` at index
`(k ny + j) nx + i`. The theorems say that, once `count` has found the number of cells to fit in a
`usize` (the check `Simulation`'s constructors make), the index of every cell of the grid is
computed without overflow or panic, and the index maps the cells one to one onto `0 .. nx ny nz`.

`usize` is Aeneas's `Usize`: 32 or 64 bits, the proofs hold for either; `Usize.max` is its
largest value. The theorems are about the model, which Aeneas made from the Rust; that the model
is the Rust's meaning is what Charon and Aeneas are trusted for.
-/

open Aeneas Aeneas.Std Result

namespace photonoxide.fdtd.cells

/-! ## Arithmetic on the naturals -/

/-- Two digits below their radixes: `a < A` and `b < B` give `a B + b < A B`. -/
private theorem digits_lt {a b A B : Nat} (ha : a < A) (hb : b < B) : a * B + b < A * B :=
  calc a * B + b < a * B + B := Nat.add_lt_add_left hb _
    _ = (a + 1) * B := (Nat.succ_mul a B).symm
    _ ≤ A * B := Nat.mul_le_mul_right _ ha

/-- A number's two digits in radix `B` are unique: `a B + b = a' B + b'` with `b, b' < B` gives
`a = a'` and `b = b'`. -/
private theorem digits_unique {a b a' b' B : Nat} (hb : b < B) (hb' : b' < B)
    (e : a * B + b = a' * B + b') : a = a' ∧ b = b' := by
  have hB : 0 < B := Nat.lt_of_le_of_lt (Nat.zero_le _) hb
  have hmod := congrArg (· % B) e
  have hdiv := congrArg (· / B) e
  simp only [Nat.add_comm (a * B), Nat.add_comm (a' * B)] at hmod hdiv
  rw [Nat.add_mul_mod_self_right, Nat.add_mul_mod_self_right, Nat.mod_eq_of_lt hb,
    Nat.mod_eq_of_lt hb'] at hmod
  rw [Nat.add_mul_div_right _ _ hB, Nat.add_mul_div_right _ _ hB, Nat.div_eq_of_lt hb,
    Nat.div_eq_of_lt hb'] at hdiv
  exact ⟨by simpa using hdiv, hmod⟩

/-! ## `inside` -/

/-- `inside` never fails, and says whether `i < nx`, `j < ny` and `k < nz`. -/
theorem inside_eq (nx ny nz i j k : Usize) :
    inside nx ny nz i j k = ok (decide (i.val < nx.val ∧ j.val < ny.val ∧ k.val < nz.val)) := by
  unfold inside
  simp only [UScalar.lt_equiv]
  by_cases hi : i.val < nx.val <;> by_cases hj : j.val < ny.val <;> simp [hi, hj]

/-- `inside` holds exactly when `i < nx`, `j < ny` and `k < nz`. -/
theorem inside_iff {nx ny nz i j k : Usize} :
    inside nx ny nz i j k = ok true ↔ i.val < nx.val ∧ j.val < ny.val ∧ k.val < nz.val := by
  simp [inside_eq]

/-! ## `count` -/

/-- When `nx ny nz` fits in a `usize`, `count` returns it. -/
theorem count_fits {nx ny nz : Usize} (h : nx.val * ny.val * nz.val ≤ Usize.max) :
    ∃ c, count nx ny nz = ok (some c) ∧ c.val = nx.val * ny.val * nz.val := by
  have s1 := Usize.checked_mul_bv_spec nx ny
  unfold count
  cases h1 : Usize.checked_mul nx ny with
  | none =>
    simp only [h1] at s1
    by_cases hz : nz.val = 0
    · have : nz = 0#usize := by scalar_tac
      refine ⟨0#usize, by simp [lift, this], by simp [hz]⟩
    · have : nx.val * ny.val ≤ nx.val * ny.val * nz.val :=
        Nat.le_mul_of_pos_right _ (Nat.pos_of_ne_zero hz)
      omega
  | some m =>
    simp only [h1] at s1
    have s2 := Usize.checked_mul_bv_spec m nz
    cases h2 : Usize.checked_mul m nz with
    | none =>
      simp only [h2] at s2
      rw [s1.2.1] at s2
      omega
    | some c =>
      simp only [h2] at s2
      refine ⟨c, by simp [lift, h2], ?_⟩
      rw [s2.2.1, s1.2.1]

/-- When `nx ny nz` is more than a `usize` holds, `count` returns `None`. -/
theorem count_overflows {nx ny nz : Usize} (h : Usize.max < nx.val * ny.val * nz.val) :
    count nx ny nz = ok none := by
  have s1 := Usize.checked_mul_bv_spec nx ny
  unfold count
  cases h1 : Usize.checked_mul nx ny with
  | none =>
    have hz : nz ≠ 0#usize := by
      intro hz
      have : nz.val = 0 := by simp [hz]
      simp [this] at h
    simp [lift, hz]
  | some m =>
    simp only [h1] at s1
    have s2 := Usize.checked_mul_bv_spec m nz
    cases h2 : Usize.checked_mul m nz with
    | none => simp [lift, h2]
    | some c =>
      simp only [h2] at s2
      rw [s1.2.1] at s2
      omega

/-- `count` never fails, and returns `some n` only with `n = nx ny nz`. -/
theorem count_some {nx ny nz n : Usize} (h : count nx ny nz = ok (some n)) :
    n.val = nx.val * ny.val * nz.val := by
  rcases Nat.lt_or_ge Usize.max (nx.val * ny.val * nz.val) with o | f
  · rw [count_overflows o] at h
    exact absurd (Result.ok_injective h) (by simp)
  · obtain ⟨c, hc, e⟩ := count_fits f
    rw [hc] at h
    rw [← Option.some.inj (Result.ok_injective h)]
    exact e

/-! ## `index` -/

/-- A computation that satisfies a postcondition returns: its value is `ok v`, with `v` satisfying
it. -/
private theorem exists_of_spec {α : Type} {m : Result α} {p : α → Prop} (h : m ⦃ v => p v ⦄) :
    ∃ v, m = ok v ∧ p v := by
  cases m with
  | ret v => exact ⟨v, rfl, (WP.spec_ok v).mp h⟩
  | vis e k => exact ((WP.spec_vis e k).mp h).elim
  | div => exact (WP.spec_div.mp h).elim

/-- `index` computes `(k ny + j) nx + i` without overflow or panic whenever that value fits in a
`usize` and `i < nx`. -/
theorem index_ok {nx ny i j k : Usize} (hi : i.val < nx.val)
    (h : (k.val * ny.val + j.val) * nx.val + i.val ≤ Usize.max) :
    ∃ r, index nx ny i j k = ok r ∧ r.val = (k.val * ny.val + j.val) * nx.val + i.val := by
  apply exists_of_spec
  have hb : k.val * ny.val + j.val ≤ (k.val * ny.val + j.val) * nx.val :=
    Nat.le_mul_of_pos_right _ (Nat.lt_of_le_of_lt (Nat.zero_le _) hi)
  have h1 : k.val * ny.val ≤ Usize.max := by omega
  have h2 : k.val * ny.val + j.val ≤ Usize.max := by omega
  unfold index
  step as ⟨a, ha⟩
  step as ⟨b, hb'⟩
  have h3 : b.val * nx.val ≤ Usize.max := by rw [hb', ha]; omega
  step as ⟨c, hc⟩
  have h4 : c.val + i.val ≤ Usize.max := by rw [hc, hb', ha]; omega
  step as ⟨r, hr⟩
  rw [hr, hc, hb', ha]

/-- The index of a cell of the grid, on a grid whose `count` is `some n`: computed without
overflow or panic, `(k ny + j) nx + i`, and below `n`. -/
theorem index_spec {nx ny nz i j k n : Usize} (hn : count nx ny nz = ok (some n))
    (h : inside nx ny nz i j k = ok true) :
    ∃ r, index nx ny i j k = ok r ∧ r.val = (k.val * ny.val + j.val) * nx.val + i.val ∧
      r.val < n.val := by
  obtain ⟨hi, hj, hk⟩ := inside_iff.mp h
  have hlt := digits_lt (digits_lt hk hj) hi
  have hn' : nz.val * ny.val * nx.val = n.val := by rw [count_some hn]; ring
  rw [hn'] at hlt
  have hmax : n.val ≤ Usize.max := by scalar_tac
  obtain ⟨r, hr, e⟩ := index_ok (ny := ny) (j := j) (k := k) hi (by omega)
  exact ⟨r, hr, e, e ▸ hlt⟩

/-- Injective: on a grid whose `count` is `some n`, two cells of the grid with the same index are
the same cell. -/
theorem index_injective {nx ny nz i j k i' j' k' n : Usize} (hn : count nx ny nz = ok (some n))
    (h : inside nx ny nz i j k = ok true) (h' : inside nx ny nz i' j' k' = ok true)
    (e : index nx ny i j k = index nx ny i' j' k') : i = i' ∧ j = j' ∧ k = k' := by
  obtain ⟨r, hr, er, -⟩ := index_spec hn h
  obtain ⟨r', hr', er', -⟩ := index_spec hn h'
  rw [hr, hr'] at e
  cases Result.ok_injective e
  obtain ⟨hi, hj, -⟩ := inside_iff.mp h
  obtain ⟨hi', hj', -⟩ := inside_iff.mp h'
  obtain ⟨e1, ei⟩ := digits_unique hi hi' (er.symm.trans er')
  obtain ⟨ek, ej⟩ := digits_unique hj hj' e1
  exact ⟨UScalar.eq_of_val_eq ei, UScalar.eq_of_val_eq ej, UScalar.eq_of_val_eq ek⟩

/-- Surjective: every `m < nx ny nz` is the index of a cell of the grid, the cell
`(m mod nx, (m / nx) mod ny, m / nx / ny)`; with `index_injective`, the index is a bijection from
the grid's cells onto `0 .. nx ny nz`. -/
theorem index_surjective {nx ny nz : Usize} (m : Usize) (hm : m.val < nx.val * ny.val * nz.val) :
    ∃ i j k, inside nx ny nz i j k = ok true ∧ index nx ny i j k = ok m := by
  have hx : 0 < nx.val := Nat.pos_of_ne_zero (by rintro h; simp [h] at hm)
  have hy : 0 < ny.val := Nat.pos_of_ne_zero (by rintro h; simp [h] at hm)
  have bound := m.hBounds
  let i : Usize := UScalar.ofNatCore (m.val % nx.val) (by
    have := Nat.mod_le m.val nx.val; omega)
  let j : Usize := UScalar.ofNatCore (m.val / nx.val % ny.val) (by
    have := Nat.mod_le (m.val / nx.val) ny.val; have := Nat.div_le_self m.val nx.val; omega)
  let k : Usize := UScalar.ofNatCore (m.val / nx.val / ny.val) (by
    have := Nat.div_le_self (m.val / nx.val) ny.val; have := Nat.div_le_self m.val nx.val
    omega)
  have vi : i.val = m.val % nx.val := UScalar.ofNatCore_val_eq _
  have vj : j.val = m.val / nx.val % ny.val := UScalar.ofNatCore_val_eq _
  have vk : k.val = m.val / nx.val / ny.val := UScalar.ofNatCore_val_eq _
  have hi : i.val < nx.val := vi ▸ Nat.mod_lt _ hx
  have hj : j.val < ny.val := vj ▸ Nat.mod_lt _ hy
  have hk : k.val < nz.val := by
    rw [vk, Nat.div_lt_iff_lt_mul hy, Nat.div_lt_iff_lt_mul hx]
    rwa [Nat.mul_assoc, Nat.mul_comm, Nat.mul_comm ny.val] at hm
  have hval : (k.val * ny.val + j.val) * nx.val + i.val = m.val := by
    rw [vi, vj, vk, Nat.div_add_mod', Nat.div_add_mod']
  obtain ⟨r, hr, e⟩ := index_ok (ny := ny) (j := j) (k := k) hi (by rw [hval]; scalar_tac)
  refine ⟨i, j, k, inside_iff.mpr ⟨hi, hj, hk⟩, ?_⟩
  rw [hr, UScalar.eq_of_val_eq (e.trans hval)]

end photonoxide.fdtd.cells

/-! ## The axioms

Each theorem rests on Lean's standard axioms (propext, Classical.choice, Quot.sound) and nothing
else: no `sorry`, no axiom of our own. `lake build` fails if that changes. -/

/-- info: 'photonoxide.fdtd.cells.inside_eq' depends on axioms: [propext, Quot.sound] -/
#guard_msgs in #print axioms photonoxide.fdtd.cells.inside_eq
/-- info: 'photonoxide.fdtd.cells.inside_iff' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in #print axioms photonoxide.fdtd.cells.inside_iff
/-- info: 'photonoxide.fdtd.cells.count_fits' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in #print axioms photonoxide.fdtd.cells.count_fits
/-- info: 'photonoxide.fdtd.cells.count_overflows' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in #print axioms photonoxide.fdtd.cells.count_overflows
/-- info: 'photonoxide.fdtd.cells.count_some' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in #print axioms photonoxide.fdtd.cells.count_some
/-- info: 'photonoxide.fdtd.cells.index_ok' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in #print axioms photonoxide.fdtd.cells.index_ok
/-- info: 'photonoxide.fdtd.cells.index_spec' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in #print axioms photonoxide.fdtd.cells.index_spec
/-- info: 'photonoxide.fdtd.cells.index_injective' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in #print axioms photonoxide.fdtd.cells.index_injective
/-- info: 'photonoxide.fdtd.cells.index_surjective' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in #print axioms photonoxide.fdtd.cells.index_surjective
