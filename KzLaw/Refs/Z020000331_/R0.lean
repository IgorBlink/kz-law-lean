import KzLaw.Acts.Z020000331_.S0

namespace KzLaw.Refs.Z020000331_.R0
open KzLaw

noncomputable def r0 : List Ref := [
  ⟨⟨KzLaw.Acts.Z020000331_.«a20», "3/2", some 12⟩, ⟨KzLaw.Acts.Z020000331_.«a20», "1/2", some 2⟩⟩,
  ⟨⟨KzLaw.Acts.Z020000331_.«a20», "3/2", some 12⟩, ⟨KzLaw.Acts.Z020000331_.«a20», "1/3", some 3⟩⟩,
  ⟨⟨KzLaw.Acts.Z020000331_.«a20», "3/2", some 12⟩, ⟨KzLaw.Acts.Z020000331_.«a20», "1/4", some 4⟩⟩,
  ⟨⟨KzLaw.Acts.Z020000331_.«a20», "3/2", some 12⟩, ⟨KzLaw.Acts.Z020000331_.«a20», "1/8", some 8⟩⟩]
theorem r0_ok : r0.all Ref.ok = true := by decide +kernel

end KzLaw.Refs.Z020000331_.R0
