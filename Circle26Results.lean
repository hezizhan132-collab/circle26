import Supplementary
import SensitivityFinal

/-! Final theorem inventory, with and without the closed native
obligations. Every theorem is about the same exact reference root. -/
namespace Disk26

structure Results : Prop where
  original : Optimal current
  square : SquareTheorem
  sharp : Sensitivity.SharpFacts
  band : Weighted.FullBand
  bridge : Bridge.Certificate
  second : Optimal (Bridge.reflect.place current)
  unrestricted : ∀ p : ℝ → Place, ContinuousOn p (Set.Icc (-1:ℝ) 1) →
    p (-1) = Bridge.reflect.place current → p 1 = current →
    (∀ t ∈ Set.Icc (-1:ℝ) 1, Legal (p t)) →
    ∃ u ∈ Set.Icc (-1:ℝ) 1, (1:ℝ)/200000 ≤ score current - score (p u)

theorem combined : Results :=
  ⟨current_optimal,square_theorem,sharp_facts,Weighted.collect certified_threshold,
    Bridge.double_ended,Bridge.reflect.optimal current_optimal,unrestricted_obstruction⟩

theorem BooleanAudit.combined_from_checks (h : BooleanAudit.Checks) : Results :=
  let a := BooleanAudit.from_checks h
  ⟨a,BooleanAudit.square_from_checks h,BooleanAudit.sharp_from_checks h,
    Weighted.collect (BooleanAudit.threshold_from_checks h),Bridge.double_ended,
    Bridge.reflect.optimal a,unrestricted_obstruction⟩

theorem global_local {p : Place} (l : Peak p) (s : 263598/100000 < score p) :
    Optimal p := combined.band.peaks p l s

theorem high_location {p : Place} (a : Legal p) (s : 263598/100000 < score p) :
    ∃ w : View, dist (w.place p) current ≤ 56*(score current-score p) :=
  combined.band.distance p a s

theorem climb_to_optimum : Weighted.Ascent := combined.band.ascent

end Disk26
#print Disk26.Results
#print Disk26.combined
#print Disk26.BooleanAudit.combined_from_checks
#check Disk26.current_optimal
#check Disk26.gap_zero
#check Disk26.global_local
#check Disk26.high_location
#check Disk26.climb_to_optimum
#check Disk26.unrestricted_obstruction
#print axioms Disk26.combined
#print axioms Disk26.BooleanAudit.combined_from_checks
#print axioms Disk26.global_local
#print axioms Disk26.high_location
#print axioms Disk26.climb_to_optimum
#print axioms Disk26.unrestricted_obstruction
#print axioms Disk26.Bridge.double_ended

open Lean
open Disk26.BooleanAudit
set_option maxHeartbeats 0
set_option maxRecDepth 65536
run_cmd Lean.Elab.Command.liftTermElabM do
  let env ← getEnv
  let keys := fun a : Array Name => a.qsort (fun x y => x.toString < y.toString)
  let original := keys (← layout env ``Disk26.current_optimal).tests
  if original.size != 526 then throwError "Unexpected native inventory"
  let d ← layout env ``Disk26.combined
  if keys d.tests != original then throwError "Changed native inputs in the final result"
  logInfo m!"SAME Disk26.combined {original.size} closed Boolean names"
  let clean ← layout env ``Disk26.BooleanAudit.combined_from_checks
  if !clean.tests.isEmpty then throwError "Native computation in the conditional theorem"
  logInfo m!"PURE Disk26.BooleanAudit.combined_from_checks no native decisions"
