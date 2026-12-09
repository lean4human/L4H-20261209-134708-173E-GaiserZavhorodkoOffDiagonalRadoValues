import Mathlib

open scoped BigOperators

/-- Gaiser–Zavhorodko, Open Problem 5.2. A true color is red and a false color is blue. -/
def wishpool_target_prop : Prop :=
  let interval (n : ℕ) : Type := {x : ℕ // 1 ≤ x ∧ x ≤ n}
  let forcesSolution (k ℓ n : ℕ) : Prop :=
    ∀ color : interval n → Bool,
      (∃ (x : Fin k → interval n) (y : interval n),
        (∀ i, color (x i) = true) ∧
        color y = true ∧
        (∑ i, (x i).val) = y.val) ∨
      (∃ (x : Fin ℓ → interval n) (y : interval n),
        (∀ i, color (x i) = false) ∧
        color y = false ∧
        (∑ i, (1 : ℚ) / ((x i).val : ℚ)) = (1 : ℚ) / (y.val : ℚ))
  ∀ k ℓ : ℕ, 3 ≤ ℓ → ℓ < k →
    ∃ h : ℕ, 1 ≤ h ∧ h ≤ ℓ ∧
      IsLeast {n : ℕ | 1 ≤ n ∧ forcesSolution k ℓ n} (k * ℓ * (ℓ - h + 1))
