import KzLaw.Acts.Z970000151_.S0

namespace KzLaw.Refs.Z970000151_.R0
open KzLaw

noncomputable def r0 : List Ref := [
  ⟨⟨KzLaw.Acts.Z970000151_.«a25-6», "4/1", some 16⟩, ⟨KzLaw.Acts.Z970000151_.«a25-6», "8", some 40⟩⟩,
  ⟨⟨KzLaw.Acts.Z970000151_.«a25-6», "5", some 20⟩, ⟨KzLaw.Acts.Z970000151_.«a25-6», "8", some 40⟩⟩,
  ⟨⟨KzLaw.Acts.Z970000151_.«a25-6», "16", some 65⟩, ⟨KzLaw.Acts.Z970000151_.«a25-6», "3/2", some 13⟩⟩]
theorem r0_ok : r0.all Ref.ok = true := by decide +kernel

end KzLaw.Refs.Z970000151_.R0
