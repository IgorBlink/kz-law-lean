import KzLaw.Acts.Z940005000_.S0

namespace KzLaw.Refs.Z940005000_.R0
open KzLaw

noncomputable def r0 : List Ref := [
  ⟨⟨KzLaw.Acts.Z940005000_.«a11», "", none⟩, ⟨KzLaw.Acts.Z940005000_.«a1», "", none⟩⟩,
  ⟨⟨KzLaw.Acts.Z940005000_.«a13», "", none⟩, ⟨KzLaw.Acts.Z940005000_.«a12», "", none⟩⟩]
theorem r0_ok : r0.all Ref.ok = true := by decide +kernel

end KzLaw.Refs.Z940005000_.R0
