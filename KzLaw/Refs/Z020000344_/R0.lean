import KzLaw.Acts.Z020000344_.S0

namespace KzLaw.Refs.Z020000344_.R0
open KzLaw

noncomputable def r0 : List Ref := [
  ⟨⟨KzLaw.Acts.Z020000344_.«a6», "1", some 0⟩, ⟨KzLaw.Acts.Z020000344_.«a18», "", none⟩⟩,
  ⟨⟨KzLaw.Acts.Z020000344_.«a6», "4", some 5⟩, ⟨KzLaw.Acts.Z020000344_.«a6», "3", some 2⟩⟩,
  ⟨⟨KzLaw.Acts.Z020000344_.«a10», "4", some 3⟩, ⟨KzLaw.Acts.Z020000344_.«a10», "3", some 2⟩⟩,
  ⟨⟨KzLaw.Acts.Z020000344_.«a10», "7/4", some 10⟩, ⟨KzLaw.Acts.Z020000344_.«a10», "6", some 5⟩⟩,
  ⟨⟨KzLaw.Acts.Z020000344_.«a11», "1-1", some 1⟩, ⟨KzLaw.Acts.Z020000344_.«a10», "6", some 5⟩⟩,
  ⟨⟨KzLaw.Acts.Z020000344_.«a11», "1-1", some 1⟩, ⟨KzLaw.Acts.Z020000344_.«a8», "1", some 0⟩⟩,
  ⟨⟨KzLaw.Acts.Z020000344_.«a11», "1-1", some 1⟩, ⟨KzLaw.Acts.Z020000344_.«a8», "2", some 1⟩⟩,
  ⟨⟨KzLaw.Acts.Z020000344_.«a11», "1-1", some 1⟩, ⟨KzLaw.Acts.Z020000344_.«a8», "3", some 2⟩⟩,
  ⟨⟨KzLaw.Acts.Z020000344_.«a11», "1-1", some 1⟩, ⟨KzLaw.Acts.Z020000344_.«a8», "5", some 5⟩⟩,
  ⟨⟨KzLaw.Acts.Z020000344_.«a12», "", none⟩, ⟨KzLaw.Acts.Z020000344_.«a10», "6", some 5⟩⟩,
  ⟨⟨KzLaw.Acts.Z020000344_.«a13», "1/4", some 4⟩, ⟨KzLaw.Acts.Z020000344_.«a10», "6", some 5⟩⟩,
  ⟨⟨KzLaw.Acts.Z020000344_.«a14», "2-1", some 2⟩, ⟨KzLaw.Acts.Z020000344_.«a10», "6", some 5⟩⟩]
theorem r0_ok : r0.all Ref.ok = true := by decide +kernel

end KzLaw.Refs.Z020000344_.R0
