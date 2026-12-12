import KzLaw.GateCases
import KzLaw.Kernel.Effect

/-! A two-wording comparison, not an exhaustive version history. The dates
and clause-specific exceptions are reviewed inputs. Exact replacement of
the cited strings is checked independently in tools/gate_edits.py. -/
namespace KzLaw.GateEdits
open KzLaw.Exceptions KzLaw.GateCases KzLaw.Effect

theorem sites :
    link CaseSites.edit1 "K2100000400" "2" "3" 63 .selectDirect = true ∧
    link CaseSites.edit2 "Z970000155_" "104" "1" 2119 .differ = true ∧
    link CaseSites.edit3 "Z010000142_" "20" "1" 307 .fallback = true ∧
    link CaseSites.edit4 "Z010000142_" "23" "1" 385 .fallback = true ∧
    link CaseSites.edit5 "Z010000142_" "28" "1" 471 .given = true ∧
    link CaseSites.edit6 "Z040000567_" "3" "2" 334 .differ = true ∧
    link CaseSites.edit7 "Z060000175_" "2" "4" 106 .differ = true ∧
    link CaseSites.edit8 "Z1500000418" "2" "2" 321 .differ = true := by decide +kernel

def day (m d : Nat) := Date.ordinal ⟨2026,m,d⟩

theorem openings :
    Trigger.start { published := some (day 1 10),
                    periodEnd := fun m => if m = 6 then some (day 7 10) else none }
      (.afterMonths 6) = some (day 7 11) ∧
    Trigger.start { published := some (day 3 17) } (.afterDays 60) = some (day 5 17) ∧
    Trigger.start {} (.fixed ⟨2026,7,1⟩) = some (day 7 1) ∧
    Trigger.start { published := some (day 7 9) } (.afterDays 60) = some (day 9 8) := by
  decide +kernel

structure Edit where
  gate : Nat
  law : Nat
  start : Nat
  captured : Nat
  old : Kind
  revised : Kind

def edits : List Edit := [
  ⟨CaseSites.edit1Row,306,day 7 1,day 7 16,.selectDirect,.selectDirect⟩,
  ⟨CaseSites.edit2Row,343,day 9 8,day 5 17,.differ,.differ⟩,
  ⟨CaseSites.edit3Row,306,day 7 1,day 2 9,.fallback,.fallback⟩,
  ⟨CaseSites.edit4Row,306,day 7 1,day 2 9,.fallback,.fallback⟩,
  ⟨CaseSites.edit5Row,306,day 7 1,day 2 9,.given,.given⟩,
  ⟨CaseSites.edit6Row,256,day 7 11,day 4 13,.differ,.priority⟩,
  ⟨CaseSites.edit7Row,270,day 5 17,day 5 16,.differ,.priority⟩,
  ⟨CaseSites.edit8Row,256,day 7 11,day 1 16,.differ,.priority⟩]

def wording (e : Edit) (whenDay : Nat) := if whenDay < e.start then e.old else e.revised

theorem switches (e : Edit) (d : Nat) (h : e.old ≠ e.revised) :
    wording e d = e.revised ↔ e.start ≤ d := by
  unfold wording
  split <;> simp [h] <;> omega

theorem unchanged_operator (e : Edit) (h : e.old = e.revised) (d : Nat) :
    wording e d = e.old := by simp [wording,h]

/-- Of the eight exact changes, three change the extracted logical
operator. One old wording occurs in a capture after the opening day. -/
theorem timings :
    ((edits.filter (fun x => x.captured ≥ x.start)).map Edit.gate) = [CaseSites.edit1Row] ∧
    day 7 16 - day 7 1 = 15 ∧
    ((edits.filter (fun x => x.old != x.revised)).map Edit.gate) = [CaseSites.edit6Row,CaseSites.edit7Row,CaseSites.edit8Row] := by
  decide +kernel

theorem without_difference :
    (treaty .differ established established established rejected unknown).selection = some rejected ∧
    (treaty .priority established established established rejected unknown).priority = some established ∧
    (treaty .priority established established established rejected unknown).selection = none := by
  decide +kernel

end KzLaw.GateEdits
