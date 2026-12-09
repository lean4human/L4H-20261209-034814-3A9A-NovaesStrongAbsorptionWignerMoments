import Mathlib.MeasureTheory.Constructions.Pi
import Mathlib.MeasureTheory.Measure.WithDensity
import Mathlib.MeasureTheory.Measure.Lebesgue.Basic
import Mathlib.MeasureTheory.Integral.Bochner.Basic
import Mathlib.Analysis.SpecialFunctions.Exp

open MeasureTheory
open scoped BigOperators

/-- The finite-channel unitary density in shifted inverse-delay coordinates, up to normalization. -/
noncomputable def novaesTraceWeight (M : ℕ) (γ : ℝ)
    (p : (Fin M → ℝ) × (Fin M → ℝ)) : ℝ :=
  if (∀ i, 0 ≤ p.1 i) ∧ (∀ j, 0 ≤ p.2 j ∧ p.2 j ≤ γ) then
    Real.exp (-(M : ℝ) * (∑ i, p.1 i + ∑ j, p.2 j)) *
      (∏ i, ∏ j, if i < j then (p.1 i - p.1 j) ^ 2 * (p.2 i - p.2 j) ^ 2 else 1) *
      ∏ i, ∏ j, (γ + p.1 i - p.2 j)
  else 0

/-- Normalize the joint density with respect to Lebesgue measure. -/
noncomputable def novaesTraceLaw (M : ℕ) (γ : ℝ) :
    Measure ((Fin M → ℝ) × (Fin M → ℝ)) :=
  let μ := volume.withDensity (fun p => ENNReal.ofReal (novaesTraceWeight M γ p))
  (μ Set.univ)⁻¹ • μ

/-- The Wigner time delay is the arithmetic mean of the proper delay times. -/
noncomputable def novaesWignerDelay (M : ℕ) (γ : ℝ)
    (p : (Fin M → ℝ) × (Fin M → ℝ)) : ℝ :=
  (M : ℝ)⁻¹ * ∑ i, 1 / (γ + p.1 i)

/-- Novaes, arXiv:2305.18235v1, Eq. (55), for the scalar moments of Wigner time delay. -/
def wishpool_target_prop : Prop :=
  ∀ M : ℕ, 1 ≤ M → ∀ n : ℕ, 1 ≤ n →
    ∃ C γ₀ : ℝ, 0 < γ₀ ∧ ∀ γ : ℝ, γ₀ ≤ γ →
      |(∫ p, novaesWignerDelay M γ p ^ n ∂(novaesTraceLaw M γ)) -
        (1 / γ ^ n - n / γ ^ (n + 1) +
          n * ((n + 1) * (M : ℝ) ^ 2 + (n - 1)) / (2 * (M : ℝ) ^ 2 * γ ^ (n + 2)))| ≤
        C / γ ^ (n + 3)
