import Mathlib

def wishpool_target_prop : Prop :=
  let isPartialOrder (n : ℕ) (leP : Fin n → Fin n → Prop) : Prop :=
    (∀ a, leP a a) ∧
    (∀ a b, leP a b → leP b a → a = b) ∧
    (∀ a b c, leP a b → leP b c → leP a c)
  let covers (n : ℕ) (leP : Fin n → Fin n → Prop) (a b : Fin n) : Prop :=
    a ≠ b ∧ leP a b ∧
      ¬ (∃ c : Fin n, c ≠ a ∧ c ≠ b ∧ leP a c ∧ leP c b)
  let onOpenSegment (lower upper point : ℝ × ℝ) : Prop :=
    ∃ s : ℝ, 0 < s ∧ s < 1 ∧
      point = ((1 - s) * lower.1 + s * upper.1,
               (1 - s) * lower.2 + s * upper.2)
  let hasPlanarDiagram (n : ℕ) (leP : Fin n → Fin n → Prop) : Prop :=
    ∃ place : Fin n → ℝ × ℝ,
      Function.Injective place ∧
      (∀ a b, covers n leP a b → (place a).2 < (place b).2) ∧
      (∀ a b v, covers n leP a b →
        ¬ onOpenSegment (place a) (place b) (place v)) ∧
      (∀ a b c d, covers n leP a b → covers n leP c d →
        (a ≠ c ∨ b ≠ d) → ∀ point : ℝ × ℝ,
          onOpenSegment (place a) (place b) point →
            ¬ onOpenSegment (place c) (place d) point)
  let hasLocalRealizerWithin (n bound : ℕ) (leP : Fin n → Fin n → Prop) : Prop :=
    ∃ (t : ℕ) (size : Fin t → ℕ) (entry : (i : Fin t) → Fin (size i) → Fin n),
      (∀ i, Function.Injective (entry i)) ∧
      (∀ x y : Fin n,
        (∃ (i : Fin t) (p q : Fin (size i)), entry i p = x ∧ entry i q = y) ∧
        (leP x y ↔ ∀ (i : Fin t) (p q : Fin (size i)),
          entry i p = x → entry i q = y → p ≤ q)) ∧
      Finset.univ.sum size ≤ bound * n
  ∃ bound : ℕ, ∀ (n : ℕ) (leP : Fin n → Fin n → Prop),
    isPartialOrder n leP → hasPlanarDiagram n leP → hasLocalRealizerWithin n bound leP
