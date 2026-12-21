-- trureturing-ref: 5f1bb01d92f79c036c93b564d2a7931573620ef4
import Target
import D5.S3.Quantum.Entanglement.SymmetricExtensions.DickeExtension

open scoped BigOperators ComplexOrder Pointwise
open D5.S3.Quantum.Entanglement.SymmetricExtensions
open D5.S3.Quantum.Entanglement.AbsoluteSeparability.SymmetricAbsolutePPTPermutationFloor

private theorem dicke_perm_apply {n r : ℕ} (σ : Equiv.Perm (Fin r))
    (x y : Fin r → Fin n) :
    Q σ.symm x y = if x = y ∘ σ then (1 : ℂ) else 0 := by
  classical
  have hQ : Q σ.symm x y = if y = x ∘ σ.symm then (1 : ℂ) else 0 := by
    simp [Q, Equiv.Perm.permMatrix, PEquiv.toMatrix_apply, Equiv.toPEquiv_apply,
      Equiv.arrowCongr, eq_comm]
  have h : y = x ∘ σ.symm ↔ x = y ∘ σ := by
    constructor
    · intro hy
      funext i
      simpa [Function.comp_apply] using (congrFun hy (σ i)).symm
    · intro hx
      funext i
      simpa [Function.comp_apply] using (congrFun hx (σ.symm i)).symm
  simp only [hQ, h]

/-- Convert a filtered permutation average to the corresponding finite-type expectation. -/
private theorem dicke_average_eq {n r : ℕ} {G : Type} [Fintype G]
    (s : Finset (Equiv.Perm (Fin r))) (e : G ≃ ↥s) :
    (fun x y : Fin r → Fin n =>
      (∑ σ ∈ s, if x = y ∘ σ then (1 : ℂ) else 0) / (s.card : ℂ)) =
      Finset.expect Finset.univ (fun g : G => Q (L := Fin n) (e g).val.symm) := by
  classical
  have huniv : (Finset.univ : Finset ↥s) = s.attach := by
    ext σ
    simp
  have hcard : Fintype.card G = s.card := by
    rw [Fintype.card_congr e, Fintype.card, huniv, Finset.card_attach]
  let matrices : G → GNPDickeTensorMatrix n r := fun g => Q (e g).val.symm
  have havg : Finset.expect Finset.univ matrices =
      (Fintype.card G : ℂ)⁻¹ • ∑ g, matrices g := by
    simpa only [← NNRat.cast_smul_eq_nnqsmul ℂ, NNRat.cast_inv, NNRat.cast_natCast]
      using (Finset.expect_univ (f := matrices))
  apply Matrix.ext
  intro x y
  change _ = Finset.expect Finset.univ matrices x y
  rw [havg, hcard]
  simp only [Matrix.smul_apply, Matrix.sum_apply, smul_eq_mul, matrices, dicke_perm_apply]
  let weight : Equiv.Perm (Fin r) → ℂ :=
    fun σ => if x = y ∘ σ then 1 else 0
  have hsum : (∑ g : G, weight (e g).val) = ∑ σ ∈ s, weight σ := by
    calc
      (∑ g : G, weight (e g).val) = ∑ σ : ↥s, weight σ.val :=
        e.sum_comp (fun σ : ↥s => weight σ.val)
      _ = ∑ σ ∈ s.attach, weight σ.val := by rw [huniv]
      _ = ∑ σ ∈ s, weight σ := Finset.sum_attach s weight
  change (∑ σ ∈ s, weight σ) / (s.card : ℂ) =
    (s.card : ℂ)⁻¹ * (∑ g : G, weight (e g).val)
  rw [hsum, div_eq_mul_inv]
  exact mul_comm _ _

