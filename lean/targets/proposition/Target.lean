import Mathlib

open scoped Classical

universe u v

private abbrev treeOrientation {V : Type u} (G : SimpleGraph V) :=
  {arcs : V → V → Bool // ∀ a b : V,
    (G.Adj a b ↔ arcs a b = true ∨ arcs b a = true) ∧
      (arcs a b = true → arcs b a = false)}

private noncomputable abbrev chromaticQuasisymmetricCoefficient {V : Type u} [Fintype V]
    {G : SimpleGraph V} (D : treeOrientation G) (k : ℕ) (m : ℕ →₀ ℕ) : ℕ :=
  Nat.card {c : V → ℕ //
    (∀ a b : V, G.Adj a b → c a ≠ c b) ∧
    (Finset.univ.filter (fun p : V × V => D.val p.1 p.2 = true ∧ c p.1 < c p.2)).card = k ∧
    (∀ i : ℕ, (Finset.univ.filter (fun a : V => c a = i)).card = m i)}

def wishpool_target_prop : Prop :=
  ∀ {V : Type u} {W : Type v} [Fintype V] [Fintype W]
    (G : SimpleGraph V) (H : SimpleGraph W),
    G.IsTree → H.IsTree →
    ∀ (D : treeOrientation G) (E : treeOrientation H),
      (∀ (k : ℕ) (m : ℕ →₀ ℕ),
        chromaticQuasisymmetricCoefficient D k m = chromaticQuasisymmetricCoefficient E k m) →
      ∃ f : V ≃ W, ∀ a b : V, (D.val a b = true ↔ E.val (f a) (f b) = true)
