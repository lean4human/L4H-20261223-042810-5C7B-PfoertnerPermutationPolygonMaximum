import Mathlib.Data.List.Rotate
import Mathlib.Data.Int.Basic

abbrev areaVertex := ℤ × ℤ
abbrev areaSide := areaVertex × areaVertex

def areaLoop (v : List areaVertex) : List areaSide := v.zip (v.rotate 1)

def areaCross (a b c d : areaVertex) : ℤ :=
  (b.1 - a.1) * (d.2 - c.2) - (b.2 - a.2) * (d.1 - c.1)

def areaSameSide (e f : areaSide) : Prop :=
  0 < areaCross e.1 e.2 e.1 f.1 * areaCross e.1 e.2 e.1 f.2

def areaCompatible (e f : areaSide) : Prop :=
  areaCross e.1 e.2 f.1 f.2 ≠ 0 ∧
    (e.2 = f.1 ∨ f.2 = e.1 ∨ areaSameSide e f ∨ areaSameSide f e)

def areaAllowed (n : ℕ) (v : List areaVertex) : Prop :=
  let coords := (List.range n).map (fun i => (i : ℤ) + 1)
  v.length = n ∧ (v.map Prod.fst).Perm coords ∧ (v.map Prod.snd).Perm coords ∧
    (areaLoop v).Pairwise areaCompatible

def areaDouble (v : List areaVertex) : ℕ :=
  ((areaLoop v).map (fun e : areaSide => e.1.1 * e.2.2 - e.2.1 * e.1.2)).sum.natAbs

def areaMaximum (n m : ℕ) : Prop :=
  (∃ v, areaAllowed n v ∧ areaDouble v = m) ∧
  ∀ w, areaAllowed n w → areaDouble w ≤ m

def wishpool_target_prop : Prop :=
  ∀ n : ℕ, 22 < n → areaMaximum n (2 * n ^ 2 - 9 * (n - 1))
