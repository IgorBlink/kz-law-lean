import KzLaw.Acts.K1400000226.S0
import KzLaw.Acts.Z000000134_.S0

namespace KzLaw.Refs.Z000000134_.R0
open KzLaw

noncomputable def r0 : List Ref := [
  ⟨⟨KzLaw.Acts.Z000000134_.«a10», "0/1", some 0⟩, ⟨KzLaw.Acts.Z000000134_.«a1», "0/1", some 0⟩⟩,
  ⟨⟨KzLaw.Acts.Z000000134_.«a10», "0/2", some 1⟩, ⟨KzLaw.Acts.Z000000134_.«a1», "0/2", some 1⟩⟩,
  ⟨⟨KzLaw.Acts.Z000000134_.«a10», "0/3", some 2⟩, ⟨KzLaw.Acts.Z000000134_.«a1», "0/3", some 2⟩⟩,
  ⟨⟨KzLaw.Acts.Z000000134_.«a10», "0/4", some 3⟩, ⟨KzLaw.Acts.Z000000134_.«a1», "0/4", some 3⟩⟩,
  ⟨⟨KzLaw.Acts.Z000000134_.«a10», "0/5", some 4⟩, ⟨KzLaw.Acts.Z000000134_.«a1», "0/5", some 4⟩⟩,
  ⟨⟨KzLaw.Acts.Z000000134_.«a11», "0/1", some 0⟩, ⟨KzLaw.Acts.K1400000226.«a63», "", none⟩⟩,
  ⟨⟨KzLaw.Acts.Z000000134_.«a11», "0/2", some 1⟩, ⟨KzLaw.Acts.K1400000226.«a72», "", none⟩⟩,
  ⟨⟨KzLaw.Acts.Z000000134_.«a20», "", none⟩, ⟨KzLaw.Acts.K1400000226.«a63», "", none⟩⟩,
  ⟨⟨KzLaw.Acts.Z000000134_.«a23», "", none⟩, ⟨KzLaw.Acts.Z000000134_.«a20», "", none⟩⟩,
  ⟨⟨KzLaw.Acts.Z000000134_.«a23», "", none⟩, ⟨KzLaw.Acts.Z000000134_.«a24», "", none⟩⟩]
theorem r0_ok : r0.all Ref.ok = true := by decide +kernel

end KzLaw.Refs.Z000000134_.R0
