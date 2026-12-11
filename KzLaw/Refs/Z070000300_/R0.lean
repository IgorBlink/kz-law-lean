import KzLaw.Acts.Z070000300_.S0

namespace KzLaw.Refs.Z070000300_.R0
open KzLaw

noncomputable def r0 : List Ref := [
  ⟨⟨KzLaw.Acts.Z070000300_.«a3», "", none⟩, ⟨KzLaw.Acts.Z070000300_.«a8», "", none⟩⟩,
  ⟨⟨KzLaw.Acts.Z070000300_.«a10», "2", some 1⟩, ⟨KzLaw.Acts.Z070000300_.«a8», "", none⟩⟩,
  ⟨⟨KzLaw.Acts.Z070000300_.«a10», "2/1", some 2⟩, ⟨KzLaw.Acts.Z070000300_.«a10», "1", some 0⟩⟩,
  ⟨⟨KzLaw.Acts.Z070000300_.«a10», "2/2", some 3⟩, ⟨KzLaw.Acts.Z070000300_.«a10», "1", some 0⟩⟩]
theorem r0_ok : r0.all Ref.ok = true := by decide +kernel

end KzLaw.Refs.Z070000300_.R0
