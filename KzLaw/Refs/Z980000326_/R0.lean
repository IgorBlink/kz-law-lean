import KzLaw.Acts.Z980000326_.S0

namespace KzLaw.Refs.Z980000326_.R0
open KzLaw

noncomputable def r0 : List Ref := [
  ⟨⟨KzLaw.Acts.Z980000326_.«a1», "0/1", some 0⟩, ⟨KzLaw.Acts.Z980000326_.«a22», "1", some 0⟩⟩,
  ⟨⟨KzLaw.Acts.Z980000326_.«a7», "6", some 9⟩, ⟨KzLaw.Acts.Z980000326_.«a13», "3", some 2⟩⟩,
  ⟨⟨KzLaw.Acts.Z980000326_.«a10», "2", some 1⟩, ⟨KzLaw.Acts.Z980000326_.«a16», "", none⟩⟩,
  ⟨⟨KzLaw.Acts.Z980000326_.«a15», "4", some 3⟩, ⟨KzLaw.Acts.Z980000326_.«a16», "", none⟩⟩,
  ⟨⟨KzLaw.Acts.Z980000326_.«a17», "1/6", some 6⟩, ⟨KzLaw.Acts.Z980000326_.«a15-1», "1", some 0⟩⟩]
theorem r0_ok : r0.all Ref.ok = true := by decide +kernel

end KzLaw.Refs.Z980000326_.R0
