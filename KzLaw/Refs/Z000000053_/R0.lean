import KzLaw.Acts.Z000000053_.S0

namespace KzLaw.Refs.Z000000053_.R0
open KzLaw

noncomputable def r0 : List Ref := [
  ⟨⟨KzLaw.Acts.Z000000053_.«a6-4», "0/9", some 8⟩, ⟨KzLaw.Acts.Z000000053_.«a18», "", none⟩⟩,
  ⟨⟨KzLaw.Acts.Z000000053_.«a6-4», "0/10", some 9⟩, ⟨KzLaw.Acts.Z000000053_.«a18», "", none⟩⟩,
  ⟨⟨KzLaw.Acts.Z000000053_.«a6-5», "0/3", some 2⟩, ⟨KzLaw.Acts.Z000000053_.«a18», "", none⟩⟩,
  ⟨⟨KzLaw.Acts.Z000000053_.«a6-5», "0/4", some 3⟩, ⟨KzLaw.Acts.Z000000053_.«a18», "", none⟩⟩,
  ⟨⟨KzLaw.Acts.Z000000053_.«a11-1», "", none⟩, ⟨KzLaw.Acts.Z000000053_.«a8», "", none⟩⟩,
  ⟨⟨KzLaw.Acts.Z000000053_.«a11-2», "2", some 1⟩, ⟨KzLaw.Acts.Z000000053_.«a22», "", none⟩⟩,
  ⟨⟨KzLaw.Acts.Z000000053_.«a12», "", none⟩, ⟨KzLaw.Acts.Z000000053_.«a8», "", none⟩⟩,
  ⟨⟨KzLaw.Acts.Z000000053_.«a17», "1", some 0⟩, ⟨KzLaw.Acts.Z000000053_.«a22», "", none⟩⟩,
  ⟨⟨KzLaw.Acts.Z000000053_.«a17», "2", some 1⟩, ⟨KzLaw.Acts.Z000000053_.«a22», "", none⟩⟩,
  ⟨⟨KzLaw.Acts.Z000000053_.«a17», "6", some 6⟩, ⟨KzLaw.Acts.Z000000053_.«a19», "", none⟩⟩,
  ⟨⟨KzLaw.Acts.Z000000053_.«a19», "1", some 0⟩, ⟨KzLaw.Acts.Z000000053_.«a22», "", none⟩⟩,
  ⟨⟨KzLaw.Acts.Z000000053_.«a22», "2", some 8⟩, ⟨KzLaw.Acts.Z000000053_.«a22», "1", some 0⟩⟩,
  ⟨⟨KzLaw.Acts.Z000000053_.«a24», "1", some 0⟩, ⟨KzLaw.Acts.Z000000053_.«a22», "1", some 0⟩⟩,
  ⟨⟨KzLaw.Acts.Z000000053_.«a24», "3", some 8⟩, ⟨KzLaw.Acts.Z000000053_.«a22», "1", some 0⟩⟩,
  ⟨⟨KzLaw.Acts.Z000000053_.«a31», "2", some 4⟩, ⟨KzLaw.Acts.Z000000053_.«a31», "1", some 0⟩⟩]
theorem r0_ok : r0.all Ref.ok = true := by decide +kernel

end KzLaw.Refs.Z000000053_.R0
