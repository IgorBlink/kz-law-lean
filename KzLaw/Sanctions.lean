import KzLaw.Sanctions.S0
import KzLaw.Sanctions.S1
import KzLaw.Sanctions.S2
import KzLaw.Sanctions.S3
import KzLaw.Sanctions.S4
import KzLaw.Sanctions.S5
import KzLaw.Sanctions.S6
import KzLaw.Sanctions.S7
import KzLaw.Sanctions.S8
import KzLaw.Sanctions.S9
import KzLaw.Sanctions.S10
import KzLaw.Sanctions.S11
import KzLaw.Sanctions.S12
import KzLaw.Sanctions.S13
import KzLaw.Sanctions.S14
import KzLaw.Sanctions.S15
import KzLaw.Sanctions.S16
import KzLaw.Sanctions.S17
import KzLaw.Sanctions.S18
import KzLaw.Sanctions.S19
import KzLaw.Sanctions.S20
import KzLaw.Sanctions.S21
import KzLaw.Sanctions.S22
import KzLaw.Sanctions.S23
import KzLaw.Sanctions.S24
import KzLaw.Sanctions.S25
import KzLaw.Sanctions.S26
import KzLaw.Sanctions.S27
import KzLaw.Sanctions.S28
import KzLaw.Sanctions.S29
import KzLaw.Sanctions.S30
import KzLaw.Sanctions.S31
import KzLaw.Sanctions.S32
import KzLaw.Sanctions.S33
import KzLaw.Sanctions.S34
import KzLaw.Sanctions.S35
import KzLaw.Sanctions.S36
import KzLaw.Sanctions.S37
import KzLaw.Sanctions.S38

namespace KzLaw.Sanctions
set_option maxRecDepth 6000
noncomputable def groups := [S0.rules, S1.rules, S2.rules, S3.rules, S4.rules, S5.rules, S6.rules, S7.rules, S8.rules, S9.rules, S10.rules, S11.rules, S12.rules, S13.rules, S14.rules, S15.rules, S16.rules, S17.rules, S18.rules, S19.rules, S20.rules, S21.rules, S22.rules, S23.rules, S24.rules, S25.rules, S26.rules, S27.rules, S28.rules, S29.rules, S30.rules, S31.rules, S32.rules, S33.rules, S34.rules, S35.rules, S36.rules, S37.rules, S38.rules]
theorem verified : groups.all (fun xs => xs.all Rule.valid) = true := by
  simp only [groups,List.all_nil,List.all_cons,Bool.and_self,S0.checked, S1.checked, S2.checked, S3.checked, S4.checked, S5.checked, S6.checked, S7.checked, S8.checked, S9.checked, S10.checked, S11.checked, S12.checked, S13.checked, S14.checked, S15.checked, S16.checked, S17.checked, S18.checked, S19.checked, S20.checked, S21.checked, S22.checked, S23.checked, S24.checked, S25.checked, S26.checked, S27.checked, S28.checked, S29.checked, S30.checked, S31.checked, S32.checked, S33.checked, S34.checked, S35.checked, S36.checked, S37.checked, S38.checked]
def sumStats (xs : List (List Nat)) := (List.range 5).map fun j => (xs.map fun v => v[j]?.getD 0).sum
theorem totals : sumStats (groups.map metrics) = [3041, 6839, 3102, 209, 17] := by
  simp only [groups,List.map_cons,List.map_nil,S0.counts, S1.counts, S2.counts, S3.counts, S4.counts, S5.counts, S6.counts, S7.counts, S8.counts, S9.counts, S10.counts, S11.counts, S12.counts, S13.counts, S14.counts, S15.counts, S16.counts, S17.counts, S18.counts, S19.counts, S20.counts, S21.counts, S22.counts, S23.counts, S24.counts, S25.counts, S26.counts, S27.counts, S28.counts, S29.counts, S30.counts, S31.counts, S32.counts, S33.counts, S34.counts, S35.counts, S36.counts, S37.counts, S38.counts]
  decide +kernel
end KzLaw.Sanctions
