import KzLaw.Acts.Z090000216_.S0

namespace KzLaw.Refs.Z090000216_.R0
open KzLaw

noncomputable def r0 : List Ref := [
  ⟨⟨KzLaw.Acts.Z090000216_.«a4», "0/6", some 5⟩, ⟨KzLaw.Acts.Z090000216_.«a18», "2", some 1⟩⟩,
  ⟨⟨KzLaw.Acts.Z090000216_.«a11», "2", some 1⟩, ⟨KzLaw.Acts.Z090000216_.«a1», "0/1", some 0⟩⟩,
  ⟨⟨KzLaw.Acts.Z090000216_.«a11», "2", some 1⟩, ⟨KzLaw.Acts.Z090000216_.«a10», "", none⟩⟩,
  ⟨⟨KzLaw.Acts.Z090000216_.«a11», "2", some 1⟩, ⟨KzLaw.Acts.Z090000216_.«a12», "", none⟩⟩,
  ⟨⟨KzLaw.Acts.Z090000216_.«a11», "2", some 1⟩, ⟨KzLaw.Acts.Z090000216_.«a13», "", none⟩⟩,
  ⟨⟨KzLaw.Acts.Z090000216_.«a11», "2", some 1⟩, ⟨KzLaw.Acts.Z090000216_.«a14», "", none⟩⟩,
  ⟨⟨KzLaw.Acts.Z090000216_.«a21», "0/1", some 0⟩, ⟨KzLaw.Acts.Z090000216_.«a8», "2/6", some 16⟩⟩,
  ⟨⟨KzLaw.Acts.Z090000216_.«a21», "0/2", some 1⟩, ⟨KzLaw.Acts.Z090000216_.«a10», "6", some 5⟩⟩,
  ⟨⟨KzLaw.Acts.Z090000216_.«a21», "0/3", some 2⟩, ⟨KzLaw.Acts.Z090000216_.«a11», "1", some 0⟩⟩,
  ⟨⟨KzLaw.Acts.Z090000216_.«a21», "0/4", some 3⟩, ⟨KzLaw.Acts.Z090000216_.«a12», "0/10", some 9⟩⟩]
theorem r0_ok : r0.all Ref.ok = true := by decide +kernel

end KzLaw.Refs.Z090000216_.R0
