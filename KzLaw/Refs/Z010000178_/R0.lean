import KzLaw.Acts.Z010000178_.S0

namespace KzLaw.Refs.Z010000178_.R0
open KzLaw

noncomputable def r0 : List Ref := [
  ⟨⟨KzLaw.Acts.Z010000178_.«a1-1», "0/8", some 7⟩, ⟨KzLaw.Acts.Z010000178_.«a1», "", none⟩⟩,
  ⟨⟨KzLaw.Acts.Z010000178_.«a3», "2/1", some 2⟩, ⟨KzLaw.Acts.Z010000178_.«a7», "", none⟩⟩,
  ⟨⟨KzLaw.Acts.Z010000178_.«a3», "2/2", some 3⟩, ⟨KzLaw.Acts.Z010000178_.«a7», "", none⟩⟩,
  ⟨⟨KzLaw.Acts.Z010000178_.«a9», "3", some 2⟩, ⟨KzLaw.Acts.Z010000178_.«a4», "0/9", some 8⟩⟩]
theorem r0_ok : r0.all Ref.ok = true := by decide +kernel

end KzLaw.Refs.Z010000178_.R0
