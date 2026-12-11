import KzLaw.Acts.K940001000_.S1
import KzLaw.Acts.Z060000126_.S0

namespace KzLaw.Refs.Z060000126_.R0
open KzLaw

noncomputable def r0 : List Ref := [
  ⟨⟨KzLaw.Acts.Z060000126_.«a2-2», "", none⟩, ⟨KzLaw.Acts.Z060000126_.«a2-1», "1", some 0⟩⟩,
  ⟨⟨KzLaw.Acts.Z060000126_.«a2-2», "", none⟩, ⟨KzLaw.Acts.Z060000126_.«a2-1», "2", some 1⟩⟩,
  ⟨⟨KzLaw.Acts.Z060000126_.«a4-2», "1/5", some 5⟩, ⟨KzLaw.Acts.Z060000126_.«a4-2», "2", some 6⟩⟩,
  ⟨⟨KzLaw.Acts.Z060000126_.«a5-1», "", none⟩, ⟨KzLaw.Acts.Z060000126_.«a13», "", none⟩⟩,
  ⟨⟨KzLaw.Acts.Z060000126_.«a6-5», "2", some 1⟩, ⟨KzLaw.Acts.K940001000_.«a346», "", none⟩⟩,
  ⟨⟨KzLaw.Acts.Z060000126_.«a6-9», "2", some 1⟩, ⟨KzLaw.Acts.Z060000126_.«a6-8», "2", some 1⟩⟩,
  ⟨⟨KzLaw.Acts.Z060000126_.«a11», "2", some 1⟩, ⟨KzLaw.Acts.Z060000126_.«a11», "1", some 0⟩⟩,
  ⟨⟨KzLaw.Acts.Z060000126_.«a14-2», "3", some 3⟩, ⟨KzLaw.Acts.Z060000126_.«a14-1», "3", some 6⟩⟩,
  ⟨⟨KzLaw.Acts.Z060000126_.«a14-3», "4", some 13⟩, ⟨KzLaw.Acts.Z060000126_.«a14-3», "1/1", some 1⟩⟩,
  ⟨⟨KzLaw.Acts.Z060000126_.«a14-3», "4", some 13⟩, ⟨KzLaw.Acts.Z060000126_.«a14-3», "2", some 4⟩⟩,
  ⟨⟨KzLaw.Acts.Z060000126_.«a14-3», "4", some 13⟩, ⟨KzLaw.Acts.Z060000126_.«a14-3», "4/1", some 14⟩⟩,
  ⟨⟨KzLaw.Acts.Z060000126_.«a14-3», "4", some 13⟩, ⟨KzLaw.Acts.Z060000126_.«a14-3», "4/3", some 16⟩⟩,
  ⟨⟨KzLaw.Acts.Z060000126_.«a14-3», "4", some 13⟩, ⟨KzLaw.Acts.Z060000126_.«a14-3», "4/4", some 17⟩⟩,
  ⟨⟨KzLaw.Acts.Z060000126_.«a14-3», "5", some 18⟩, ⟨KzLaw.Acts.Z060000126_.«a14-3», "4", some 13⟩⟩,
  ⟨⟨KzLaw.Acts.Z060000126_.«a14-3», "5", some 18⟩, ⟨KzLaw.Acts.Z060000126_.«a14-3», "1", some 0⟩⟩,
  ⟨⟨KzLaw.Acts.Z060000126_.«a14-3», "5", some 18⟩, ⟨KzLaw.Acts.Z060000126_.«a14-3», "2", some 4⟩⟩,
  ⟨⟨KzLaw.Acts.Z060000126_.«a14-3», "5", some 18⟩, ⟨KzLaw.Acts.Z060000126_.«a14-3», "3", some 9⟩⟩]
theorem r0_ok : r0.all Ref.ok = true := by decide +kernel

end KzLaw.Refs.Z060000126_.R0
