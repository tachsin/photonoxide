module

public import Mathlib

/-!
# The FDTD time step's rounding

`step_from_bound` (`src/fdtd/step.rs`) computes the leapfrog's time step Δt = C/√b in f64 as
`courant / bound.sqrt()`: one square root and one division, each correctly rounded to nearest
(IEEE 754's `squareRoot` and `division`, which Rust's `f64::sqrt` and `/` are). So the Δt the
library takes is fl(C / fl(√b)). Over the reals, Δt = C/√b keeps every mode on Yee's grid at a
real frequency for C ≤ 1 (`Stability.lean`); this file bounds how far the two roundings can carry
Δt above C/√b.

The model of binary64 it assumes, stated here (Aeneas at the pinned version doesn't translate f64
arithmetic: proofs/README.md):

* a positive binary64 value is m·2ᵉ with an integer significand 2⁵² ≤ m < 2⁵³ and an integer
  exponent e (`IsBinary64`): the normal range, with the exponent unbounded. The theorems are
  about results that stay normal, as every grid's do (b from 10⁻¹² to 10⁷ µm⁻², C a run's
  Courant number); a subnormal or overflowing Δt is outside them;
* a correctly rounded result is a binary64 value nearest to the exact one (`IsNearest`). Round to
  nearest, ties to even, gives one; the theorems hold whichever value a tie picks.

With u = 2⁻⁵³, the unit round-off:

* `step_le`: Δt ≤ (C/√b)(1 + 2u), for every b > 0 and C > 0;
* `step_lt_courant_one`: at C = 1, Δt < (1 + 1.5u)/√b.

Both can be above C/√b: at b = 25 and C = 1, √25 = 5 exactly and 1/5 rounds up (the library's
tests, `src/cases/fdtd/step_tests.rs`, show it and search for the worst cases).
-/

open Real

public section

namespace Photonoxide.Fdtd

/-- A positive binary64 value of the normal range: m·2ᵉ with an integer significand
2⁵² ≤ m < 2⁵³ and an integer exponent e, unbounded (no overflow, no subnormals). -/
def IsBinary64 (y : ℝ) : Prop :=
  ∃ m e : ℤ, 2 ^ 52 ≤ m ∧ m < 2 ^ 53 ∧ y = m * (2 : ℝ) ^ e

/-- `y` is `x` correctly rounded to nearest: a binary64 value no farther from `x` than any
other. -/
def IsNearest (x y : ℝ) : Prop :=
  IsBinary64 y ∧ ∀ z, IsBinary64 z → |y - x| ≤ |z - x|

/-! ## The binary64 values -/

private lemma IsBinary64.pos {y : ℝ} (h : IsBinary64 y) : 0 < y := by
  obtain ⟨m, e, h1, -, rfl⟩ := h
  have : (0 : ℝ) < m := by
    have : (0 : ℤ) < m := lt_of_lt_of_le (by norm_num) h1
    exact_mod_cast this
  positivity

/-- 2⁵³·2ᵉ is binary64, as 2⁵²·2ᵉ⁺¹. -/
private lemma isBinary64_top (e : ℤ) : IsBinary64 (((2 ^ 53 : ℤ) : ℝ) * 2 ^ e) :=
  ⟨2 ^ 52, e + 1, le_rfl, by norm_num, by rw [zpow_add_one₀ two_ne_zero]; push_cast; ring⟩

/-- The next binary64 value above m·2ᵉ is (m + 1)·2ᵉ. -/
private lemma isBinary64_succ {m e : ℤ} (h1 : 2 ^ 52 ≤ m) (h2 : m < 2 ^ 53) :
    IsBinary64 ((m + 1 : ℤ) * (2 : ℝ) ^ e) := by
  rcases lt_or_eq_of_le (Int.add_one_le_iff.mpr h2) with h | h
  · exact ⟨m + 1, e, by linarith, h, rfl⟩
  · rw [h]; exact isBinary64_top e

private lemma two_zpow_neg_sub (f : ℤ) (k : ℕ) : (2 : ℝ) ^ (-f - k) = 1 / (2 ^ k * 2 ^ f) := by
  rw [zpow_sub₀ two_ne_zero, zpow_neg, zpow_natCast]
  ring

/-! ## Rounding to nearest -/

