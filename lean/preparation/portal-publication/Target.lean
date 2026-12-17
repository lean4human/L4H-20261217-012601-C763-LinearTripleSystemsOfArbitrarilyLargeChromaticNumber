import Mathlib

universe u v

/-- A simple three-uniform hypergraph with a specified vertex type. -/
structure E593TripleSystem (V : Type u) where
  edges : Set (Set V)
  edge_size : ∀ e ∈ edges, e.ncard = 3

/-- A proper coloring has no monochromatic triple. -/
def E593Colorable {V : Type u} (H : E593TripleSystem V) (C : Type v) : Prop :=
  ∃ color : V → C, ∀ e ∈ H.edges, ¬ ∃ c : C, ∀ x ∈ e, color x = c

def E593Linear {V : Type u} (H : E593TripleSystem V) : Prop :=
  ∀ e ∈ H.edges, ∀ f ∈ H.edges, e ≠ f → (e ∩ f).ncard ≤ 1

def wishpool_target_prop : Prop :=
  ∀ κ : Cardinal.{u}, Cardinal.aleph0 ≤ κ →
    ∃ (V : Type u) (H : E593TripleSystem V),
      E593Linear H ∧ ∀ C : Type u, E593Colorable H C → κ < Cardinal.mk C
