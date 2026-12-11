import KzLaw.Acts.Z950002733_.S0

namespace KzLaw.Refs.Z950002733_.R0
open KzLaw

noncomputable def r0 : List Ref := [
  ⟨⟨KzLaw.Acts.Z950002733_.«a20», "4", some 3⟩, ⟨KzLaw.Acts.Z950002733_.«a21», "", none⟩⟩,
  ⟨⟨KzLaw.Acts.Z950002733_.«a20», "4", some 3⟩, ⟨KzLaw.Acts.Z950002733_.«a22», "", none⟩⟩,
  ⟨⟨KzLaw.Acts.Z950002733_.«a27», "2", some 1⟩, ⟨KzLaw.Acts.Z950002733_.«a27», "1", some 0⟩⟩]
theorem r0_ok : r0.all Ref.ok = true := by decide +kernel

end KzLaw.Refs.Z950002733_.R0