/-- A binary64 value rounds to itself. -/
private lemma nearest_eq {x y : ℝ} (hx : IsBinary64 x) (hy : IsNearest x y) : y = x := by
  have h := hy.2 x hx
  rw [sub_self, abs_zero] at h
  exact sub_eq_zero.mp (abs_nonpos_iff.mp h)

/-- Rounded to nearest, r = m·2ᶠ is at most half its spacing 2ᶠ below x. -/
private lemma le_add_half {x r : ℝ} {m f : ℤ} (hr : IsNearest x r) (h1 : 2 ^ 52 ≤ m)
    (h2 : m < 2 ^ 53) (hrm : r = m * (2 : ℝ) ^ f) : x ≤ r + 2 ^ f / 2 := by
  have hp : (0 : ℝ) < 2 ^ f := by positivity
  by_contra hx
  replace hx := not_le.mp hx
  have hz : ((m + 1 : ℤ) : ℝ) * 2 ^ f = r + 2 ^ f := by push_cast; rw [hrm]; ring
  have h := hr.2 _ (hz ▸ isBinary64_succ (e := f) h1 h2)
  rw [abs_of_neg (by linarith : r - x < 0)] at h
  have : |r + 2 ^ f - x| < -(r - x) := abs_lt.mpr ⟨by linarith, by linarith⟩
  linarith

