import KzLaw.Acts.Z930002200_.S0

namespace KzLaw.Refs.Z930002200_.R0
open KzLaw

noncomputable def r0 : List Ref := [
  ⟨⟨KzLaw.Acts.Z930002200_.«a10», "", none⟩, ⟨KzLaw.Acts.Z930002200_.«a13», "", none⟩⟩,
  ⟨⟨KzLaw.Acts.Z930002200_.«a13», "", none⟩, ⟨KzLaw.Acts.Z930002200_.«a3», "", none⟩⟩,
  ⟨⟨KzLaw.Acts.Z930002200_.«a13», "", none⟩, ⟨KzLaw.Acts.Z930002200_.«a4», "", none⟩⟩]
theorem r0_ok : r0.all Ref.ok = true := by decide +kernel

end KzLaw.Refs.Z930002200_.R0
