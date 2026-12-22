module

public import Mathlib

/-!
# The FDTD stability limit

Yee's scheme in a uniform medium of refractive index `n` has Taflove and Brodwin's numerical
dispersion relation (A. Taflove, M. E. Brodwin, IEEE Trans. Microw. Theory Tech. 23, 623 (1975),
doi:10.1109/TMTT.1975.1128640):

  n² sin²(ωΔt/2)/Δt² = Σᵢ sin²(kᵢΔᵢ/2)/Δᵢ².

With s = (Δt/n)·√(Σᵢ sin²(kᵢΔᵢ/2)/Δᵢ²), a real ω satisfies it if and only if s ≤ 1, and then
ω = (2/Δt)·arcsin s. photonoxide takes Δt = C/√(Σᵢ wᵢ) with 0 < C ≤ 1 in `step_from_bound`
(`src/fdtd/step.rs`), which `fdtd::time_step` and `Simulation::new` call, the weights from
`bloch::curl_bound`. This file proves, over the reals and for any finite set of axes (1D, 2D and
3D at once):

* `timeStep_sq_mul_sum`: Δt² · Σ wᵢ = C²;
* `courantS_le`, `courantS_le_one`: if 0 ≤ aᵢ ≤ wᵢ, then s ≤ C/n ≤ 1;
* `exists_real_frequency_iff`: a real ω exists if and only if s ≤ 1;
* `yee_exists_real_frequency`, `curlBound_exists_real_frequency`: every wavevector has a real
  frequency on Yee's grid at C ≤ 1, with one-cell Bloch axes as `curl_bound` counts them;
* `not_exists_real_frequency_nyquist`, `forall_exists_real_frequency_iff`: at C > 1 the Nyquist
  wavevector kᵢ = π/Δᵢ has none, so C ≤ 1 is the bound that holds on every grid and no larger
  bound does; `nyquist_mem_of_even` puts that wavevector on a periodic grid with an even number
  of cells, and `sin_sq_lt_one_of_odd` says an odd number never reaches it;
* `complex_frequency`: past the limit, ω = (2/Δt)(π/2 + i·arcosh s) solves the relation over ℂ.

These are theorems about the method's mathematics, not about a model of the Rust
(proofs/README.md): over the reals, with no rounding. What the f64 rounding of Δt adds is in
`StepRounding.lean`.
-/

open Real Finset

public section

namespace Photonoxide.Fdtd

variable {ι : Type*} [Fintype ι]

/-- The leapfrog's time step Δt = C/√(Σᵢ wᵢ) for the weights `w` and the Courant number `C`:
`step_from_bound` in `src/fdtd/step.rs`, with wᵢ = 1/Δᵢ² from `fdtd::time_step` and with the
weights of `bloch::curl_bound` from `Simulation::new`. -/
noncomputable def timeStep (w : ι → ℝ) (C : ℝ) : ℝ := C / √(∑ i, w i)

/-- Yee's weight along an axis the field varies along, 1/Δᵢ². -/
noncomputable def yeeWeight (Δ : ι → ℝ) (i : ι) : ℝ := 1 / Δ i ^ 2

/-- The right side of Taflove and Brodwin's relation, Σᵢ sin²(kᵢΔᵢ/2)/Δᵢ², for the cells `Δ`
and the wavevector `k`. -/
noncomputable def dispersionSum (Δ k : ι → ℝ) : ℝ := ∑ i, sin (k i * Δ i / 2) ^ 2 / Δ i ^ 2

/-- s = (Δt/n)·√A, with A the right side of Taflove and Brodwin's relation: the `s` of
`photonoxide::fdtd::grid_frequency`. -/
noncomputable def courantS (Δt n A : ℝ) : ℝ := Δt / n * √A

/-- **The time step's identity.** With Σᵢ wᵢ > 0 and Δt = C/√(Σᵢ wᵢ), Δt² · Σᵢ wᵢ = C².
About `photonoxide::fdtd::time_step` (wᵢ = 1/Δᵢ²) and `Simulation::new`
(`step_from_bound(sum, courant)`, the sum from `bloch::curl_bound`); Taflove and Brodwin,
doi:10.1109/TMTT.1975.1128640. -/
theorem timeStep_sq_mul_sum (w : ι → ℝ) (C : ℝ) (hw : 0 < ∑ i, w i) :
    timeStep w C ^ 2 * ∑ i, w i = C ^ 2 := by
  unfold timeStep
  rw [div_pow, sq_sqrt hw.le]
  field_simp

