import KzLaw.Exceptions.E0
import KzLaw.Exceptions.E1
import KzLaw.Exceptions.E2
import KzLaw.Exceptions.E3
import KzLaw.Exceptions.E4
import KzLaw.Exceptions.E5
import KzLaw.Exceptions.E6
import KzLaw.Exceptions.E7
import KzLaw.Exceptions.E8
import KzLaw.Exceptions.E9
import KzLaw.Exceptions.E10
import KzLaw.Exceptions.E11
import KzLaw.Exceptions.E12
import KzLaw.Exceptions.E13
import KzLaw.Exceptions.E14
import KzLaw.Exceptions.E15
import KzLaw.Exceptions.E16
import KzLaw.Exceptions.E17
import KzLaw.Exceptions.E18
import KzLaw.Exceptions.E19
import KzLaw.Exceptions.E20
import KzLaw.Exceptions.E21
import KzLaw.Exceptions.E22
import KzLaw.Exceptions.E23
import KzLaw.Exceptions.E24
import KzLaw.Exceptions.E25
import KzLaw.Exceptions.E26
import KzLaw.Exceptions.E27
import KzLaw.Exceptions.E28
import KzLaw.Exceptions.E29
import KzLaw.Exceptions.E30
import KzLaw.Exceptions.E31
import KzLaw.Exceptions.E32
import KzLaw.Exceptions.E33
import KzLaw.Exceptions.E34
import KzLaw.Exceptions.E35
import KzLaw.Exceptions.E36
import KzLaw.Exceptions.E37
import KzLaw.Exceptions.E38
import KzLaw.Exceptions.E39
import KzLaw.Exceptions.E40
import KzLaw.Exceptions.E41

namespace KzLaw.Exceptions
set_option maxRecDepth 4000
noncomputable def groups : List (List Occurrence) := [E0.entries, E1.entries, E2.entries, E3.entries, E4.entries, E5.entries, E6.entries, E7.entries, E8.entries, E9.entries, E10.entries, E11.entries, E12.entries, E13.entries, E14.entries, E15.entries, E16.entries, E17.entries, E18.entries, E19.entries, E20.entries, E21.entries, E22.entries, E23.entries, E24.entries, E25.entries, E26.entries, E27.entries, E28.entries, E29.entries, E30.entries, E31.entries, E32.entries, E33.entries, E34.entries, E35.entries, E36.entries, E37.entries, E38.entries, E39.entries, E40.entries, E41.entries]
theorem verified : groups.all (fun xs => xs.all Occurrence.valid) = true := by
  simp only [groups,List.all_nil,List.all_cons,Bool.and_self,E0.checked, E1.checked, E2.checked, E3.checked, E4.checked, E5.checked, E6.checked, E7.checked, E8.checked, E9.checked, E10.checked, E11.checked, E12.checked, E13.checked, E14.checked, E15.checked, E16.checked, E17.checked, E18.checked, E19.checked, E20.checked, E21.checked, E22.checked, E23.checked, E24.checked, E25.checked, E26.checked, E27.checked, E28.checked, E29.checked, E30.checked, E31.checked, E32.checked, E33.checked, E34.checked, E35.checked, E36.checked, E37.checked, E38.checked, E39.checked, E40.checked, E41.checked]
theorem total : (groups.map List.length).sum = 3735 := by
  simp only [groups,List.map_nil,List.map_cons,E0.size, E1.size, E2.size, E3.size, E4.size, E5.size, E6.size, E7.size, E8.size, E9.size, E10.size, E11.size, E12.size, E13.size, E14.size, E15.size, E16.size, E17.size, E18.size, E19.size, E20.size, E21.size, E22.size, E23.size, E24.size, E25.size, E26.size, E27.size, E28.size, E29.size, E30.size, E31.size, E32.size, E33.size, E34.size, E35.size, E36.size, E37.size, E38.size, E39.size, E40.size, E41.size]
  decide +kernel
theorem agreements : (groups.map (fun xs => (xs.filter (·.kind.treaty)).length)).sum = 238 := by
  simp only [groups,List.map_nil,List.map_cons,E0.count, E1.count, E2.count, E3.count, E4.count, E5.count, E6.count, E7.count, E8.count, E9.count, E10.count, E11.count, E12.count, E13.count, E14.count, E15.count, E16.count, E17.count, E18.count, E19.count, E20.count, E21.count, E22.count, E23.count, E24.count, E25.count, E26.count, E27.count, E28.count, E29.count, E30.count, E31.count, E32.count, E33.count, E34.count, E35.count, E36.count, E37.count, E38.count, E39.count, E40.count, E41.count]
  decide +kernel
end KzLaw.Exceptions
