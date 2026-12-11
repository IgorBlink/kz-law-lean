import KzLaw.Acts.Z920003600_.S0

namespace KzLaw.Refs.Z920003600_.R0
open KzLaw

noncomputable def r0 : List Ref := [
  ⟨⟨KzLaw.Acts.Z920003600_.«a2», "", none⟩, ⟨KzLaw.Acts.Z920003600_.«a10», "", none⟩⟩,
  ⟨⟨KzLaw.Acts.Z920003600_.«a12», "", none⟩, ⟨KzLaw.Acts.Z920003600_.«a5», "", none⟩⟩,
  ⟨⟨KzLaw.Acts.Z920003600_.«a12», "", none⟩, ⟨KzLaw.Acts.Z920003600_.«a6», "", none⟩⟩,
  ⟨⟨KzLaw.Acts.Z920003600_.«a12», "", none⟩, ⟨KzLaw.Acts.Z920003600_.«a7», "", none⟩⟩,
  ⟨⟨KzLaw.Acts.Z920003600_.«a12», "", none⟩, ⟨KzLaw.Acts.Z920003600_.«a8», "", none⟩⟩,
  ⟨⟨KzLaw.Acts.Z920003600_.«a12», "", none⟩, ⟨KzLaw.Acts.Z920003600_.«a9», "", none⟩⟩,
  ⟨⟨KzLaw.Acts.Z920003600_.«a13», "", none⟩, ⟨KzLaw.Acts.Z920003600_.«a5», "", none⟩⟩,
  ⟨⟨KzLaw.Acts.Z920003600_.«a13», "", none⟩, ⟨KzLaw.Acts.Z920003600_.«a6», "", none⟩⟩]
theorem r0_ok : r0.all Ref.ok = true := by decide +kernel

end KzLaw.Refs.Z920003600_.R0
