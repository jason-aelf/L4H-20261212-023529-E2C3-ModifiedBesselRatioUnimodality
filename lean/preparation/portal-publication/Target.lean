import Mathlib

def wishpool_target_prop : Prop :=
  let besselI : ℝ → ℝ → ℝ := fun order z =>
    tsum (fun k : ℕ =>
      Real.rpow (z / 2) (2 * (k : ℝ) + order) /
        ((Nat.factorial k : ℝ) * Real.Gamma ((k : ℝ) + order + 1)))
  ∀ nu1 nu2 a1 a2 : ℝ, -1 < nu2 → nu2 ≤ nu1 → 0 < a1 → a1 ≤ a2 →
    let ratio : ℝ → ℝ := fun x => besselI nu1 (a1 * x) / besselI nu2 (a2 * x)
    MonotoneOn ratio (Set.Ioi 0) ∨
      AntitoneOn ratio (Set.Ioi 0) ∨
      ∃ turn : ℝ, 0 < turn ∧
        ((MonotoneOn ratio (Set.Ioc 0 turn) ∧ AntitoneOn ratio (Set.Ici turn)) ∨
          (AntitoneOn ratio (Set.Ioc 0 turn) ∧ MonotoneOn ratio (Set.Ici turn)))
