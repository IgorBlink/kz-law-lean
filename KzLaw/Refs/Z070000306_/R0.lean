import KzLaw.Acts.Z070000306_.S0

namespace KzLaw.Refs.Z070000306_.R0
open KzLaw

noncomputable def r0 : List Ref := [
  ⟨⟨KzLaw.Acts.Z070000306_.«a7», "7", some 20⟩, ⟨KzLaw.Acts.Z070000306_.«a7», "6", some 13⟩⟩,
  ⟨⟨KzLaw.Acts.Z070000306_.«a10», "0/3", some 2⟩, ⟨KzLaw.Acts.Z070000306_.«a3», "0/10", some 9⟩⟩]
theorem r0_ok : r0.all Ref.ok = true := by decide +kernel

end KzLaw.Refs.Z070000306_.R0
