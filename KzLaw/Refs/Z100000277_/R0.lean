import KzLaw.Acts.Z100000277_.S0

namespace KzLaw.Refs.Z100000277_.R0
open KzLaw

noncomputable def r0 : List Ref := [
  ⟨⟨KzLaw.Acts.Z100000277_.«a2», "1/2", some 2⟩, ⟨KzLaw.Acts.Z100000277_.«a6», "0/3", some 2⟩⟩,
  ⟨⟨KzLaw.Acts.Z100000277_.«a9», "", none⟩, ⟨KzLaw.Acts.Z100000277_.«a8», "", none⟩⟩,
  ⟨⟨KzLaw.Acts.Z100000277_.«a9», "0/4-1", some 4⟩, ⟨KzLaw.Acts.Z100000277_.«a12-1», "", none⟩⟩,
  ⟨⟨KzLaw.Acts.Z100000277_.«a9-1», "", none⟩, ⟨KzLaw.Acts.Z100000277_.«a8», "", none⟩⟩]
theorem r0_ok : r0.all Ref.ok = true := by decide +kernel

end KzLaw.Refs.Z100000277_.R0