/-- Rounded to nearest, y is above x > 0 by at most the factor (1 + 2u)/(1 + u), u = 2⁻⁵³:
y (2⁵³ + 1) ≤ x (2⁵³ + 2). -/
private lemma nearest_mul_le {x y : ℝ} (hx : 0 < x) (hy : IsNearest x y) :
    y * (2 ^ 53 + 1) ≤ x * (2 ^ 53 + 2) := by
  rcases le_or_gt y x with hyx | hxy
  · nlinarith
  obtain ⟨m, e, h1, h2, hym⟩ := hy.1
  have hp : (0 : ℝ) < 2 ^ e := by positivity
  rcases lt_or_eq_of_le h1 with hm | hm
  · -- the binary64 value below y is (m − 1)·2ᵉ, so x ≥ (m − 1/2)·2ᵉ
    have hm' : (2 : ℝ) ^ 52 + 1 ≤ m := by
      have : (2 : ℤ) ^ 52 + 1 ≤ m := Int.add_one_le_iff.mpr hm
      exact_mod_cast this
    have hz : IsBinary64 (((m - 1 : ℤ) : ℝ) * 2 ^ e) :=
      ⟨m - 1, e, Int.le_sub_one_iff.mpr hm, by linarith, rfl⟩
    have h := hy.2 _ hz
    push_cast at h
    rw [abs_of_pos (by linarith : 0 < y - x)] at h
    have hx2 : (m - 1 / 2) * 2 ^ e ≤ x := by
      rcases le_or_gt x ((m - 1) * 2 ^ e) with h' | h'
      · rw [abs_of_nonneg (by linarith)] at h
        nlinarith
      · rw [abs_of_neg (by linarith)] at h
        nlinarith
    nlinarith [mul_le_mul_of_nonneg_right hx2 (by norm_num : (0 : ℝ) ≤ 2 ^ 53 + 2),
      mul_nonneg (sub_nonneg.mpr hm') hp.le]
  · -- y = 2⁵²·2ᵉ, a power of two: the value below it is 2ᵉ⁻¹ away, so x ≥ y − 2ᵉ/4
    subst hm
    have hz : IsBinary64 (((2 ^ 53 - 1 : ℤ) : ℝ) * 2 ^ (e - 1)) :=
      ⟨2 ^ 53 - 1, e - 1, by norm_num, by norm_num, rfl⟩
    have h := hy.2 _ hz
    rw [zpow_sub_one₀ two_ne_zero] at h
    push_cast at h hym
    rw [abs_of_pos (by linarith : 0 < y - x)] at h
    have hx2 : (2 ^ 54 - 1) / 4 * 2 ^ e ≤ x := by
      rcases le_or_gt x ((2 ^ 53 - 1) * (2 ^ e * 2⁻¹)) with h' | h'
      · rw [abs_of_nonneg (by linarith)] at h
        nlinarith
      · rw [abs_of_neg (by linarith)] at h
        nlinarith
    nlinarith

/-- Rounded to nearest, a value x in the binade [2⁵²·2ᵍ, 2⁵³·2ᵍ] moves by at most half its
spacing 2ᵍ. -/
private lemma nearest_sub_le {x y : ℝ} {g : ℤ} (hy : IsNearest x y)
    (h1 : 2 ^ 52 * (2 : ℝ) ^ g ≤ x) (h2 : x ≤ 2 ^ 53 * 2 ^ g) : |y - x| ≤ 2 ^ g / 2 := by
  have hp : (0 : ℝ) < 2 ^ g := by positivity
  set t := x / 2 ^ g with ht
  have hxt : x = t * 2 ^ g := by rw [ht, div_mul_cancel₀ _ hp.ne']
  have hk1 : (⌊t + 1 / 2⌋ : ℝ) ≤ t + 1 / 2 := Int.floor_le _
  have hk2 : t + 1 / 2 < ⌊t + 1 / 2⌋ + 1 := Int.lt_floor_add_one _
  have ht1 : 2 ^ 52 ≤ t := by rw [ht, le_div_iff₀ hp]; linarith
  have ht2 : t ≤ 2 ^ 53 := by rw [ht, div_le_iff₀ hp]; linarith
  have hkl : (2 : ℤ) ^ 52 ≤ ⌊t + 1 / 2⌋ := Int.le_floor.mpr (by push_cast; linarith)
  have hku : ⌊t + 1 / 2⌋ ≤ 2 ^ 53 := by
    have : ⌊t + 1 / 2⌋ < 2 ^ 53 + 1 := Int.floor_lt.mpr (by push_cast; linarith)
    exact Int.lt_add_one_iff.mp this
  have hc : IsBinary64 ((⌊t + 1 / 2⌋ : ℝ) * 2 ^ g) := by
    rcases lt_or_eq_of_le hku with h | h
    · exact ⟨_, g, hkl, h, rfl⟩
    · rw [h]; exact isBinary64_top g
  calc |y - x| ≤ |(⌊t + 1 / 2⌋ : ℝ) * 2 ^ g - x| := hy.2 _ hc
    _ = |(⌊t + 1 / 2⌋ : ℝ) - t| * 2 ^ g := by rw [hxt, ← sub_mul, abs_mul, abs_of_pos hp]
    _ ≤ 1 / 2 * 2 ^ g := by
        gcongr
        rw [abs_le]
        constructor <;> linarith
    _ = 2 ^ g / 2 := by ring

/-! ## The time step -/

/-- **Δt's rounding, any Courant number.** With r = fl(√b) and Δt = fl(C/r), each rounded to
nearest in binary64 (`IsNearest`), Δt ≤ (C/√b)(1 + 2⁻⁵²) for every b > 0 and C > 0: the
rounded step passes the exact C/√b by less than two units of round-off. About
`photonoxide::fdtd::step::step_from_bound` (`courant / bound.sqrt()`), which `fdtd::time_step`
and `Simulation::new` call. -/
theorem step_le {b C r q : ℝ} (hb : 0 < b) (hC : 0 < C) (hr : IsNearest (√b) r)
    (hq : IsNearest (C / r) q) : q ≤ C / √b * (1 + 1 / 2 ^ 52) := by
  obtain ⟨m, f, h1, h2, hrm⟩ := hr.1
  have hp : (0 : ℝ) < 2 ^ f := by positivity
  have hm : (2 : ℝ) ^ 52 ≤ m := by exact_mod_cast h1
  have hr0 : 0 < r := hr.1.pos
  have hq0 : 0 < q := hq.1.pos
  have hs : 0 < √b := Real.sqrt_pos.mpr hb
  -- √b ≤ r + 2ᶠ/2 ≤ r (1 + u)
  have hroot := le_add_half hr h1 h2 hrm
  have hroot' : √b * 2 ^ 53 ≤ r * (2 ^ 53 + 1) := by
    rw [hrm] at hroot ⊢
    nlinarith [mul_le_mul_of_nonneg_right hm hp.le]
  -- q (1 + u) ≤ (C/r)(1 + 2u)
  have hdiv : q * r * (2 ^ 53 + 1) ≤ C * (2 ^ 53 + 2) := by
    calc q * r * (2 ^ 53 + 1) = q * (2 ^ 53 + 1) * r := by ring
      _ ≤ C / r * (2 ^ 53 + 2) * r :=
          mul_le_mul_of_nonneg_right (nearest_mul_le (div_pos hC hr0) hq) hr0.le
      _ = C * (2 ^ 53 + 2) := by field_simp
  rw [div_mul_eq_mul_div, le_div_iff₀ hs]
  nlinarith [mul_le_mul_of_nonneg_left hroot' hq0.le]

/-- **Δt's rounding at C = 1.** With r = fl(√b) and Δt = fl(1/r), each rounded to nearest in
binary64, Δt < (1 + 1.5·2⁻⁵³)/√b for every b > 0: tighter than `step_le`'s 1 + 2⁻⁵², because
1/r carries no rounding of C. About `photonoxide::fdtd::step::step_from_bound` at the Courant
number 1, the largest `Simulation::new` accepts. -/
theorem step_lt_courant_one {b r q : ℝ} (hb : 0 < b) (hr : IsNearest (√b) r)
    (hq : IsNearest (1 / r) q) : q < (1 + 3 / 2 ^ 54) / √b := by
  obtain ⟨m, f, h1, h2, hrm⟩ := hr.1
  have hp : (0 : ℝ) < 2 ^ f := by positivity
  have hs : 0 < √b := Real.sqrt_pos.mpr hb
  have hroot := le_add_half hr h1 h2 hrm
  have hq0 : 0 < q := hq.1.pos
  rw [lt_div_iff₀ hs]
  -- a bound Q ≥ q with Q (r + 2ᶠ/2) < 1 + 1.5u is enough
  suffices ∃ Q, q ≤ Q ∧ Q * (r + 2 ^ f / 2) < 1 + 3 / 2 ^ 54 by
    obtain ⟨Q, hQ, hQr⟩ := this
    calc q * √b ≤ Q * (r + 2 ^ f / 2) := mul_le_mul hQ hroot hs.le (hq0.le.trans hQ)
      _ < 1 + 3 / 2 ^ 54 := hQr
  have hm1 : (2 : ℝ) ^ 52 ≤ m := by exact_mod_cast h1
  have hm2 : (m : ℝ) < 2 ^ 53 := by exact_mod_cast h2
  rcases lt_or_eq_of_le h1 with h1 | h1
  · rcases lt_or_eq_of_le (Int.le_sub_one_iff.mpr h2) with h2 | h2
    · -- 2⁵² < m < 2⁵³ − 1: q is within half a spacing, 2⁻ᶠ⁻¹⁰⁵/2, of 1/r
      have hm1' : (2 : ℝ) ^ 52 + 1 ≤ m := by
        have : (2 : ℤ) ^ 52 + 1 ≤ m := Int.add_one_le_iff.mpr h1
        exact_mod_cast this
      have hm2' : (m : ℝ) ≤ 2 ^ 53 - 2 := by
        have : m ≤ 2 ^ 53 - 2 := by have := Int.le_sub_one_iff.mpr h2; linarith
        exact_mod_cast this
      have hm0 : (0 : ℝ) < m := by linarith
      have hm0' : (m : ℝ) ≠ 0 := hm0.ne'
      have hg := two_zpow_neg_sub f 105
      have hx1 : 2 ^ 52 * (2 : ℝ) ^ (-f - (105 : ℕ)) ≤ 1 / r := by
        rw [hg, hrm, mul_one_div, div_le_div_iff₀ (by positivity) (by positivity)]
        nlinarith [mul_le_mul_of_nonneg_right hm2.le hp.le]
      have hx2 : 1 / r ≤ 2 ^ 53 * (2 : ℝ) ^ (-f - (105 : ℕ)) := by
        rw [hg, hrm, mul_one_div, div_le_div_iff₀ (by positivity) (by positivity)]
        nlinarith [mul_le_mul_of_nonneg_right hm1 hp.le]
      have hnear := nearest_sub_le hq hx1 hx2
      refine ⟨1 / r + 2 ^ (-f - (105 : ℕ)) / 2, by linarith [le_abs_self (q - 1 / r)], ?_⟩
      rw [hg, hrm]
      have he : (1 / ((m : ℝ) * 2 ^ f) + 1 / (2 ^ 105 * 2 ^ f) / 2) * (m * 2 ^ f + 2 ^ f / 2)
          = (2 ^ 106 + m) * (2 * m + 1) / (2 ^ 107 * m) := by
        field_simp
      rw [he, div_lt_iff₀ (mul_pos (by norm_num) hm0)]
      -- in K = 2⁵², to keep the numerals small: (4K² + m)(2m + 1) < 8K²m + 6Km
      generalize hK : (2 : ℝ) ^ 52 = K at hm1'
      replace hK := hK.symm
      have hK4 : 4 ≤ K := by rw [hK]; norm_num
      have e53 : (2 : ℝ) ^ 53 = 2 * K := by rw [hK]; norm_num
      have e106 : (2 : ℝ) ^ 106 = 4 * K ^ 2 := by rw [hK]; norm_num
      have e107 : (2 : ℝ) ^ 107 = 8 * K ^ 2 := by rw [hK]; norm_num
      have e54 : (2 : ℝ) ^ 54 = 4 * K := by rw [hK]; norm_num
      rw [e53] at hm2'
      rw [e106, e107, e54]
      have hrhs : (1 + 3 / (4 * K)) * (8 * K ^ 2 * m) = 8 * K ^ 2 * m + 6 * K * m := by
        field_simp
        ring
      rw [hrhs]
      nlinarith [mul_nonneg (sub_nonneg.mpr hm1') (sub_nonneg.mpr hm2')]
    · -- m = 2⁵³ − 1: 1/r is just above the midpoint 2⁵²·2ᵍ + 2ᵍ/2, g = −f − 105, and
      -- rounds to c = (2⁵² + 1)·2ᵍ or below
      have hm : (m : ℝ) = 2 ^ 53 - 1 := by rw [h2]; norm_num
      have hg := two_zpow_neg_sub f 105
      have hc : IsBinary64 ((2 ^ 52 + 1) * (1 / (2 ^ 105 * 2 ^ f))) :=
        ⟨2 ^ 52 + 1, -f - (105 : ℕ), by norm_num, by norm_num, by rw [hg]; push_cast; ring⟩
      have h := hq.2 _ hc
      have hcx : 1 / r ≤ (2 ^ 52 + 1) * (1 / (2 ^ 105 * 2 ^ f)) := by
        rw [hrm, hm, mul_one_div, div_le_div_iff₀ (by positivity) (by positivity)]
        nlinarith
      rw [abs_of_nonneg (by linarith : (0 : ℝ) ≤ (2 ^ 52 + 1) * (1 / (2 ^ 105 * 2 ^ f)) - 1 / r)]
        at h
      refine ⟨(2 ^ 52 + 1) * (1 / (2 ^ 105 * 2 ^ f)), by linarith [le_abs_self (q - 1 / r)], ?_⟩
      rw [hrm, hm]
      have he : (2 ^ 52 + 1) * (1 / (2 ^ 105 * 2 ^ f)) * ((2 ^ 53 - 1) * 2 ^ f + 2 ^ f / 2)
          = ((2 : ℝ) ^ 52 + 1) * (2 ^ 53 - 1 / 2) / 2 ^ 105 := by
        field_simp
        ring
      rw [he]
      norm_num
  · -- m = 2⁵²: r is a power of two, 1/r is binary64, and q = 1/r
    have hm : (m : ℝ) = 2 ^ 52 := by rw [← h1]; norm_num
    have hx : IsBinary64 (1 / r) := by
      refine ⟨2 ^ 52, -f - (104 : ℕ), le_rfl, by norm_num, ?_⟩
      rw [two_zpow_neg_sub, hrm, hm]
      push_cast
      field_simp; ring
    refine ⟨1 / r, (nearest_eq hx hq).le, ?_⟩
    rw [hrm, hm]
    have he : 1 / (2 ^ 52 * 2 ^ f) * (2 ^ 52 * 2 ^ f + 2 ^ f / 2) = (1 : ℝ) + 1 / 2 ^ 53 := by
      field_simp
    rw [he]
    norm_num

end Photonoxide.Fdtd

end

/-! ## The axioms

Each theorem rests on Lean's standard axioms (propext, Classical.choice, Quot.sound) and nothing
else: no `sorry`, no axiom of our own. `lake build` fails if that changes. -/

/-- info: 'Photonoxide.Fdtd.step_le' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in #print axioms Photonoxide.Fdtd.step_le
/-- info: 'Photonoxide.Fdtd.step_lt_courant_one' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in #print axioms Photonoxide.Fdtd.step_lt_courant_one
