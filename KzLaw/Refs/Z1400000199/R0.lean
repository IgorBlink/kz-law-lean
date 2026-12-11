import KzLaw.Acts.Z1400000199.S0
import KzLaw.Acts.Z950002483_.S0

namespace KzLaw.Refs.Z1400000199.R0
open KzLaw

noncomputable def r0 : List Ref := [
  ⟨⟨KzLaw.Acts.Z1400000199.«a6», "1/28", some 28⟩, ⟨KzLaw.Acts.Z950002483_.«a1-3», "", none⟩⟩,
  ⟨⟨KzLaw.Acts.Z1400000199.«a21», "", none⟩, ⟨KzLaw.Acts.Z1400000199.«a21», "2", some 1⟩⟩]
theorem r0_ok : r0.all Ref.ok = true := by decide +kernel

end KzLaw.Refs.Z1400000199.R0
