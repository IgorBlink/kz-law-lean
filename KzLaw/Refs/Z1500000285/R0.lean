import KzLaw.Acts.Z1500000285.S0
import KzLaw.Acts.Z1600000042.S0

namespace KzLaw.Refs.Z1500000285.R0
open KzLaw

noncomputable def r0 : List Ref := [
  ⟨⟨KzLaw.Acts.Z1500000285.«a29», "3", some 2⟩, ⟨KzLaw.Acts.Z1600000042.«a17», "", none⟩⟩]
theorem r0_ok : r0.all Ref.ok = true := by decide +kernel

end KzLaw.Refs.Z1500000285.R0