/-- **Sufficiency, general weights.** If aᵢ ≤ wᵢ along every axis, Σᵢ wᵢ > 0, C ≥ 0, n > 0 and
Δt = C/√(Σᵢ wᵢ), then s = (Δt/n)·√(Σᵢ aᵢ) ≤ C/n. About `photonoxide::fdtd::Simulation::new`
and `bloch::curl_bound` (the weights wᵢ), and `grid_frequency` (the `s`); Taflove and Brodwin,
doi:10.1109/TMTT.1975.1128640. -/
theorem courantS_le (a w : ι → ℝ) {C n : ℝ} (haw : ∀ i, a i ≤ w i) (hw : 0 < ∑ i, w i)
    (hC : 0 ≤ C) (hn : 0 < n) :
    courantS (timeStep w C) n (∑ i, a i) ≤ C / n := by
  unfold courantS timeStep
  have hA : √(∑ i, a i) ≤ √(∑ i, w i) := sqrt_le_sqrt (sum_le_sum fun i _ ↦ haw i)
  have hW : 0 < √(∑ i, w i) := sqrt_pos.mpr hw
  calc C / √(∑ i, w i) / n * √(∑ i, a i) ≤ C / √(∑ i, w i) / n * √(∑ i, w i) := by gcongr
    _ = C / n := by field_simp

/-- **Sufficiency, general weights, at the guard.** With 0 < C ≤ 1 (the guard of
`photonoxide::fdtd::Simulation::new`) and n ≥ 1, aᵢ ≤ wᵢ gives s ≤ 1. Taflove and Brodwin,
doi:10.1109/TMTT.1975.1128640. -/
theorem courantS_le_one (a w : ι → ℝ) {C n : ℝ} (haw : ∀ i, a i ≤ w i) (hw : 0 < ∑ i, w i)
    (hC : 0 < C) (hC1 : C ≤ 1) (hn : 1 ≤ n) :
    courantS (timeStep w C) n (∑ i, a i) ≤ 1 :=
  (courantS_le a w haw hw hC.le (by linarith)).trans
    ((div_le_one (by linarith)).mpr (hC1.trans hn))

/-- At s ≤ 1, ω = (2/Δt)·arcsin s satisfies Taflove and Brodwin's relation
n² sin²(ωΔt/2)/Δt² = A: the real branch of `photonoxide::fdtd::grid_frequency`;
doi:10.1109/TMTT.1975.1128640. -/
theorem relation_arcsin {Δt n A : ℝ} (hΔt : 0 < Δt) (hn : 0 < n) (hA : 0 ≤ A)
    (hs : courantS Δt n A ≤ 1) :
    n ^ 2 * sin (2 / Δt * arcsin (courantS Δt n A) * Δt / 2) ^ 2 / Δt ^ 2 = A := by
  have hs0 : 0 ≤ courantS Δt n A := by unfold courantS; positivity
  have h : 2 / Δt * arcsin (courantS Δt n A) * Δt / 2 = arcsin (courantS Δt n A) := by
    field_simp
  rw [h, sin_arcsin (by linarith) hs]
  unfold courantS
  rw [mul_pow, div_pow, sq_sqrt hA]
  field_simp

/-- **A real frequency exists exactly when s ≤ 1.** For Δt > 0, n > 0 and A ≥ 0, some real ω
satisfies n² sin²(ωΔt/2)/Δt² = A if and only if s = (Δt/n)·√A ≤ 1. About
`photonoxide::fdtd::grid_frequency`'s two branches; Taflove and Brodwin,
doi:10.1109/TMTT.1975.1128640. -/
theorem exists_real_frequency_iff {Δt n A : ℝ} (hΔt : 0 < Δt) (hn : 0 < n) (hA : 0 ≤ A) :
    (∃ ω : ℝ, n ^ 2 * sin (ω * Δt / 2) ^ 2 / Δt ^ 2 = A) ↔ courantS Δt n A ≤ 1 := by
  constructor
  · rintro ⟨ω, hω⟩
    have hs0 : 0 ≤ courantS Δt n A := by unfold courantS; positivity
    have hsq : courantS Δt n A ^ 2 = sin (ω * Δt / 2) ^ 2 := by
      unfold courantS
      rw [mul_pow, div_pow, sq_sqrt hA, ← hω]
      field_simp
    have := sin_sq_le_one (ω * Δt / 2)
    nlinarith
  · intro hs
    exact ⟨_, relation_arcsin hΔt hn hA hs⟩

