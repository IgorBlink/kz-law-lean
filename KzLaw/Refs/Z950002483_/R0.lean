import KzLaw.Acts.Z950002483_.S0

namespace KzLaw.Refs.Z950002483_.R0
open KzLaw

noncomputable def r0 : List Ref := [
  ⟨⟨KzLaw.Acts.Z950002483_.«a1-2», "3", some 13⟩, ⟨KzLaw.Acts.Z950002483_.«a1-2», "2/2", some 3⟩⟩,
  ⟨⟨KzLaw.Acts.Z950002483_.«a1-2», "3", some 13⟩, ⟨KzLaw.Acts.Z950002483_.«a1-2», "2/3", some 4⟩⟩,
  ⟨⟨KzLaw.Acts.Z950002483_.«a1-2», "3", some 13⟩, ⟨KzLaw.Acts.Z950002483_.«a1-2», "2/4", some 5⟩⟩,
  ⟨⟨KzLaw.Acts.Z950002483_.«a1-2», "4", some 14⟩, ⟨KzLaw.Acts.Z950002483_.«a1-2», "2/1", some 2⟩⟩,
  ⟨⟨KzLaw.Acts.Z950002483_.«a1-2», "4", some 14⟩, ⟨KzLaw.Acts.Z950002483_.«a1-2», "2/2", some 3⟩⟩,
  ⟨⟨KzLaw.Acts.Z950002483_.«a1-2», "4", some 14⟩, ⟨KzLaw.Acts.Z950002483_.«a1-2», "2/3", some 4⟩⟩,
  ⟨⟨KzLaw.Acts.Z950002483_.«a1-2», "4", some 14⟩, ⟨KzLaw.Acts.Z950002483_.«a1-2», "2/4", some 5⟩⟩,
  ⟨⟨KzLaw.Acts.Z950002483_.«a1-2», "4", some 14⟩, ⟨KzLaw.Acts.Z950002483_.«a1-2», "2/5", some 6⟩⟩,
  ⟨⟨KzLaw.Acts.Z950002483_.«a1-2», "4", some 14⟩, ⟨KzLaw.Acts.Z950002483_.«a1-2», "2/8", some 9⟩⟩,
  ⟨⟨KzLaw.Acts.Z950002483_.«a1-2», "4", some 14⟩, ⟨KzLaw.Acts.Z950002483_.«a1-2», "2/9", some 10⟩⟩,
  ⟨⟨KzLaw.Acts.Z950002483_.«a12», "1", some 0⟩, ⟨KzLaw.Acts.Z950002483_.«a13», "1", some 0⟩⟩]
theorem r0_ok : r0.all Ref.ok = true := by decide +kernel

end KzLaw.Refs.Z950002483_.R0
