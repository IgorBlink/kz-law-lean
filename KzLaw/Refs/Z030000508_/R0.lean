import KzLaw.Acts.Z030000508_.S0

namespace KzLaw.Refs.Z030000508_.R0
open KzLaw

noncomputable def r0 : List Ref := [
  ⟨⟨KzLaw.Acts.Z030000508_.«a11», "4", some 19⟩, ⟨KzLaw.Acts.Z030000508_.«a11», "2-1", some 12⟩⟩,
  ⟨⟨KzLaw.Acts.Z030000508_.«a12», "", none⟩, ⟨KzLaw.Acts.Z030000508_.«a11», "", none⟩⟩,
  ⟨⟨KzLaw.Acts.Z030000508_.«a13», "1-1", some 9⟩, ⟨KzLaw.Acts.Z030000508_.«a14-2», "", none⟩⟩,
  ⟨⟨KzLaw.Acts.Z030000508_.«a20», "4", some 3⟩, ⟨KzLaw.Acts.Z030000508_.«a20», "1", some 0⟩⟩,
  ⟨⟨KzLaw.Acts.Z030000508_.«a20», "4", some 3⟩, ⟨KzLaw.Acts.Z030000508_.«a20», "2", some 1⟩⟩,
  ⟨⟨KzLaw.Acts.Z030000508_.«a20», "4", some 3⟩, ⟨KzLaw.Acts.Z030000508_.«a20», "3", some 2⟩⟩]
theorem r0_ok : r0.all Ref.ok = true := by decide +kernel

end KzLaw.Refs.Z030000508_.R0