private lemma sum_yeeWeight_pos [Nonempty ι] {Δ : ι → ℝ} (hΔ : ∀ i, 0 < Δ i) :
    0 < ∑ i, yeeWeight Δ i :=
  sum_pos (fun i _ ↦ by have := hΔ i; unfold yeeWeight; positivity) univ_nonempty

private lemma dispersionSum_nonneg (Δ k : ι → ℝ) : 0 ≤ dispersionSum Δ k :=
  sum_nonneg fun _ _ ↦ by positivity

private lemma timeStep_pos {w : ι → ℝ} {C : ℝ} (hw : 0 < ∑ i, w i) (hC : 0 < C) :
    0 < timeStep w C := by
  unfold timeStep
  have := sqrt_pos.mpr hw
  positivity

/-- **Sufficiency on Yee's grid.** On cells Δᵢ > 0 with Δt = C/√(Σᵢ 1/Δᵢ²), 0 < C ≤ 1 and
n ≥ 1, every real wavevector `k` has a real frequency: some real ω satisfies
n² sin²(ωΔt/2)/Δt² = Σᵢ sin²(kᵢΔᵢ/2)/Δᵢ² (it is (2/Δt)·arcsin s, `relation_arcsin`). About
`photonoxide::fdtd::time_step` and `grid_frequency`; Taflove and Brodwin,
doi:10.1109/TMTT.1975.1128640. -/
theorem yee_exists_real_frequency [Nonempty ι] {Δ : ι → ℝ} (hΔ : ∀ i, 0 < Δ i) {C n : ℝ}
    (hC : 0 < C) (hC1 : C ≤ 1) (hn : 1 ≤ n) (k : ι → ℝ) :
    ∃ ω : ℝ, n ^ 2 * sin (ω * timeStep (yeeWeight Δ) C / 2) ^ 2 / timeStep (yeeWeight Δ) C ^ 2
      = dispersionSum Δ k := by
  have hw := sum_yeeWeight_pos hΔ
  refine (exists_real_frequency_iff (timeStep_pos hw hC) (by linarith)
    (dispersionSum_nonneg Δ k)).mpr ?_
  refine courantS_le_one _ _ (fun i ↦ ?_) hw hC hC1 hn
  have := hΔ i
  unfold yeeWeight
  gcongr
  exact sin_sq_le_one _

/-- How the field meets an axis, as `photonoxide::fdtd::Simulation::new` and
`bloch::curl_bound` sort them. -/
inductive AxisKind
  /-- An axis the field varies along: more than one cell, or walls. -/
  | varies
  /-- An axis one cell long and Bloch-periodic with the phase `k` across it (`k = 0`:
  periodic). -/
  | bloch (k : ℝ)

/-- An axis' weight in `bloch::curl_bound`: 1/Δ² along an axis the field varies along,
sin²(kΔ/2)/Δ² along one cell long and Bloch-periodic. The Rust leaves out the term at k = 0,
where this one is 0: the sums are the same. -/
noncomputable def AxisKind.weight (Δ : ℝ) : AxisKind → ℝ
  | .varies => 1 / Δ ^ 2
  | .bloch k => sin (k * Δ / 2) ^ 2 / Δ ^ 2

/-- `photonoxide::fdtd::bloch::curl_bound`: Σᵢ of the axes' weights. -/
noncomputable def curlBound (Δ : ι → ℝ) (kind : ι → AxisKind) : ℝ :=
  ∑ i, (kind i).weight (Δ i)

