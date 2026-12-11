import KzLaw.Acts.Z930004200_.S0

namespace KzLaw.Refs.Z930004200_.R0
open KzLaw

noncomputable def r0 : List Ref := [
  ⟨⟨KzLaw.Acts.Z930004200_.«a14-2», "1", some 0⟩, ⟨KzLaw.Acts.Z930004200_.«a3», "0/1", some 0⟩⟩,
  ⟨⟨KzLaw.Acts.Z930004200_.«a14-2», "1", some 0⟩, ⟨KzLaw.Acts.Z930004200_.«a3», "0/2", some 1⟩⟩,
  ⟨⟨KzLaw.Acts.Z930004200_.«a14-2», "1", some 0⟩, ⟨KzLaw.Acts.Z930004200_.«a3», "0/3", some 2⟩⟩,
  ⟨⟨KzLaw.Acts.Z930004200_.«a14-2», "2", some 1⟩, ⟨KzLaw.Acts.Z930004200_.«a3», "0/4", some 3⟩⟩,
  ⟨⟨KzLaw.Acts.Z930004200_.«a14-2», "2", some 1⟩, ⟨KzLaw.Acts.Z930004200_.«a3», "0/5", some 4⟩⟩,
  ⟨⟨KzLaw.Acts.Z930004200_.«a14-2», "3", some 2⟩, ⟨KzLaw.Acts.Z930004200_.«a2», "2", some 1⟩⟩,
  ⟨⟨KzLaw.Acts.Z930004200_.«a16», "", none⟩, ⟨KzLaw.Acts.Z930004200_.«a3», "0/4", some 3⟩⟩,
  ⟨⟨KzLaw.Acts.Z930004200_.«a16», "", none⟩, ⟨KzLaw.Acts.Z930004200_.«a3», "0/5", some 4⟩⟩]
theorem r0_ok : r0.all Ref.ok = true := by decide +kernel

end KzLaw.Refs.Z930004200_.R0
