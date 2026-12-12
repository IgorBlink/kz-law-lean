import KzLaw.Acts.Z000000110_.S0

namespace KzLaw.Refs.Z000000110_.R0
open KzLaw

noncomputable def r0 : List Ref := [
  ⟨⟨KzLaw.Acts.Z000000110_.«a2», "0/12", some 13⟩, ⟨KzLaw.Acts.Z000000110_.«a3», "8", some 8⟩⟩,
  ⟨⟨KzLaw.Acts.Z000000110_.«a3», "1", some 0⟩, ⟨KzLaw.Acts.Z000000110_.«a5», "1/1", some 1⟩⟩,
  ⟨⟨KzLaw.Acts.Z000000110_.«a3», "1", some 0⟩, ⟨KzLaw.Acts.Z000000110_.«a5», "1/2", some 2⟩⟩,
  ⟨⟨KzLaw.Acts.Z000000110_.«a4», "1", some 0⟩, ⟨KzLaw.Acts.Z000000110_.«a5», "", none⟩⟩,
  ⟨⟨KzLaw.Acts.Z000000110_.«a4», "2", some 1⟩, ⟨KzLaw.Acts.Z000000110_.«a5», "1", some 0⟩⟩,
  ⟨⟨KzLaw.Acts.Z000000110_.«a5», "2", some 10⟩, ⟨KzLaw.Acts.Z000000110_.«a5», "1", some 0⟩⟩,
  ⟨⟨KzLaw.Acts.Z000000110_.«a5», "2/1", some 11⟩, ⟨KzLaw.Acts.Z000000110_.«a5», "2/2", some 12⟩⟩,
  ⟨⟨KzLaw.Acts.Z000000110_.«a5», "2/1", some 11⟩, ⟨KzLaw.Acts.Z000000110_.«a5», "2/6", some 16⟩⟩,
  ⟨⟨KzLaw.Acts.Z000000110_.«a5», "4", some 22⟩, ⟨KzLaw.Acts.Z000000110_.«a5», "2", some 10⟩⟩,
  ⟨⟨KzLaw.Acts.Z000000110_.«a10», "6", some 5⟩, ⟨KzLaw.Acts.Z000000110_.«a5», "1/1", some 1⟩⟩,
  ⟨⟨KzLaw.Acts.Z000000110_.«a10», "6", some 5⟩, ⟨KzLaw.Acts.Z000000110_.«a5», "1/2", some 2⟩⟩,
  ⟨⟨KzLaw.Acts.Z000000110_.«a11», "2/4", some 12⟩, ⟨KzLaw.Acts.Z000000110_.«a12», "3", some 2⟩⟩,
  ⟨⟨KzLaw.Acts.Z000000110_.«a12», "1", some 0⟩, ⟨KzLaw.Acts.Z000000110_.«a8», "2", some 1⟩⟩,
  ⟨⟨KzLaw.Acts.Z000000110_.«a12», "3", some 2⟩, ⟨KzLaw.Acts.Z000000110_.«a8», "2", some 1⟩⟩]
theorem r0_ok : r0.all Ref.ok = true := by decide +kernel

end KzLaw.Refs.Z000000110_.R0
