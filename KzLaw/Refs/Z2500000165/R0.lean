import KzLaw.Acts.K030000442_.S0
import KzLaw.Acts.Z2500000165.S0

namespace KzLaw.Refs.Z2500000165.R0
open KzLaw

noncomputable def r0 : List Ref := [
  ⟨⟨KzLaw.Acts.Z2500000165.«a9», "1/19", some 19⟩, ⟨KzLaw.Acts.Z2500000165.«a5», "3", some 2⟩⟩,
  ⟨⟨KzLaw.Acts.Z2500000165.«a9», "1/25", some 25⟩, ⟨KzLaw.Acts.K030000442_.«a18», "0/8-7", some 21⟩⟩]
theorem r0_ok : r0.all Ref.ok = true := by decide +kernel

end KzLaw.Refs.Z2500000165.R0