/-- **Sufficiency with one-cell Bloch axes.** With the cells Δᵢ > 0, the axes sorted by `kind`,
`curlBound Δ kind > 0` (`Simulation::new` refuses a zero sum), Δt = C/√(curlBound), 0 < C ≤ 1
and n ≥ 1: every wavevector whose component along a one-cell Bloch axis is that axis' phase has
a real frequency. (Along a one-cell axis the other wavevectors, k + 2πm/Δ, have the same
sin²(kΔ/2).) About `photonoxide::fdtd::Simulation::new` and `bloch::curl_bound`; Taflove and
Brodwin, doi:10.1109/TMTT.1975.1128640. -/
theorem curlBound_exists_real_frequency {Δ : ι → ℝ} (hΔ : ∀ i, 0 < Δ i) (kind : ι → AxisKind)
    (hsum : 0 < curlBound Δ kind) {C n : ℝ} (hC : 0 < C) (hC1 : C ≤ 1) (hn : 1 ≤ n)
    (k : ι → ℝ) (hk : ∀ i kB, kind i = .bloch kB → k i = kB) :
    ∃ ω : ℝ, n ^ 2 * sin (ω * timeStep (fun i ↦ (kind i).weight (Δ i)) C / 2) ^ 2
      / timeStep (fun i ↦ (kind i).weight (Δ i)) C ^ 2 = dispersionSum Δ k := by
  refine (exists_real_frequency_iff (timeStep_pos hsum hC) (by linarith)
    (dispersionSum_nonneg Δ k)).mpr ?_
  refine courantS_le_one _ _ (fun i ↦ ?_) hsum hC hC1 hn
  have := hΔ i
  cases h : kind i with
  | varies =>
    simp only [AxisKind.weight]
    gcongr
    exact sin_sq_le_one _
  | bloch kB =>
    simp only [AxisKind.weight, hk i kB h, le_refl]

/-- The Nyquist wavevector kᵢ = π/Δᵢ. -/
noncomputable def nyquist (Δ : ι → ℝ) (i : ι) : ℝ := π / Δ i

private lemma dispersionSum_nyquist {Δ : ι → ℝ} (hΔ : ∀ i, 0 < Δ i) :
    dispersionSum Δ (nyquist Δ) = ∑ i, yeeWeight Δ i := by
  refine sum_congr rfl fun i _ ↦ ?_
  have := (hΔ i).ne'
  have h : π / Δ i * Δ i / 2 = π / 2 := by field_simp
  simp only [nyquist, yeeWeight, h, sin_pi_div_two, one_pow]

/-- At the Nyquist wavevector, s = C/n exactly: the bound of `courantS_le` is attained. About
`photonoxide::fdtd::time_step` and `grid_frequency`; doi:10.1109/TMTT.1975.1128640. -/
theorem courantS_nyquist [Nonempty ι] {Δ : ι → ℝ} (hΔ : ∀ i, 0 < Δ i) (C n : ℝ) :
    courantS (timeStep (yeeWeight Δ) C) n (dispersionSum Δ (nyquist Δ)) = C / n := by
  have hW := sqrt_pos.mpr (sum_yeeWeight_pos hΔ)
  unfold courantS timeStep
  rw [dispersionSum_nyquist hΔ]
  field_simp

/-- **Tightness.** In vacuum (n = 1), on any cells Δᵢ > 0 with Δt = C/√(Σᵢ 1/Δᵢ²) and C > 1,
the Nyquist wavevector kᵢ = π/Δᵢ has s = C > 1, and no real ω satisfies
sin²(ωΔt/2)/Δt² = Σᵢ sin²(kᵢΔᵢ/2)/Δᵢ²: that mode grows. Whether a given grid carries this
wavevector is another matter (`nyquist_mem_of_even`, `sin_sq_lt_one_of_odd`). About the guard
`courant <= 1` of `photonoxide::fdtd::Simulation::new` and `time_step`; Taflove and Brodwin,
doi:10.1109/TMTT.1975.1128640. -/
theorem not_exists_real_frequency_nyquist [Nonempty ι] {Δ : ι → ℝ} (hΔ : ∀ i, 0 < Δ i) {C : ℝ}
    (hC : 1 < C) :
    ¬ ∃ ω : ℝ, sin (ω * timeStep (yeeWeight Δ) C / 2) ^ 2 / timeStep (yeeWeight Δ) C ^ 2
      = dispersionSum Δ (nyquist Δ) := by
  have h := exists_real_frequency_iff (n := 1) (timeStep_pos (sum_yeeWeight_pos hΔ)
    (by linarith : (0 : ℝ) < C)) one_pos (dispersionSum_nonneg Δ (nyquist Δ))
  simp only [one_pow, one_mul, courantS_nyquist hΔ, div_one] at h
  rw [h]
  linarith

