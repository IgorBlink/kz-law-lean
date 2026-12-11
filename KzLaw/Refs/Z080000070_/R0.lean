import KzLaw.Acts.Z080000070_.S0

namespace KzLaw.Refs.Z080000070_.R0
open KzLaw

noncomputable def r0 : List Ref := [
  ⟨⟨KzLaw.Acts.Z080000070_.«a17», "1/6", some 6⟩, ⟨KzLaw.Acts.Z080000070_.«a15», "2/4", some 5⟩⟩,
  ⟨⟨KzLaw.Acts.Z080000070_.«a17», "3", some 14⟩, ⟨KzLaw.Acts.Z080000070_.«a17», "1", some 0⟩⟩]
theorem r0_ok : r0.all Ref.ok = true := by decide +kernel

end KzLaw.Refs.Z080000070_.R0
