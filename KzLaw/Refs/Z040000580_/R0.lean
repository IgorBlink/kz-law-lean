import KzLaw.Acts.K990000409_.S1
import KzLaw.Acts.Z040000580_.S0

namespace KzLaw.Refs.Z040000580_.R0
open KzLaw

noncomputable def r0 : List Ref := [
  ⟨⟨KzLaw.Acts.Z040000580_.«a8», "5", some 5⟩, ⟨KzLaw.Acts.K990000409_.«a826», "", none⟩⟩,
  ⟨⟨KzLaw.Acts.Z040000580_.«a8-1», "3", some 2⟩, ⟨KzLaw.Acts.Z040000580_.«a21-1», "", none⟩⟩,
  ⟨⟨KzLaw.Acts.Z040000580_.«a12», "1/5-1", some 6⟩, ⟨KzLaw.Acts.Z040000580_.«a21-1», "", none⟩⟩,
  ⟨⟨KzLaw.Acts.Z040000580_.«a14», "1/5-1", some 6⟩, ⟨KzLaw.Acts.Z040000580_.«a21-1», "", none⟩⟩,
  ⟨⟨KzLaw.Acts.Z040000580_.«a14», "2", some 9⟩, ⟨KzLaw.Acts.Z040000580_.«a14», "1", some 0⟩⟩,
  ⟨⟨KzLaw.Acts.Z040000580_.«a16», "3", some 2⟩, ⟨KzLaw.Acts.Z040000580_.«a16», "1", some 0⟩⟩,
  ⟨⟨KzLaw.Acts.Z040000580_.«a18», "5", some 7⟩, ⟨KzLaw.Acts.Z040000580_.«a18», "2", some 1⟩⟩,
  ⟨⟨KzLaw.Acts.Z040000580_.«a18», "7", some 9⟩, ⟨KzLaw.Acts.Z040000580_.«a19», "7", some 9⟩⟩,
  ⟨⟨KzLaw.Acts.Z040000580_.«a19», "5", some 7⟩, ⟨KzLaw.Acts.Z040000580_.«a19», "1", some 0⟩⟩]
theorem r0_ok : r0.all Ref.ok = true := by decide +kernel

end KzLaw.Refs.Z040000580_.R0
