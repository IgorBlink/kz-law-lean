import KzLaw.Acts.Z970000097_.S0

namespace KzLaw.Refs.Z970000097_.R0
open KzLaw

noncomputable def r0 : List Ref := [
  ⟨⟨KzLaw.Acts.Z970000097_.«a42», "", none⟩, ⟨KzLaw.Acts.Z970000097_.«a94», "", none⟩⟩,
  ⟨⟨KzLaw.Acts.Z970000097_.«a94», "", none⟩, ⟨KzLaw.Acts.Z970000097_.«a1», "", none⟩⟩,
  ⟨⟨KzLaw.Acts.Z970000097_.«a94», "", none⟩, ⟨KzLaw.Acts.Z970000097_.«a74», "", none⟩⟩]
theorem r0_ok : r0.all Ref.ok = true := by decide +kernel

end KzLaw.Refs.Z970000097_.R0
