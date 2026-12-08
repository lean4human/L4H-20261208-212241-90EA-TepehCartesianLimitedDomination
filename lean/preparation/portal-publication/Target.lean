import Mathlib

/-!
The definitions of 1-limited domination and its minimum are adapted from
TrureTuring (Apache-2.0), commit dd00a190971a4162f6412ee7601c5951db55ab4e.
-/

/-- Every vertex outside `D` has a neighbor in `D`, and each vertex in `D`
has at most one neighbor outside `D`. -/
noncomputable def TepehProblem14.IsOneLimitedDominating {V : Type*} [Fintype V]
    (G : SimpleGraph V) (D : Finset V) : Prop := by
  classical
  exact (∀ v, v ∈ D ∨ ∃ w ∈ D, G.Adj v w) ∧
    ∀ u ∈ D, ((G.neighborFinset u) \ D).card ≤ 1

/-- The least cardinality of a 1-limited dominating set.
The full vertex set is feasible, so the infimum is attained. -/
noncomputable def TepehProblem14.gamma {V : Type*} [Fintype V] (G : SimpleGraph V) : ℕ :=
  sInf {n : ℕ | ∃ D : Finset V, TepehProblem14.IsOneLimitedDominating G D ∧ D.card = n}

/-- The asserted equality in Aleksandra Tepeh's arXiv:2606.22428v2, §5, Problem 14. -/
def wishpool_target_prop : Prop :=
  ∀ (V W : Type) [Fintype V] [Fintype W] (G : SimpleGraph V) (H : SimpleGraph W),
    G.Connected → H.Connected →
      TepehProblem14.gamma (G □ H) =
        min (TepehProblem14.gamma G * Fintype.card W) (TepehProblem14.gamma H * Fintype.card V)
