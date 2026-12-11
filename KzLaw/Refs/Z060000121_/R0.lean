import KzLaw.Acts.Z060000121_.S0

namespace KzLaw.Refs.Z060000121_.R0
open KzLaw

noncomputable def r0 : List Ref := [
  ⟨⟨KzLaw.Acts.Z060000121_.«a5», "", none⟩, ⟨KzLaw.Acts.Z060000121_.«a10», "", none⟩⟩]
theorem r0_ok : r0.all Ref.ok = true := by decide +kernel

end KzLaw.Refs.Z060000121_.R0
