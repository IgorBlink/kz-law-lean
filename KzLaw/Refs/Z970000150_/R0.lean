import KzLaw.Acts.Z970000150_.S0

namespace KzLaw.Refs.Z970000150_.R0
open KzLaw

noncomputable def r0 : List Ref := [
  ⟨⟨KzLaw.Acts.Z970000150_.«a8», "1", some 0⟩, ⟨KzLaw.Acts.Z970000150_.«a2», "", none⟩⟩]
theorem r0_ok : r0.all Ref.ok = true := by decide +kernel

end KzLaw.Refs.Z970000150_.R0
