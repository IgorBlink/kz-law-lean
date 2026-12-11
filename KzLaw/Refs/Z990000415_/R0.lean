import KzLaw.Acts.K1400000226.S0
import KzLaw.Acts.Z990000415_.S0

namespace KzLaw.Refs.Z990000415_.R0
open KzLaw

noncomputable def r0 : List Ref := [
  ⟨⟨KzLaw.Acts.Z990000415_.«a17», "0/1", some 0⟩, ⟨KzLaw.Acts.Z990000415_.«a1», "0/1", some 0⟩⟩,
  ⟨⟨KzLaw.Acts.Z990000415_.«a17», "0/2", some 1⟩, ⟨KzLaw.Acts.Z990000415_.«a1», "0/2", some 1⟩⟩,
  ⟨⟨KzLaw.Acts.Z990000415_.«a17», "0/3", some 2⟩, ⟨KzLaw.Acts.Z990000415_.«a1», "0/4", some 3⟩⟩,
  ⟨⟨KzLaw.Acts.Z990000415_.«a17», "0/4", some 3⟩, ⟨KzLaw.Acts.Z990000415_.«a1», "0/6", some 5⟩⟩,
  ⟨⟨KzLaw.Acts.Z990000415_.«a17», "0/5", some 4⟩, ⟨KzLaw.Acts.Z990000415_.«a1», "0/7", some 6⟩⟩,
  ⟨⟨KzLaw.Acts.Z990000415_.«a17», "0/6", some 5⟩, ⟨KzLaw.Acts.Z990000415_.«a1», "0/8", some 7⟩⟩,
  ⟨⟨KzLaw.Acts.Z990000415_.«a17», "0/7", some 6⟩, ⟨KzLaw.Acts.Z990000415_.«a1», "0/9", some 8⟩⟩,
  ⟨⟨KzLaw.Acts.Z990000415_.«a17», "0/9", some 8⟩, ⟨KzLaw.Acts.Z990000415_.«a2», "", none⟩⟩,
  ⟨⟨KzLaw.Acts.Z990000415_.«a17», "", none⟩, ⟨KzLaw.Acts.K1400000226.«a63», "", none⟩⟩,
  ⟨⟨KzLaw.Acts.Z990000415_.«a18», "0/1", some 0⟩, ⟨KzLaw.Acts.K1400000226.«a63», "", none⟩⟩,
  ⟨⟨KzLaw.Acts.Z990000415_.«a18», "0/2", some 1⟩, ⟨KzLaw.Acts.K1400000226.«a72», "", none⟩⟩,
  ⟨⟨KzLaw.Acts.Z990000415_.«a20», "0/1", some 0⟩, ⟨KzLaw.Acts.Z990000415_.«a3», "", none⟩⟩,
  ⟨⟨KzLaw.Acts.Z990000415_.«a20», "0/1", some 0⟩, ⟨KzLaw.Acts.Z990000415_.«a4», "", none⟩⟩,
  ⟨⟨KzLaw.Acts.Z990000415_.«a20», "0/2", some 1⟩, ⟨KzLaw.Acts.Z990000415_.«a7», "", none⟩⟩,
  ⟨⟨KzLaw.Acts.Z990000415_.«a21», "", none⟩, ⟨KzLaw.Acts.K1400000226.«a63», "", none⟩⟩]
theorem r0_ok : r0.all Ref.ok = true := by decide +kernel

end KzLaw.Refs.Z990000415_.R0