/-- **The guard is exactly right.** In vacuum (n = 1), on any cells Δᵢ > 0 with
Δt = C/√(Σᵢ 1/Δᵢ²) and C > 0: every real wavevector has a real frequency if and only if C ≤ 1.
So C ≤ 1, the guard of `photonoxide::fdtd::Simulation::new`, is the bound that holds whatever
the cells, and no larger bound does. It says nothing about one grid: with walls, or periodic
with an odd number of cells, the largest kᵢΔᵢ is below π and a C slightly above 1 can be stable
there. Taflove and Brodwin, doi:10.1109/TMTT.1975.1128640. -/
theorem forall_exists_real_frequency_iff [Nonempty ι] {Δ : ι → ℝ} (hΔ : ∀ i, 0 < Δ i) {C : ℝ}
    (hC : 0 < C) :
    (∀ k : ι → ℝ, ∃ ω : ℝ, sin (ω * timeStep (yeeWeight Δ) C / 2) ^ 2
      / timeStep (yeeWeight Δ) C ^ 2 = dispersionSum Δ k) ↔ C ≤ 1 := by
  constructor
  · intro h
    by_contra hC1
    exact not_exists_real_frequency_nyquist hΔ (not_le.mp hC1) (h (nyquist Δ))
  · intro hC1 k
    obtain ⟨ω, hω⟩ := yee_exists_real_frequency hΔ hC hC1 le_rfl k
    exact ⟨ω, by simpa only [one_pow, one_mul] using hω⟩

/-- A periodic grid of `N` cells of size `Δ` carries the wavevectors 2πm/(NΔ), m an integer;
with `N` even, m = N/2 gives the Nyquist wavevector π/Δ. So `not_exists_real_frequency_nyquist`
applies to a periodic grid with an even number of cells along every axis. About
`photonoxide::fdtd::Simulation::new`'s guard; doi:10.1109/TMTT.1975.1128640. -/
theorem nyquist_mem_of_even {N : ℕ} (hN : Even N) (hN0 : N ≠ 0) {Δ : ℝ} (hΔ : Δ ≠ 0) :
    ∃ m : ℕ, m < N ∧ 2 * π * m / (N * Δ) = π / Δ := by
  obtain ⟨j, rfl⟩ := hN
  have hj : (j : ℝ) ≠ 0 := by exact_mod_cast (by omega : j ≠ 0)
  refine ⟨j, by omega, ?_⟩
  push_cast
  field_simp
  ring

/-- On a periodic grid of an odd number `N` of cells, no wavevector 2πm/(NΔ) reaches
sin²(kΔ/2) = 1: the Nyquist mode of `not_exists_real_frequency_nyquist` is not on such a grid,
and its largest sin²(kΔ/2) is below 1. About `photonoxide::fdtd::Simulation::new`'s guard;
doi:10.1109/TMTT.1975.1128640. -/
theorem sin_sq_lt_one_of_odd {N : ℕ} (hN : Odd N) {Δ : ℝ} (hΔ : Δ ≠ 0) (m : ℤ) :
    sin (2 * π * m / (N * Δ) * Δ / 2) ^ 2 < 1 := by
  have hN0 : (N : ℝ) ≠ 0 := by exact_mod_cast hN.pos.ne'
  have hx : 2 * π * m / (N * Δ) * Δ / 2 = π * m / N := by field_simp
  rw [hx]
  have hc : cos (π * m / N) ≠ 0 := by
    intro h
    obtain ⟨j, hj⟩ := cos_eq_zero_iff.mp h
    have hR : (2 * m : ℝ) = N * (2 * j + 1) := by
      field_simp at hj
      linear_combination hj
    have hZ : (2 * m : ℤ) = N * (2 * j + 1) := by exact_mod_cast hR
    have hodd : Odd (2 * m) := hZ ▸ (Int.odd_natCast N |>.mpr hN).mul (odd_two_mul_add_one j)
    exact (Int.not_odd_iff_even.mpr (even_two_mul m)) hodd
  have := sin_sq_add_cos_sq (π * m / N)
  have := pow_pos (abs_pos.mpr hc) 2
  rw [sq_abs] at this
  linarith

