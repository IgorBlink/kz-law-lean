import KzLaw.Acts.Z030000387_.S0
import KzLaw.Acts.Z040000567_.S0

namespace KzLaw.Refs.Z030000387_.R0
open KzLaw

noncomputable def r0 : List Ref := [
  ⟨⟨KzLaw.Acts.Z030000387_.«a3-4», "1", some 0⟩, ⟨KzLaw.Acts.Z030000387_.«a3-2», "1", some 0⟩⟩,
  ⟨⟨KzLaw.Acts.Z030000387_.«a3-4», "2/2", some 3⟩, ⟨KzLaw.Acts.Z040000567_.«a41-1», "1-2", some 2⟩⟩,
  ⟨⟨KzLaw.Acts.Z030000387_.«a3-5», "3", some 7⟩, ⟨KzLaw.Acts.Z030000387_.«a3-5», "2", some 1⟩⟩,
  ⟨⟨KzLaw.Acts.Z030000387_.«a4», "2", some 1⟩, ⟨KzLaw.Acts.Z030000387_.«a4», "1", some 0⟩⟩,
  ⟨⟨KzLaw.Acts.Z030000387_.«a7», "3", some 2⟩, ⟨KzLaw.Acts.Z030000387_.«a7», "1", some 0⟩⟩,
  ⟨⟨KzLaw.Acts.Z030000387_.«a12», "2/6", some 12⟩, ⟨KzLaw.Acts.Z030000387_.«a15», "", none⟩⟩,
  ⟨⟨KzLaw.Acts.Z030000387_.«a12», "2/6", some 12⟩, ⟨KzLaw.Acts.Z030000387_.«a16», "", none⟩⟩,
  ⟨⟨KzLaw.Acts.Z030000387_.«a12-1», "1-1", some 1⟩, ⟨KzLaw.Acts.Z030000387_.«a3-2», "2", some 1⟩⟩,
  ⟨⟨KzLaw.Acts.Z030000387_.«a14», "4", some 9⟩, ⟨KzLaw.Acts.Z030000387_.«a14», "2", some 1⟩⟩,
  ⟨⟨KzLaw.Acts.Z030000387_.«a14-1», "1", some 0⟩, ⟨KzLaw.Acts.Z040000567_.«a41-1», "1-2", some 2⟩⟩,
  ⟨⟨KzLaw.Acts.Z030000387_.«a16», "1", some 0⟩, ⟨KzLaw.Acts.Z030000387_.«a4», "2/1", some 2⟩⟩,
  ⟨⟨KzLaw.Acts.Z030000387_.«a16», "2", some 10⟩, ⟨KzLaw.Acts.Z030000387_.«a4», "2/2", some 3⟩⟩,
  ⟨⟨KzLaw.Acts.Z030000387_.«a16», "3", some 16⟩, ⟨KzLaw.Acts.Z030000387_.«a4», "2/2", some 3⟩⟩,
  ⟨⟨KzLaw.Acts.Z030000387_.«a21», "1", some 0⟩, ⟨KzLaw.Acts.Z030000387_.«a15», "2", some 12⟩⟩]
theorem r0_ok : r0.all Ref.ok = true := by decide +kernel

end KzLaw.Refs.Z030000387_.R0
