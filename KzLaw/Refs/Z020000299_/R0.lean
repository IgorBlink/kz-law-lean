import KzLaw.Acts.Z020000299_.S0

namespace KzLaw.Refs.Z020000299_.R0
open KzLaw

noncomputable def r0 : List Ref := [
  ⟨⟨KzLaw.Acts.Z020000299_.«a9», "4", some 3⟩, ⟨KzLaw.Acts.Z020000299_.«a22», "", none⟩⟩,
  ⟨⟨KzLaw.Acts.Z020000299_.«a10», "", none⟩, ⟨KzLaw.Acts.Z020000299_.«a10», "0/9", some 8⟩⟩,
  ⟨⟨KzLaw.Acts.Z020000299_.«a10», "", none⟩, ⟨KzLaw.Acts.Z020000299_.«a10», "0/10", some 9⟩⟩,
  ⟨⟨KzLaw.Acts.Z020000299_.«a10», "", none⟩, ⟨KzLaw.Acts.Z020000299_.«a10», "0/11", some 10⟩⟩,
  ⟨⟨KzLaw.Acts.Z020000299_.«a11», "3", some 2⟩, ⟨KzLaw.Acts.Z020000299_.«a13», "", none⟩⟩,
  ⟨⟨KzLaw.Acts.Z020000299_.«a15», "7", some 12⟩, ⟨KzLaw.Acts.Z020000299_.«a15», "3", some 4⟩⟩,
  ⟨⟨KzLaw.Acts.Z020000299_.«a15», "7/1", some 13⟩, ⟨KzLaw.Acts.Z020000299_.«a15-2», "", none⟩⟩,
  ⟨⟨KzLaw.Acts.Z020000299_.«a15-2», "2", some 1⟩, ⟨KzLaw.Acts.Z020000299_.«a15», "4", some 5⟩⟩,
  ⟨⟨KzLaw.Acts.Z020000299_.«a25», "14", some 16⟩, ⟨KzLaw.Acts.Z020000299_.«a25», "9", some 8⟩⟩,
  ⟨⟨KzLaw.Acts.Z020000299_.«a25», "14", some 16⟩, ⟨KzLaw.Acts.Z020000299_.«a25», "12", some 11⟩⟩,
  ⟨⟨KzLaw.Acts.Z020000299_.«a25», "14", some 16⟩, ⟨KzLaw.Acts.Z020000299_.«a25», "13", some 15⟩⟩]
theorem r0_ok : r0.all Ref.ok = true := by decide +kernel

end KzLaw.Refs.Z020000299_.R0
