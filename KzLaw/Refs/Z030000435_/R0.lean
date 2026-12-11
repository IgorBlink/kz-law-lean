import KzLaw.Acts.Z030000435_.S0

namespace KzLaw.Refs.Z030000435_.R0
open KzLaw

noncomputable def r0 : List Ref := [
  ⟨⟨KzLaw.Acts.Z030000435_.«a8-1», "3", some 2⟩, ⟨KzLaw.Acts.Z030000435_.«a19-1», "", none⟩⟩,
  ⟨⟨KzLaw.Acts.Z030000435_.«a13», "1/3-1", some 5⟩, ⟨KzLaw.Acts.Z030000435_.«a19-1», "", none⟩⟩,
  ⟨⟨KzLaw.Acts.Z030000435_.«a14», "1/3", some 3⟩, ⟨KzLaw.Acts.Z030000435_.«a20», "", none⟩⟩,
  ⟨⟨KzLaw.Acts.Z030000435_.«a14», "1/4", some 4⟩, ⟨KzLaw.Acts.Z030000435_.«a21», "", none⟩⟩,
  ⟨⟨KzLaw.Acts.Z030000435_.«a18», "3", some 2⟩, ⟨KzLaw.Acts.Z030000435_.«a8», "2", some 1⟩⟩,
  ⟨⟨KzLaw.Acts.Z030000435_.«a19», "6", some 9⟩, ⟨KzLaw.Acts.Z030000435_.«a19», "2", some 1⟩⟩,
  ⟨⟨KzLaw.Acts.Z030000435_.«a19», "7", some 10⟩, ⟨KzLaw.Acts.Z030000435_.«a19», "6", some 9⟩⟩,
  ⟨⟨KzLaw.Acts.Z030000435_.«a21», "5", some 14⟩, ⟨KzLaw.Acts.Z030000435_.«a19», "", none⟩⟩]
theorem r0_ok : r0.all Ref.ok = true := by decide +kernel

end KzLaw.Refs.Z030000435_.R0
