import KzLaw.Acts.Z950002688_.S0

namespace KzLaw.Refs.Z950002688_.R0
open KzLaw

noncomputable def r0 : List Ref := [
  ⟨⟨KzLaw.Acts.Z950002688_.«a4», "4", some 3⟩, ⟨KzLaw.Acts.Z950002688_.«a5», "", none⟩⟩,
  ⟨⟨KzLaw.Acts.Z950002688_.«a4», "4", some 3⟩, ⟨KzLaw.Acts.Z950002688_.«a6», "", none⟩⟩]
theorem r0_ok : r0.all Ref.ok = true := by decide +kernel

end KzLaw.Refs.Z950002688_.R0
