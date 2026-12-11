import KzLaw.Acts.K1400000226.S0
import KzLaw.Acts.Z000000072_.S0

namespace KzLaw.Refs.Z000000072_.R0
open KzLaw

noncomputable def r0 : List Ref := [
  ⟨⟨KzLaw.Acts.Z000000072_.«a1», "3", some 2⟩, ⟨KzLaw.Acts.Z000000072_.«a2», "", none⟩⟩,
  ⟨⟨KzLaw.Acts.Z000000072_.«a8», "", none⟩, ⟨KzLaw.Acts.K1400000226.«a115», "", none⟩⟩,
  ⟨⟨KzLaw.Acts.Z000000072_.«a15», "", none⟩, ⟨KzLaw.Acts.Z000000072_.«a3», "0/1", some 0⟩⟩,
  ⟨⟨KzLaw.Acts.Z000000072_.«a15», "", none⟩, ⟨KzLaw.Acts.Z000000072_.«a3», "0/3", some 2⟩⟩,
  ⟨⟨KzLaw.Acts.Z000000072_.«a15», "", none⟩, ⟨KzLaw.Acts.Z000000072_.«a3», "0/4", some 3⟩⟩,
  ⟨⟨KzLaw.Acts.Z000000072_.«a15», "", none⟩, ⟨KzLaw.Acts.Z000000072_.«a3», "0/5", some 4⟩⟩,
  ⟨⟨KzLaw.Acts.Z000000072_.«a15», "", none⟩, ⟨KzLaw.Acts.Z000000072_.«a3», "0/6", some 5⟩⟩,
  ⟨⟨KzLaw.Acts.Z000000072_.«a21», "", none⟩, ⟨KzLaw.Acts.Z000000072_.«a7», "", none⟩⟩,
  ⟨⟨KzLaw.Acts.Z000000072_.«a21-1», "1", some 0⟩, ⟨KzLaw.Acts.Z000000072_.«a7», "", none⟩⟩,
  ⟨⟨KzLaw.Acts.Z000000072_.«a21-2», "", none⟩, ⟨KzLaw.Acts.Z000000072_.«a7», "2", some 9⟩⟩,
  ⟨⟨KzLaw.Acts.Z000000072_.«a23», "6", some 5⟩, ⟨KzLaw.Acts.Z000000072_.«a7», "2", some 9⟩⟩,
  ⟨⟨KzLaw.Acts.Z000000072_.«a25», "0/2", some 1⟩, ⟨KzLaw.Acts.Z000000072_.«a7», "", none⟩⟩,
  ⟨⟨KzLaw.Acts.Z000000072_.«a27», "1", some 0⟩, ⟨KzLaw.Acts.Z000000072_.«a23», "6", some 5⟩⟩,
  ⟨⟨KzLaw.Acts.Z000000072_.«a27», "5", some 4⟩, ⟨KzLaw.Acts.Z000000072_.«a23», "", none⟩⟩]
theorem r0_ok : r0.all Ref.ok = true := by decide +kernel

end KzLaw.Refs.Z000000072_.R0
