import KzLaw.Acts.K030000442_.S0
import KzLaw.Acts.Z980000258_.S0

namespace KzLaw.Refs.Z980000258_.R0
open KzLaw

noncomputable def r0 : List Ref := [
  ⟨⟨KzLaw.Acts.Z980000258_.«a4», "0/9-37", some 60⟩, ⟨KzLaw.Acts.K030000442_.«a16», "2/4-1", some 37⟩⟩]
theorem r0_ok : r0.all Ref.ok = true := by decide +kernel

end KzLaw.Refs.Z980000258_.R0