private theorem dicke_leaf_projector {n r : ℕ} (root : Fin r) :
    gnpDickeBoseProjector (n := n) {root} = DickeExtension.leafProjector root := by
  classical
  let s := Finset.univ.filter fun σ : Equiv.Perm (Fin r) =>
    ∀ i ∈ ({root} : Finset (Fin r)), σ i = i
  let e : MulAction.stabilizer (Equiv.Perm (Fin r)) ({root} : Finset (Fin r)) ≃ ↥s :=
    Equiv.subtypeEquiv (Equiv.inv _) (fun σ => by
      change σ ∈ MulAction.stabilizer (Equiv.Perm (Fin r)) ({root} : Finset (Fin r)) ↔
        (σ⁻¹ : Equiv.Perm (Fin r)) ∈ s
      rw [MulAction.mem_stabilizer_finset]
      simp only [s, Finset.mem_filter, Finset.mem_univ, true_and, Finset.mem_singleton]
      constructor
      · intro h i hi
        subst i
        have hroot : σ root = root := (h root).mpr rfl
        change σ.symm root = root
        calc
          σ.symm root = σ.symm (σ root) := congrArg σ.symm hroot.symm
          _ = root := σ.symm_apply_apply root
      · intro h i
        have hfix : σ.symm root = root := h root rfl
        have hroot : σ root = root := calc
          σ root = σ (σ.symm root) := congrArg σ hfix.symm
          _ = root := σ.apply_symm_apply root
        exact ⟨fun hi => σ.injective (hi.trans hroot.symm),
          fun hi => (congrArg σ hi).trans hroot⟩)
  exact dicke_average_eq (n := n) s e

private theorem dicke_full_projector {n r : ℕ} :
    gnpDickeBoseProjector (n := n) (r := r) ∅ = P (Fin r) (Fin n) := by
  classical
  let s := Finset.univ.filter fun σ : Equiv.Perm (Fin r) =>
    ∀ i ∈ (∅ : Finset (Fin r)), σ i = i
  let e : Equiv.Perm (Fin r) ≃ ↥s :=
    { toFun := fun σ => ⟨σ.symm, Finset.mem_filter.mpr
        ⟨Finset.mem_univ _, fun i hi => (Finset.notMem_empty i hi).elim⟩⟩
      invFun := fun σ => σ.val.symm
      left_inv := fun _ => rfl
      right_inv := fun σ => Subtype.ext rfl }
  exact dicke_average_eq (n := n) s e

private theorem dicke_marginal {n r : ℕ} (a b : Fin r) (hab : a ≠ b)
    (E : GNPDickeTensorMatrix n r) :
    gnpDickeEdgeMarginal a b E = DickeExtension.edgeMarginal a b hab E := by
  rfl

private theorem dicke_star {n r : ℕ} (root : Fin r)
    (ρ : GNPDickePairMatrix n) (E : GNPDickeTensorMatrix n r) :
    gnpDickeStarExtension root ρ E ↔ DickeExtension.StarExtension root ρ E := by
  have hm : (∀ i, root ≠ i → gnpDickeEdgeMarginal root i E = ρ) ↔
      (∀ i (hi : root ≠ i), DickeExtension.edgeMarginal root i hi E = ρ) := by
    constructor <;> intro h i hi
    · exact (dicke_marginal root i hi E).symm.trans (h i hi)
    · exact (dicke_marginal root i hi E).trans (h i hi)
  have hppt : gnpDickeFullyPPT E = DickeExtension.FullyPPT E := rfl
  simp only [gnpDickeStarExtension, DickeExtension.StarExtension, dicke_leaf_projector, hm, hppt]

private theorem dicke_complete {n r : ℕ} (ρ : GNPDickePairMatrix n)
    (E : GNPDickeTensorMatrix n r) :
    gnpDickeCompleteExtension ρ E ↔ DickeExtension.CompleteExtension ρ E := by
  have hm : (∀ a b, a ≠ b → gnpDickeEdgeMarginal a b E = ρ) ↔
      (∀ a b (hab : a ≠ b), DickeExtension.edgeMarginal a b hab E = ρ) := by
    constructor <;> intro h a b hab
    · exact (dicke_marginal a b hab E).symm.trans (h a b hab)
    · exact (dicke_marginal a b hab E).trans (h a b hab)
  have hppt : gnpDickeFullyPPT E = DickeExtension.FullyPPT E := rfl
  simp only [gnpDickeCompleteExtension, DickeExtension.CompleteExtension, dicke_full_projector,
    hm, hppt]

theorem wishpool_solution : wishpool_target_prop := by
  intro n r hn hr Y hY
  let root : Fin r := ⟨0, by omega⟩
  change (∃ E, gnpDickeStarExtension root (gnpDickeOperator Y) E) ↔
    (∃ F, gnpDickeCompleteExtension (gnpDickeOperator Y) F)
  have hρ : gnpDickeOperator Y = DickeExtension.dickeOperator Y := rfl
  rw [hρ]
  simp only [dicke_star, dicke_complete]
  exact DickeExtension.result n r hn hr Y hY
