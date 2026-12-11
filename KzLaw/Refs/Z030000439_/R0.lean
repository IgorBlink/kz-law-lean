import KzLaw.Acts.Z030000439_.S0

namespace KzLaw.Refs.Z030000439_.R0
open KzLaw

noncomputable def r0 : List Ref := [
  ⟨⟨KzLaw.Acts.Z030000439_.«a10», "1/1", some 1⟩, ⟨KzLaw.Acts.Z030000439_.«a6», "", none⟩⟩,
  ⟨⟨KzLaw.Acts.Z030000439_.«a10», "1/1", some 1⟩, ⟨KzLaw.Acts.Z030000439_.«a7», "", none⟩⟩,
  ⟨⟨KzLaw.Acts.Z030000439_.«a10», "1/1", some 1⟩, ⟨KzLaw.Acts.Z030000439_.«a8», "", none⟩⟩]
theorem r0_ok : r0.all Ref.ok = true := by decide +kernel

end KzLaw.Refs.Z030000439_.R0
