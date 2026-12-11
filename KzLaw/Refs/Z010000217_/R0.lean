import KzLaw.Acts.Z010000217_.S0

namespace KzLaw.Refs.Z010000217_.R0
open KzLaw

noncomputable def r0 : List Ref := [
  ⟨⟨KzLaw.Acts.Z010000217_.«a5», "3", some 2⟩, ⟨KzLaw.Acts.Z010000217_.«a5», "2", some 1⟩⟩,
  ⟨⟨KzLaw.Acts.Z010000217_.«a7», "1", some 0⟩, ⟨KzLaw.Acts.Z010000217_.«a9», "", none⟩⟩,
  ⟨⟨KzLaw.Acts.Z010000217_.«a7», "2", some 1⟩, ⟨KzLaw.Acts.Z010000217_.«a10», "", none⟩⟩,
  ⟨⟨KzLaw.Acts.Z010000217_.«a9», "2", some 1⟩, ⟨KzLaw.Acts.Z010000217_.«a9», "1", some 0⟩⟩,
  ⟨⟨KzLaw.Acts.Z010000217_.«a10», "0/1", some 0⟩, ⟨KzLaw.Acts.Z010000217_.«a7», "4/2", some 5⟩⟩,
  ⟨⟨KzLaw.Acts.Z010000217_.«a10», "0/3", some 2⟩, ⟨KzLaw.Acts.Z010000217_.«a7», "4", some 3⟩⟩,
  ⟨⟨KzLaw.Acts.Z010000217_.«a10», "0/5", some 4⟩, ⟨KzLaw.Acts.Z010000217_.«a7», "4", some 3⟩⟩,
  ⟨⟨KzLaw.Acts.Z010000217_.«a13», "3", some 2⟩, ⟨KzLaw.Acts.Z010000217_.«a13», "2", some 1⟩⟩,
  ⟨⟨KzLaw.Acts.Z010000217_.«a13», "4", some 3⟩, ⟨KzLaw.Acts.Z010000217_.«a13», "1", some 0⟩⟩,
  ⟨⟨KzLaw.Acts.Z010000217_.«a13», "4", some 3⟩, ⟨KzLaw.Acts.Z010000217_.«a13», "2", some 1⟩⟩]
theorem r0_ok : r0.all Ref.ok = true := by decide +kernel

end KzLaw.Refs.Z010000217_.R0
