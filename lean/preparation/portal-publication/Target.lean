import Mathlib

def wishpool_target_prop : Prop :=
  (∀ index : Ordinal.{0},
    (2 : Cardinal.{0}) ^ Cardinal.aleph index = Cardinal.aleph (index + 1)) →
  let β : Ordinal.{0} := Ordinal.omega (Ordinal.omega0 + 1)
  let X := (Cardinal.aleph (β + 1)).out
  ∃ color : {triple : Finset X // triple.card = 3} → Option ℕ,
    (∀ Y : Set X, Cardinal.mk ↥Y = Cardinal.aleph β →
      ¬ ∀ (triple : Finset X) (size : triple.card = 3),
        (↑triple : Set X) ⊆ Y → color ⟨triple, size⟩ = none) ∧
    (∀ (n : ℕ) (four : Finset X), four.card = 4 →
      ¬ ∀ (triple : Finset X) (size : triple.card = 3),
        triple ⊆ four → color ⟨triple, size⟩ = some n)
