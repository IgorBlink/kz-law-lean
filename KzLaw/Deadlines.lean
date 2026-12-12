import KzLaw.Deadlines.T0
import KzLaw.Deadlines.T1
import KzLaw.Deadlines.T2
import KzLaw.Deadlines.T3
import KzLaw.Deadlines.T4
import KzLaw.Deadlines.T5
import KzLaw.Deadlines.T6
import KzLaw.Deadlines.T7
import KzLaw.Deadlines.T8
import KzLaw.Deadlines.T9
import KzLaw.Deadlines.T10
import KzLaw.Deadlines.T11
import KzLaw.Deadlines.T12
import KzLaw.Deadlines.T13
import KzLaw.Deadlines.T14
import KzLaw.Deadlines.T15
import KzLaw.Deadlines.T16
import KzLaw.Deadlines.T17
import KzLaw.Deadlines.T18
import KzLaw.Deadlines.T19
import KzLaw.Deadlines.T20
import KzLaw.Deadlines.T21
import KzLaw.Deadlines.T22
import KzLaw.Deadlines.T23
import KzLaw.Deadlines.T24
import KzLaw.Deadlines.T25
import KzLaw.Deadlines.T26
import KzLaw.Deadlines.T27
import KzLaw.Deadlines.T28
import KzLaw.Deadlines.T29
import KzLaw.Deadlines.T30
import KzLaw.Deadlines.T31
import KzLaw.Deadlines.T32
import KzLaw.Deadlines.T33
import KzLaw.Deadlines.T34

namespace KzLaw.Deadlines
set_option maxRecDepth 8000
noncomputable def registry := [T0.spans, T1.spans, T2.spans, T3.spans, T4.spans, T5.spans, T6.spans, T7.spans, T8.spans, T9.spans, T10.spans, T11.spans, T12.spans, T13.spans, T14.spans, T15.spans, T16.spans, T17.spans, T18.spans, T19.spans, T20.spans, T21.spans, T22.spans, T23.spans, T24.spans, T25.spans, T26.spans, T27.spans, T28.spans, T29.spans, T30.spans, T31.spans, T32.spans, T33.spans, T34.spans]
theorem checked : registry.all (fun xs => xs.all Span.valid) = true := by
  simp only [registry,List.all_nil,List.all_cons,Bool.and_self,T0.checked, T1.checked, T2.checked, T3.checked, T4.checked, T5.checked, T6.checked, T7.checked, T8.checked, T9.checked, T10.checked, T11.checked, T12.checked, T13.checked, T14.checked, T15.checked, T16.checked, T17.checked, T18.checked, T19.checked, T20.checked, T21.checked, T22.checked, T23.checked, T24.checked, T25.checked, T26.checked, T27.checked, T28.checked, T29.checked, T30.checked, T31.checked, T32.checked, T33.checked, T34.checked]
theorem total : (registry.map List.length).sum = 4157 := by
  simp only [registry,List.map_cons,List.map_nil,List.sum_cons,List.sum_nil,T0.size, T1.size, T2.size, T3.size, T4.size, T5.size, T6.size, T7.size, T8.size, T9.size, T10.size, T11.size, T12.size, T13.size, T14.size, T15.size, T16.size, T17.size, T18.size, T19.size, T20.size, T21.size, T22.size, T23.size, T24.size, T25.size, T26.size, T27.size, T28.size, T29.size, T30.size, T31.size, T32.size, T33.size, T34.size]
  <;> decide +kernel
end KzLaw.Deadlines
