import Mathlib

/-- The entry in row `dst`, column `src` is nonzero exactly for the arc `src → dst`. -/
def michelCommonAnchorExactSupport {n : ℕ} (T : Finset (Fin (n + 1)))
    (A : Matrix (Fin (n + 1)) (Fin (n + 1)) ℝ) : Prop :=
  ∀ dst src, A dst src ≠ 0 ↔
    src.val + 1 = dst.val ∨ (dst = 0 ∧ (src = Fin.last n ∨ src ∈ T))

/-- Classify the attainable upper-half-plane angle at each prescribed positive radius. -/
def wishpool_target_prop : Prop :=
  ∀ n : ℕ, 0 < n →
    ∀ T : Finset (Fin (n + 1)), Fin.last n ∉ T →
    ∀ θ : ℝ, 0 < θ → θ < Real.pi →
    ∀ r : ℝ, 0 < r →
      let s : T → ℝ := fun j => Real.sin (((n - j.val.val : ℕ) : ℝ) * θ)
      let c : T → ℝ := fun j => Real.cos (((n - j.val.val : ℕ) : ℝ) * θ)
      let S := Real.sin (((n + 1 : ℕ) : ℝ) * θ)
      let C := Real.cos (((n + 1 : ℕ) : ℝ) * θ)
      (∃ A : Matrix (Fin (n + 1)) (Fin (n + 1)) ℝ,
        michelCommonAnchorExactSupport T A ∧
          (r : ℂ) * Complex.exp ((θ : ℂ) * Complex.I) ∈
            spectrum ℂ (A.map (fun x => (x : ℂ)))) ↔
        ((∀ j, s j = 0) ∧ S = 0) ∨
          ((∃ j, s j ≠ 0) ∧
            ¬(S = 0 ∧ ∃ p, s p ≠ 0 ∧ ∀ j, j ≠ p → s j = 0) ∧
            ¬(∃ k : ℝ, (∀ j, c j = k * s j) ∧ C = k * S))
