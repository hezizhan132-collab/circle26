import Circle26
import AuditedShelf
import CheckedFrame
import TariffTables
import VerifiedLinks
/-! The global result, using the opt-in native decision procedure
for the stated finite computations. The optimizing packing is the
real root selected before the classification. No claim of global
uniqueness is made. -/
open scoped BigOperators
namespace Disk26
open PowerDiagram PowerDiagram.Trace.Chart
open Output

theorem every_candidate_reached : Reaches ledger_survivors :=
  covers Prices.Tariff.rate_match atlas_closed atlas_start
    Search.exhaustive links

theorem every_candidate_classified : ScanCoverage := scanned every_candidate_reached

theorem current_optimal : Optimal current := after_trials every_candidate_reached

theorem reference_solution :
    ∃ p,ReferenceRoot p ∧ Optimal p ∧ activeCount p=78 ∧
      (reference.filter diskEdge).length=58 ∧
      (reference.filter (fun e => !diskEdge e)).length=20 ∧
      lo < score p ∧ score p < hi :=
  ⟨current,current_spec,current_optimal,current_contact_count,
    reference_counts.2.2.2.1,reference_counts.2.2.2.2,current_score⟩

theorem global_bound (p : Place) (h : Legal p) :
    score p ≤ score current := current_optimal.2 p h

theorem unit_square :
    ∃ x y r : Fin 26 → ℝ, InUnitSquare x y r ∧ (∀ i,0 < r i) ∧
      Coords.form x y r = current ∧
      (2635983084917607783186569:ℝ)/10^24 < ∑ i,r i ∧
      (∑ i,r i) < (2635983084917607783186570:ℝ)/10^24 ∧
      ∀ x' y' r' : Fin 26 → ℝ,InUnitSquare x' y' r' → (∑ i,r' i) ≤ ∑ i,r i :=
  direct_of_optimal current_optimal

theorem every_realization {p : Place} (h : Legal p) (t : Attains p reference) :
    Optimal p :=
  optimal_of_same_contacts current_optimal current_positive current_exact.2 h t

theorem maximum_value :
    IsGreatest {s : ℝ | ∃ p, Legal p ∧ score p = s} (score current) := by
  refine ⟨⟨current,current_legal,rfl⟩,?_⟩
  rintro s ⟨p,h,rfl⟩
  exact current_optimal.2 p h

theorem gap_zero :
    sSup {s : ℝ | ∃ p,Legal p ∧ score p=s} - score current = 0 := by
  rw [(maximum_value).csSup_eq,sub_self]

end Disk26
#print Disk26.Legal
#print Disk26.Optimal
#print Disk26.ReferenceRoot
#print Disk26.InUnitSquare
#check PowerDiagram.Trace.Chart.atlas_closed
#check PowerDiagram.Search.exhaustive
#check Disk26.Output.links
#check Disk26.Output.ledger_size
#check Disk26.every_candidate_reached
#check Disk26.every_candidate_classified
#check Disk26.reference_solution
#check Disk26.global_bound
#check Disk26.unit_square
#check Disk26.every_realization
#check Disk26.maximum_value
#check Disk26.gap_zero
#print Disk26.current_optimal
#print axioms Disk26.current_spec
#print axioms Disk26.current_score
#print axioms Disk26.current_contact_count
#print axioms Disk26.optimal_of_checks
#print axioms PowerDiagram.Trace.Chart.atlas_closed
#print axioms PowerDiagram.Search.exhaustive
#print axioms Disk26.Output.links
#print axioms Disk26.Output.ledger_valid
#print axioms Disk26.every_candidate_reached
#print axioms Disk26.current_optimal
#print axioms Disk26.reference_solution
#print axioms Disk26.unit_square
#print axioms Disk26.every_realization
#print axioms Disk26.gap_zero
