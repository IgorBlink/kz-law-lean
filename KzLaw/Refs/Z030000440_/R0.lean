import KzLaw.Acts.Z030000440_.S0

namespace KzLaw.Refs.Z030000440_.R0
open KzLaw

noncomputable def r0 : List Ref := [
  ⟨⟨KzLaw.Acts.Z030000440_.«a8-1», "3", some 2⟩, ⟨KzLaw.Acts.Z030000440_.«a19-1», "", none⟩⟩,
  ⟨⟨KzLaw.Acts.Z030000440_.«a13», "1/3", some 4⟩, ⟨KzLaw.Acts.Z030000440_.«a19-1», "", none⟩⟩,
  ⟨⟨KzLaw.Acts.Z030000440_.«a14», "1/4", some 4⟩, ⟨KzLaw.Acts.Z030000440_.«a20», "", none⟩⟩,
  ⟨⟨KzLaw.Acts.Z030000440_.«a14», "1/5", some 5⟩, ⟨KzLaw.Acts.Z030000440_.«a21», "", none⟩⟩,
  ⟨⟨KzLaw.Acts.Z030000440_.«a18», "3", some 2⟩, ⟨KzLaw.Acts.Z030000440_.«a8», "2", some 1⟩⟩,
  ⟨⟨KzLaw.Acts.Z030000440_.«a19», "6", some 11⟩, ⟨KzLaw.Acts.Z030000440_.«a19», "2", some 1⟩⟩,
  ⟨⟨KzLaw.Acts.Z030000440_.«a19», "7", some 12⟩, ⟨KzLaw.Acts.Z030000440_.«a19», "6", some 11⟩⟩,
  ⟨⟨KzLaw.Acts.Z030000440_.«a21», "4", some 11⟩, ⟨KzLaw.Acts.Z030000440_.«a19», "", none⟩⟩]
theorem r0_ok : r0.all Ref.ok = true := by decide +kernel

end KzLaw.Refs.Z030000440_.R0
