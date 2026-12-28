import OMAStatements.S_nut_threshold_local
/- Sacha Lamsika, 28 December 2026. AI-assisted research draft.
   Local test ID. This is the sharp orbit threshold subproblem of
   Basic and Damnjanovic, arXiv:2411.16904, Problem 17. -/

namespace OMA.R_nut_threshold_local_R2
open OMA.S_nut_threshold_local

-- For each degree only one ordinary order can still affect the threshold.
def H1 : Prop := ∀ d L : Nat, 3 ≤ d → 0 < L →
    (Tail d L ↔ cutoff d ≤ L ∨
      ((if d=3 then 15 else if d=4 ∨ d=6 then 12 else if d=10 then 15 else d+4) ≤ L ∧ Ad d (cutoff d - 1) 1))

def H2 : Prop := ¬ Ad 3 16 1

def H3 : Prop := (¬ Ad 4 13 1) ∧ (¬ Ad 8 13 1)

def H4 : Prop := (¬ Ad 9 14 1) ∧ (¬ Ad 14 18 1)

theorem main : H1 → H2 → H3 → H4 → type_of% @OMA.S_nut_threshold_local.main := by
  intro t a b c d L hd hl
  rw [t d L hd hl]
  refine ⟨?_,Or.inl⟩
  rintro (le | ⟨low,h⟩)
  · exact le
  by_cases u : d=3
  · subst d
    exact False.elim (a h)
  by_cases v : d=4
  · subst d
    exact False.elim (b.1 h)
  by_cases w : d=8
  · subst d
    exact False.elim (b.2 h)
  by_cases x : d=9
  · subst d
    exact False.elim (c.1 h)
  by_cases y : d=14
  · subst d
    exact False.elim (c.2 h)
  by_cases q : d=6
  · subst d
    exact low
  by_cases z : d=10
  · subst d
    exact low
  simpa [cutoff,u,v,w,x,y,q,z] using low

end OMA.R_nut_threshold_local_R2
