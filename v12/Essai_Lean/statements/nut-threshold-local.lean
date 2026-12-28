import Mathlib.Tactic.Lemma
/- Sacha Lamsika, 28 December 2026. AI-assisted research draft.
   Local test ID. This is the sharp orbit threshold subproblem of
   Basic and Damnjanovic, arXiv:2411.16904, Problem 17. -/

namespace OMA.S_nut_threshold_local

-- n orbits of length m. The cyclic shift acts on the second coordinate.
-- The adjacency matrix is integral. Rank and full support of a one-
-- dimensional nullspace are unchanged on extending the scalars to ℝ.
abbrev Vertex (n m : Nat) := Fin n × Fin m

def next {m : Nat} (a : Fin m) : Fin m :=
  if h : a.val + 1 < m then ⟨a.val + 1, h⟩ else ⟨0, by omega⟩


def turn {n m : Nat} (v : Vertex n m) : Vertex n m := (v.1, next v.2)

def Kills {V : Type} (N : V → List V) (x : V → Rat) : Prop :=
  ∀ v, ((N v).map x).sum = 0

def FullNullLine {V : Type} (N : V → List V) : Prop :=
  ∃ x : V → Rat, (∀ v, x v ≠ 0) ∧ Kills N x ∧
    ∀ y : V → Rat, Kills N y → ∃ c : Rat, ∀ v, y v = c * x v

structure RegularNut {n m : Nat} (d : Nat) (N : Vertex n m → List (Vertex n m)) : Prop where
  degree : ∀ v, (N v).length = d
  distinct : ∀ v, (N v).Nodup
  loopless : ∀ v, v ∉ N v
  symm : ∀ v w, w ∈ N v ↔ v ∈ N w
  cyclic : ∀ v w, turn w ∈ N (turn v) ↔ w ∈ N v
  nut : FullNullLine N

def Ad (d n m : Nat) : Prop :=
  0 < m ∧ 2 ≤ n * m ∧ ∃ N : Vertex n m → List (Vertex n m), RegularNut d N


def Tail (d L : Nat) : Prop :=
  ∀ n m : Nat, L ≤ n → 0 < m → (Ad d n m ↔ d*n*m % 2 = 0)

def cutoff (d : Nat) : Nat :=
  if d = 3 then 17
  else if d = 4 then 14
  else if d = 6 ∨ d = 8 ∨ d = 9 then d+6
  else if d = 10 ∨ d = 14 then d+5
  else d+4


theorem main : ∀ d L : Nat, 3 ≤ d → 0 < L → (Tail d L ↔ cutoff d ≤ L) := by sorry

end OMA.S_nut_threshold_local
