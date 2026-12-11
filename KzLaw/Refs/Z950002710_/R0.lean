import KzLaw.Acts.Z950002710_.S0

namespace KzLaw.Refs.Z950002710_.R0
open KzLaw

noncomputable def r0 : List Ref := [
  ⟨⟨KzLaw.Acts.Z950002710_.«a27», "", none⟩, ⟨KzLaw.Acts.Z950002710_.«a12», "0/13-1", some 16⟩⟩,
  ⟨⟨KzLaw.Acts.Z950002710_.«a27», "", none⟩, ⟨KzLaw.Acts.Z950002710_.«a12», "0/13-2", some 17⟩⟩]
theorem r0_ok : r0.all Ref.ok = true := by decide +kernel

end KzLaw.Refs.Z950002710_.R0
