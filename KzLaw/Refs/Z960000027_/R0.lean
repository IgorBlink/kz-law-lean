import KzLaw.Acts.Z960000027_.S0

namespace KzLaw.Refs.Z960000027_.R0
open KzLaw

noncomputable def r0 : List Ref := [
  ⟨⟨KzLaw.Acts.Z960000027_.«a28», "0/8", some 7⟩, ⟨KzLaw.Acts.Z960000027_.«a11», "", none⟩⟩,
  ⟨⟨KzLaw.Acts.Z960000027_.«a29», "", none⟩, ⟨KzLaw.Acts.Z960000027_.«a8», "", none⟩⟩,
  ⟨⟨KzLaw.Acts.Z960000027_.«a29», "", none⟩, ⟨KzLaw.Acts.Z960000027_.«a10», "", none⟩⟩]
theorem r0_ok : r0.all Ref.ok = true := by decide +kernel

end KzLaw.Refs.Z960000027_.R0
