import KzLaw.Acts.Z030000510_.S0

namespace KzLaw.Refs.Z030000510_.R0
open KzLaw

noncomputable def r0 : List Ref := [
  ⟨⟨KzLaw.Acts.Z030000510_.«a16-2», "4", some 3⟩, ⟨KzLaw.Acts.Z030000510_.«a16-2», "3", some 2⟩⟩]
theorem r0_ok : r0.all Ref.ok = true := by decide +kernel

end KzLaw.Refs.Z030000510_.R0
