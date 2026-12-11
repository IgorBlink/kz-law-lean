import KzLaw.Acts.Z980000339_.S0

namespace KzLaw.Refs.Z980000339_.R0
open KzLaw

noncomputable def r0 : List Ref := [
  ⟨⟨KzLaw.Acts.Z980000339_.«a15», "1", some 0⟩, ⟨KzLaw.Acts.Z980000339_.«a5», "0/1", some 0⟩⟩,
  ⟨⟨KzLaw.Acts.Z980000339_.«a19», "3", some 6⟩, ⟨KzLaw.Acts.Z980000339_.«a19», "2", some 5⟩⟩,
  ⟨⟨KzLaw.Acts.Z980000339_.«a19», "5", some 22⟩, ⟨KzLaw.Acts.Z980000339_.«a19», "1", some 0⟩⟩,
  ⟨⟨KzLaw.Acts.Z980000339_.«a19», "5", some 22⟩, ⟨KzLaw.Acts.Z980000339_.«a19», "4", some 7⟩⟩,
  ⟨⟨KzLaw.Acts.Z980000339_.«a22», "6", some 18⟩, ⟨KzLaw.Acts.Z980000339_.«a12», "", none⟩⟩,
  ⟨⟨KzLaw.Acts.Z980000339_.«a23», "4", some 3⟩, ⟨KzLaw.Acts.Z980000339_.«a12», "", none⟩⟩,
  ⟨⟨KzLaw.Acts.Z980000339_.«a30», "1", some 0⟩, ⟨KzLaw.Acts.Z980000339_.«a30-1», "", none⟩⟩,
  ⟨⟨KzLaw.Acts.Z980000339_.«a30», "2/1", some 5⟩, ⟨KzLaw.Acts.Z980000339_.«a30-1», "2", some 1⟩⟩,
  ⟨⟨KzLaw.Acts.Z980000339_.«a30», "2/2", some 7⟩, ⟨KzLaw.Acts.Z980000339_.«a7», "", none⟩⟩,
  ⟨⟨KzLaw.Acts.Z980000339_.«a30», "6", some 18⟩, ⟨KzLaw.Acts.Z980000339_.«a30-1», "2", some 1⟩⟩,
  ⟨⟨KzLaw.Acts.Z980000339_.«a30», "6", some 18⟩, ⟨KzLaw.Acts.Z980000339_.«a30-1», "", none⟩⟩,
  ⟨⟨KzLaw.Acts.Z980000339_.«a30-1», "2/10", some 13⟩, ⟨KzLaw.Acts.Z980000339_.«a30», "6", some 18⟩⟩,
  ⟨⟨KzLaw.Acts.Z980000339_.«a30-1», "2/10", some 13⟩, ⟨KzLaw.Acts.Z980000339_.«a30», "7", some 22⟩⟩]
theorem r0_ok : r0.all Ref.ok = true := by decide +kernel

end KzLaw.Refs.Z980000339_.R0
