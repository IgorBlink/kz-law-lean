import KzLaw.Acts.Z010000143_.S0

namespace KzLaw.Refs.Z010000143_.R0
open KzLaw

noncomputable def r0 : List Ref := [
  ⟨⟨KzLaw.Acts.Z010000143_.«a6-1», "1/17-5", some 23⟩, ⟨KzLaw.Acts.Z010000143_.«a28», "2", some 1⟩⟩,
  ⟨⟨KzLaw.Acts.Z010000143_.«a14», "0/3", some 2⟩, ⟨KzLaw.Acts.Z010000143_.«a31», "", none⟩⟩,
  ⟨⟨KzLaw.Acts.Z010000143_.«a25», "1/3", some 3⟩, ⟨KzLaw.Acts.Z010000143_.«a28», "", none⟩⟩]
theorem r0_ok : r0.all Ref.ok = true := by decide +kernel

end KzLaw.Refs.Z010000143_.R0
