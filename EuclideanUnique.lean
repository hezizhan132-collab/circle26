import ContactCounts
import Circle26Unique

/-! The classification stated without any project definitions in
the statement. The booleans select an exchange of the axes followed
by reflections in the two middle lines. -/
open scoped BigOperators
open Real
namespace Disk26

theorem euclidean_unique :
    ∃ X Y R : Fin 26 → ℝ,
    (∀ i, 0 < R i ∧ R i ≤ X i ∧ X i ≤ 1-R i ∧ R i ≤ Y i ∧ Y i ≤ 1-R i) ∧
    (∀ i j, i≠j → R i+R j ≤ √((X i-X j)^2+(Y i-Y j)^2)) ∧
    (2635983084917607783186569:ℝ)/10^24 < (∑ i,R i) ∧
    (∑ i,R i) < (2635983084917607783186570:ℝ)/10^24 ∧
    ∀ x y r : Fin 26 → ℝ,
      (∀ i, 0 ≤ r i ∧ r i ≤ x i ∧ x i ≤ 1-r i ∧ r i ≤ y i ∧ y i ≤ 1-r i) →
      (∀ i j, i≠j → r i+r j ≤ √((x i-x j)^2+(y i-y j)^2)) →
      (∑ i,r i) ≤ ∑ i,R i ∧
      ((∑ i,r i) = ∑ i,R i ↔
        ∃ (σ : Equiv.Perm (Fin 26)) (swap a b : Bool),
        ∀ i, let u := if swap then Y (σ i) else X (σ i)
             let v := if swap then X (σ i) else Y (σ i)
             r i = R (σ i) ∧ x i = (if a then 1-u else u) ∧ y i = (if b then 1-v else v)) := by
  have g := Coords.from_legal current_legal
  refine ⟨fun i => current (X i),fun i => current (Y i),fun i => current (R i),
    ?_, fun i j e => Real.le_sqrt_of_sq_le (g.2 i j e),current_score.1,current_score.2,?_⟩
  · intro i
    obtain ⟨_,u,v,w,t⟩ := g.1 i
    exact ⟨current_positive i,u,le_sub_iff_add_le.mpr v,w,le_sub_iff_add_le.mpr t⟩
  intro x y r side pair
  have hp : Legal (Coords.form x y r) := by
    apply Coords.to_legal
    constructor
    · intro i
      obtain ⟨v,a,b,c,d⟩ := side i
      exact ⟨v,a,le_sub_iff_add_le.mp b,c,le_sub_iff_add_le.mp d⟩
    · intro i j e
      exact (Real.le_sqrt (add_nonneg (side i).1 (side j).1)
        (add_nonneg (sq_nonneg _) (sq_nonneg _))).mp (pair i j e)
  refine ⟨global_bound _ hp,?_⟩
  constructor
  · intro h
    have eq : score (Coords.form x y r) = score current := h
    have opt : Optimal (Coords.form x y r) :=
      ⟨hp,fun z hz => (global_bound _ hz).trans_eq eq.symm⟩
    obtain ⟨v,hv,_⟩ := one_view_of_parents parent_classification opt
    exact ⟨v.perm,v.swap,v.flipX,v.flipY,fun i =>
      ⟨(congrFun hv (R i)).symm,(congrFun hv (X i)).symm,(congrFun hv (Y i)).symm⟩⟩
  · rintro ⟨σ,s,a,b,h⟩
    exact (Finset.sum_congr rfl (fun i _ => (h i).1)).trans
      (Equiv.sum_comp σ (fun i => current (R i)))

end Disk26
#check Disk26.euclidean_unique
#print axioms Disk26.euclidean_unique
