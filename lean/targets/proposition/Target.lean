import Mathlib

open Complex Real MeasureTheory Finset
open scoped BigOperators

/- The definitions follow TrureTuring at 0bfd2147cbda680ea2e9b4872abf86ad8ca7d1e5,
   D5/S3/Quantum/Measurement/ThreeCoherenceRamseyThreshold.lean, lines 22–65. -/

/-- The probability of a rank-one Ramsey measurement with integer energy labels. -/
noncomputable def DiveRamseyThreshold.signal {d : ℕ} (n : Fin d → ℤ)
    (χ ψ : Fin d → ℂ) (t : ℝ) : ℝ :=
  Complex.normSq (∑ j, star (χ j) * Complex.exp (-(n j : ℂ) * t * I) * ψ j)

/-- A finite probabilistic mixture of pure Ramsey signals. -/
noncomputable def DiveRamseyThreshold.mixedSignal {d L : ℕ} (n : Fin d → ℤ) (χ : Fin d → ℂ)
    (ψ : Fin L → Fin d → ℂ) (w : Fin L → ℝ) (t : ℝ) : ℝ :=
  ∑ l, w l * DiveRamseyThreshold.signal n χ (ψ l) t

/-- The normalized integral of a power over one period. -/
noncomputable def DiveRamseyThreshold.moment (q : ℕ) (p : ℝ → ℝ) : ℝ :=
  (1 / (2 * π)) * ∫ t in (0)..(2 * π), p t ^ q

/-- The third moment divided by the square of the first moment. -/
noncomputable def DiveRamseyThreshold.ratio3 (p : ℝ → ℝ) : ℝ :=
  DiveRamseyThreshold.moment 3 p / DiveRamseyThreshold.moment 1 p ^ 2

/-- At most three coordinates are nonzero. -/
def DiveRamseyThreshold.IsThreeSparse {d : ℕ} (ψ : Fin d → ℂ) : Prop :=
  (Function.support ψ).ncard ≤ 3

/-- The squared amplitudes sum to one. -/
def DiveRamseyThreshold.IsUnitVector {d : ℕ} (ψ : Fin d → ℂ) : Prop :=
  ∑ j, Complex.normSq (ψ j) = 1

/-- All third-moment ratios from finite mixtures of unit three-sparse vectors. -/
noncomputable def DiveRamseyThreshold.admissibleValues : Set ℝ :=
  {v | ∃ (d L : ℕ) (n : Fin d → ℤ) (χ : Fin d → ℂ)
      (ψ : Fin L → Fin d → ℂ) (w : Fin L → ℝ),
    DiveRamseyThreshold.IsUnitVector χ ∧
    (∀ l, DiveRamseyThreshold.IsUnitVector (ψ l) ∧ DiveRamseyThreshold.IsThreeSparse (ψ l)) ∧
    (∀ l, 0 ≤ w l) ∧ (∑ l, w l) = 1 ∧
    0 < DiveRamseyThreshold.moment 1 (DiveRamseyThreshold.mixedSignal n χ ψ w) ∧
    v = DiveRamseyThreshold.ratio3 (DiveRamseyThreshold.mixedSignal n χ ψ w)}

noncomputable def DiveRamseyThreshold.thresholdN (r : ℝ) : ℝ := r ^ 6 + 30 * r ^ 4 + 90 * r ^ 2 + 20

noncomputable def DiveRamseyThreshold.thresholdD (r : ℝ) : ℝ := (r + 2) ^ 2 * (r ^ 2 + 2) ^ 2

noncomputable def DiveRamseyThreshold.thresholdP (r : ℝ) : ℝ :=
  r ^ 7 - 13 * r ^ 6 + 6 * r ^ 5 - 60 * r ^ 4 + 30 * r ^ 3 -
    30 * r ^ 2 + 140 * r - 20

/-- The isolated algebraic value is the greatest physically admissible ratio. -/
def wishpool_target_prop : Prop := ∃ α : ℝ,
  6169 / 5000 < α ∧ α < 12339 / 10000 ∧ DiveRamseyThreshold.thresholdP α = 0 ∧
  IsGreatest DiveRamseyThreshold.admissibleValues
    (DiveRamseyThreshold.thresholdN α / DiveRamseyThreshold.thresholdD α)
