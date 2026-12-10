import Mathlib

open scoped BigOperators ComplexOrder
open Matrix

abbrev GNPDickeTensorMatrix (n r : ℕ) := Matrix (Fin r → Fin n) (Fin r → Fin n) ℂ
abbrev GNPDickePairMatrix (n : ℕ) := Matrix (Fin n × Fin n) (Fin n × Fin n) ℂ

noncomputable def gnpDickeVector {n : ℕ} (i j : Fin n) (x : Fin n × Fin n) : ℂ :=
  if i = j then (if x = (i, i) then 1 else 0) else
    (Real.sqrt 2 : ℂ)⁻¹ *
      ((if x = (i, j) then 1 else 0) + (if x = (j, i) then 1 else 0))

noncomputable def gnpDickeOperator {n : ℕ} (Y : Fin n → Fin n → ℝ) :
    GNPDickePairMatrix n :=
  ∑ i, ∑ j, if i ≤ j then
    (Y i j : ℂ) • Matrix.vecMulVec (gnpDickeVector i j) (star (gnpDickeVector i j)) else 0

/-- Fill an ordered pair of registers and their complement in the standard tensor basis. -/
def gnpDickeFill {n r : ℕ} (a b : Fin r) (u : Fin n × Fin n)
    (rest : {k : Fin r // k ≠ a ∧ k ≠ b} → Fin n) (k : Fin r) : Fin n :=
  if ha : k = a then u.1 else
    if hb : k = b then u.2 else rest ⟨k, ha, hb⟩

noncomputable def gnpDickeEdgeMarginal {n r : ℕ} (a b : Fin r)
    (E : GNPDickeTensorMatrix n r) : GNPDickePairMatrix n := by
  classical
  exact fun u v => ∑ rest : ({k : Fin r // k ≠ a ∧ k ≠ b} → Fin n),
    E (gnpDickeFill a b u rest) (gnpDickeFill a b v rest)

/-- Average the permutation operators for the registers outside `fixed`. -/
noncomputable def gnpDickeBoseProjector {n r : ℕ} (fixed : Finset (Fin r)) :
    GNPDickeTensorMatrix n r := by
  classical
  let permutations : Finset (Equiv.Perm (Fin r)) :=
    Finset.univ.filter fun σ => ∀ i ∈ fixed, σ i = i
  exact fun x y =>
    (∑ σ ∈ permutations, if x = (fun i => y (σ i)) then (1 : ℂ) else 0) /
      (permutations.card : ℂ)

def gnpDickePartialTranspose {n r : ℕ} (S : Finset (Fin r))
    (E : GNPDickeTensorMatrix n r) : GNPDickeTensorMatrix n r :=
  fun x y => E (S.piecewise y x) (S.piecewise x y)

def gnpDickeFullyPPT {n r : ℕ} (E : GNPDickeTensorMatrix n r) : Prop :=
  ∀ S : Finset (Fin r), S.Nonempty → S ≠ Finset.univ → (gnpDickePartialTranspose S E).PosSemidef

def gnpDickeStarExtension {n r : ℕ} (root : Fin r) (ρ : GNPDickePairMatrix n)
    (E : GNPDickeTensorMatrix n r) : Prop :=
  let P := gnpDickeBoseProjector (n := n) {root}
  E.PosSemidef ∧ P * E * P = E ∧
    (∀ i : Fin r, root ≠ i → gnpDickeEdgeMarginal root i E = ρ) ∧ gnpDickeFullyPPT E

def gnpDickeCompleteExtension {n r : ℕ} (ρ : GNPDickePairMatrix n)
    (E : GNPDickeTensorMatrix n r) : Prop :=
  let P := gnpDickeBoseProjector (n := n) (r := r) ∅
  E.PosSemidef ∧ P * E * P = E ∧
    (∀ a b : Fin r, a ≠ b → gnpDickeEdgeMarginal a b E = ρ) ∧ gnpDickeFullyPPT E

def wishpool_target_prop : Prop :=
  ∀ (n r : ℕ), 1 ≤ n → ∀ (hr : 2 ≤ r) (Y : Fin n → Fin n → ℝ),
    (∀ i j, i ≤ j → 0 ≤ Y i j) →
    let root : Fin r := ⟨0, by omega⟩
    let ρ := gnpDickeOperator Y
    (∃ E : GNPDickeTensorMatrix n r, gnpDickeStarExtension root ρ E) ↔
      (∃ F : GNPDickeTensorMatrix n r, gnpDickeCompleteExtension ρ F)
