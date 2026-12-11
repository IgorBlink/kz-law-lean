import KzLaw.Acts.Z070000302_.S0

namespace KzLaw.Refs.Z070000302_.R0
open KzLaw

noncomputable def r0 : List Ref := [
  ⟨⟨KzLaw.Acts.Z070000302_.«a1», "0/3", some 2⟩, ⟨KzLaw.Acts.Z070000302_.«a5», "4", some 7⟩⟩,
  ⟨⟨KzLaw.Acts.Z070000302_.«a14», "3/2", some 9⟩, ⟨KzLaw.Acts.Z070000302_.«a5», "4", some 7⟩⟩,
  ⟨⟨KzLaw.Acts.Z070000302_.«a20», "2", some 1⟩, ⟨KzLaw.Acts.Z070000302_.«a20», "1", some 0⟩⟩]
theorem r0_ok : r0.all Ref.ok = true := by decide +kernel

end KzLaw.Refs.Z070000302_.R0
