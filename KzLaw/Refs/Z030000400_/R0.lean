import KzLaw.Acts.Z030000400_.S0

namespace KzLaw.Refs.Z030000400_.R0
open KzLaw

noncomputable def r0 : List Ref := [
  ⟨⟨KzLaw.Acts.Z030000400_.«a9», "5", some 4⟩, ⟨KzLaw.Acts.Z030000400_.«a9», "1", some 0⟩⟩,
  ⟨⟨KzLaw.Acts.Z030000400_.«a9», "5", some 4⟩, ⟨KzLaw.Acts.Z030000400_.«a9», "4", some 3⟩⟩,
  ⟨⟨KzLaw.Acts.Z030000400_.«a13», "2", some 1⟩, ⟨KzLaw.Acts.Z030000400_.«a13», "1", some 0⟩⟩,
  ⟨⟨KzLaw.Acts.Z030000400_.«a29», "1", some 0⟩, ⟨KzLaw.Acts.Z030000400_.«a29», "2", some 1⟩⟩]
theorem r0_ok : r0.all Ref.ok = true := by decide +kernel

end KzLaw.Refs.Z030000400_.R0