/-- **Past the limit, over ℂ.** For s = (Δt/n)·√A > 1, the complex frequency
ω = (2/Δt)(π/2 + i·arcosh s) satisfies sin(ωΔt/2) = s, so Taflove and Brodwin's relation
n² sin²(ωΔt/2)/Δt² = A holds over ℂ: the root `photonoxide::fdtd::grid_frequency` returns past
the stability limit. Here arcosh s = log(s + √(s² − 1)). doi:10.1109/TMTT.1975.1128640. -/
theorem complex_frequency {Δt n A : ℝ} (hΔt : 0 < Δt) (hn : 0 < n) (hA : 0 ≤ A)
    (hs : 1 < courantS Δt n A) :
    let s := courantS Δt n A
    let ω : ℂ := 2 / Δt * (π / 2 + Complex.I * log (s + √(s ^ 2 - 1)))
    Complex.sin (ω * Δt / 2) = s ∧ n ^ 2 * Complex.sin (ω * Δt / 2) ^ 2 / Δt ^ 2 = A := by
  intro s ω
  have hr : √(s ^ 2 - 1) ^ 2 = s ^ 2 - 1 := sq_sqrt (by nlinarith)
  have hr0 : 0 ≤ √(s ^ 2 - 1) := sqrt_nonneg _
  have ht : 0 < s + √(s ^ 2 - 1) := by linarith
  have hcosh : cosh (log (s + √(s ^ 2 - 1))) = s := by
    rw [cosh_eq, exp_neg, exp_log ht]
    field_simp
    nlinarith
  have hΔ : (Δt : ℂ) ≠ 0 := Complex.ofReal_ne_zero.mpr hΔt.ne'
  have hsin : Complex.sin (ω * Δt / 2) = s := by
    have h : ω * Δt / 2 = Complex.I * log (s + √(s ^ 2 - 1)) + π / 2 := by
      simp only [ω]
      field_simp
      ring
    rw [h, Complex.sin_add_pi_div_two, mul_comm, Complex.cos_mul_I, ← Complex.ofReal_cosh,
      hcosh]
  refine ⟨hsin, ?_⟩
  rw [hsin]
  have hreal : n ^ 2 * s ^ 2 / Δt ^ 2 = A := by
    simp only [s, courantS]
    rw [mul_pow, div_pow, sq_sqrt hA]
    field_simp
  exact_mod_cast hreal

end Photonoxide.Fdtd

end

/-! ## The axioms

Each theorem rests on Lean's standard axioms (propext, Classical.choice, Quot.sound) and nothing
else: no `sorry`, no axiom of our own. `lake build` fails if that changes. -/

/-- info: 'Photonoxide.Fdtd.timeStep_sq_mul_sum' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in #print axioms Photonoxide.Fdtd.timeStep_sq_mul_sum
/-- info: 'Photonoxide.Fdtd.courantS_le' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in #print axioms Photonoxide.Fdtd.courantS_le
/-- info: 'Photonoxide.Fdtd.courantS_le_one' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in #print axioms Photonoxide.Fdtd.courantS_le_one
/-- info: 'Photonoxide.Fdtd.relation_arcsin' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in #print axioms Photonoxide.Fdtd.relation_arcsin
/-- info: 'Photonoxide.Fdtd.exists_real_frequency_iff' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in #print axioms Photonoxide.Fdtd.exists_real_frequency_iff
/-- info: 'Photonoxide.Fdtd.yee_exists_real_frequency' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in #print axioms Photonoxide.Fdtd.yee_exists_real_frequency
/-- info: 'Photonoxide.Fdtd.curlBound_exists_real_frequency' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in #print axioms Photonoxide.Fdtd.curlBound_exists_real_frequency
/-- info: 'Photonoxide.Fdtd.courantS_nyquist' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in #print axioms Photonoxide.Fdtd.courantS_nyquist
/-- info: 'Photonoxide.Fdtd.not_exists_real_frequency_nyquist' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in #print axioms Photonoxide.Fdtd.not_exists_real_frequency_nyquist
/-- info: 'Photonoxide.Fdtd.forall_exists_real_frequency_iff' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in #print axioms Photonoxide.Fdtd.forall_exists_real_frequency_iff
/-- info: 'Photonoxide.Fdtd.nyquist_mem_of_even' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in #print axioms Photonoxide.Fdtd.nyquist_mem_of_even
/-- info: 'Photonoxide.Fdtd.sin_sq_lt_one_of_odd' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in #print axioms Photonoxide.Fdtd.sin_sq_lt_one_of_odd
/-- info: 'Photonoxide.Fdtd.complex_frequency' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in #print axioms Photonoxide.Fdtd.complex_frequency
