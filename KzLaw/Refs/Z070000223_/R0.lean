import KzLaw.Acts.Z070000223_.S0

namespace KzLaw.Refs.Z070000223_.R0
open KzLaw

noncomputable def r0 : List Ref := [
  ⟨⟨KzLaw.Acts.Z070000223_.«a9», "2", some 1⟩, ⟨KzLaw.Acts.Z070000223_.«a9», "3/2", some 5⟩⟩,
  ⟨⟨KzLaw.Acts.Z070000223_.«a9», "2", some 1⟩, ⟨KzLaw.Acts.Z070000223_.«a9», "3/3", some 6⟩⟩,
  ⟨⟨KzLaw.Acts.Z070000223_.«a9», "2", some 1⟩, ⟨KzLaw.Acts.Z070000223_.«a9», "3/4", some 7⟩⟩,
  ⟨⟨KzLaw.Acts.Z070000223_.«a9», "2", some 1⟩, ⟨KzLaw.Acts.Z070000223_.«a9», "3/4-1", some 8⟩⟩,
  ⟨⟨KzLaw.Acts.Z070000223_.«a9», "2", some 1⟩, ⟨KzLaw.Acts.Z070000223_.«a9», "3/5", some 9⟩⟩,
  ⟨⟨KzLaw.Acts.Z070000223_.«a9», "2", some 1⟩, ⟨KzLaw.Acts.Z070000223_.«a9», "3/6", some 10⟩⟩,
  ⟨⟨KzLaw.Acts.Z070000223_.«a9», "2", some 1⟩, ⟨KzLaw.Acts.Z070000223_.«a9», "3/7", some 11⟩⟩,
  ⟨⟨KzLaw.Acts.Z070000223_.«a9», "2", some 1⟩, ⟨KzLaw.Acts.Z070000223_.«a9», "3/9", some 13⟩⟩,
  ⟨⟨KzLaw.Acts.Z070000223_.«a13», "1", some 0⟩, ⟨KzLaw.Acts.Z070000223_.«a9», "5", some 19⟩⟩,
  ⟨⟨KzLaw.Acts.Z070000223_.«a13», "3", some 2⟩, ⟨KzLaw.Acts.Z070000223_.«a9», "3", some 2⟩⟩,
  ⟨⟨KzLaw.Acts.Z070000223_.«a13», "3", some 2⟩, ⟨KzLaw.Acts.Z070000223_.«a9», "4", some 14⟩⟩]
theorem r0_ok : r0.all Ref.ok = true := by decide +kernel

end KzLaw.Refs.Z070000223_.R0
