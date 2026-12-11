import KzLaw.Acts.K1500000375.S0
import KzLaw.Acts.Z990000344_.S0

namespace KzLaw.Refs.Z990000344_.R0
open KzLaw

noncomputable def r0 : List Ref := [
  ⟨⟨KzLaw.Acts.Z990000344_.«a7», "1", some 0⟩, ⟨KzLaw.Acts.K1500000375.«a143», "", none⟩⟩,
  ⟨⟨KzLaw.Acts.Z990000344_.«a10», "1", some 0⟩, ⟨KzLaw.Acts.Z990000344_.«a7», "1/23", some 34⟩⟩,
  ⟨⟨KzLaw.Acts.Z990000344_.«a10», "1", some 0⟩, ⟨KzLaw.Acts.Z990000344_.«a7», "1/24", some 35⟩⟩,
  ⟨⟨KzLaw.Acts.Z990000344_.«a10», "1", some 0⟩, ⟨KzLaw.Acts.Z990000344_.«a7», "1/26", some 37⟩⟩,
  ⟨⟨KzLaw.Acts.Z990000344_.«a10-1», "2/1", some 2⟩, ⟨KzLaw.Acts.K1500000375.«a129», "9/2", some 37⟩⟩,
  ⟨⟨KzLaw.Acts.Z990000344_.«a10-1», "5", some 6⟩, ⟨KzLaw.Acts.Z990000344_.«a7-4», "1/5-1", some 6⟩⟩,
  ⟨⟨KzLaw.Acts.Z990000344_.«a10-1», "5", some 6⟩, ⟨KzLaw.Acts.K1500000375.«a153», "", none⟩⟩,
  ⟨⟨KzLaw.Acts.Z990000344_.«a10-1», "6", some 7⟩, ⟨KzLaw.Acts.K1500000375.«a129», "9/2", some 37⟩⟩,
  ⟨⟨KzLaw.Acts.Z990000344_.«a10-1», "11", some 12⟩, ⟨KzLaw.Acts.Z990000344_.«a10-1», "12", some 13⟩⟩,
  ⟨⟨KzLaw.Acts.Z990000344_.«a10-1», "13", some 14⟩, ⟨KzLaw.Acts.K1500000375.«a144», "5/2-1", some 7⟩⟩,
  ⟨⟨KzLaw.Acts.Z990000344_.«a18», "1/1", some 1⟩, ⟨KzLaw.Acts.Z990000344_.«a7», "1/8-1", some 16⟩⟩,
  ⟨⟨KzLaw.Acts.Z990000344_.«a18», "2/1", some 5⟩, ⟨KzLaw.Acts.Z990000344_.«a18», "1/1", some 1⟩⟩,
  ⟨⟨KzLaw.Acts.Z990000344_.«a18», "3", some 8⟩, ⟨KzLaw.Acts.Z990000344_.«a18», "1/3", some 3⟩⟩]
theorem r0_ok : r0.all Ref.ok = true := by decide +kernel

end KzLaw.Refs.Z990000344_.R0
