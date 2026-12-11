import KzLaw.Acts.Z1600000011.S0
import KzLaw.Acts.Z2300000193.S0
import KzLaw.Acts.Z950002155_.S0

namespace KzLaw.Refs.Z950002155_.R0
open KzLaw

noncomputable def r0 : List Ref := [
  ⟨⟨KzLaw.Acts.Z950002155_.«a8», "0/24-2", some 38⟩, ⟨KzLaw.Acts.Z2300000193.«a5», "0/1", some 0⟩⟩,
  ⟨⟨KzLaw.Acts.Z950002155_.«a8», "0/38-6", some 65⟩, ⟨KzLaw.Acts.Z2300000193.«a5», "0/1", some 0⟩⟩,
  ⟨⟨KzLaw.Acts.Z950002155_.«a15», "2/27-1", some 29⟩, ⟨KzLaw.Acts.Z2300000193.«a5», "0/1", some 0⟩⟩,
  ⟨⟨KzLaw.Acts.Z950002155_.«a15», "2/27-2", some 30⟩, ⟨KzLaw.Acts.Z2300000193.«a5», "0/1", some 0⟩⟩,
  ⟨⟨KzLaw.Acts.Z950002155_.«a51-3», "1/1", some 1⟩, ⟨KzLaw.Acts.Z950002155_.«a51-3», "5", some 16⟩⟩,
  ⟨⟨KzLaw.Acts.Z950002155_.«a51-4», "4", some 8⟩, ⟨KzLaw.Acts.Z1600000011.«a10», "1/2", some 2⟩⟩,
  ⟨⟨KzLaw.Acts.Z950002155_.«a51-4», "4", some 8⟩, ⟨KzLaw.Acts.Z1600000011.«a10», "1/3", some 3⟩⟩,
  ⟨⟨KzLaw.Acts.Z950002155_.«a51-5», "1", some 0⟩, ⟨KzLaw.Acts.Z1600000011.«a10», "1/2", some 2⟩⟩,
  ⟨⟨KzLaw.Acts.Z950002155_.«a51-5», "1", some 0⟩, ⟨KzLaw.Acts.Z1600000011.«a10», "1/3", some 3⟩⟩,
  ⟨⟨KzLaw.Acts.Z950002155_.«a51-5», "1", some 0⟩, ⟨KzLaw.Acts.Z1600000011.«a10», "1/5", some 5⟩⟩]
theorem r0_ok : r0.all Ref.ok = true := by decide +kernel

end KzLaw.Refs.Z950002155_.R0
