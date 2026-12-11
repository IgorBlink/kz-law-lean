import KzLaw.Acts.Z980000304_.S0

namespace KzLaw.Refs.Z980000304_.R0
open KzLaw

noncomputable def r0 : List Ref := [
  ⟨⟨KzLaw.Acts.Z980000304_.«a4», "2", some 1⟩, ⟨KzLaw.Acts.Z980000304_.«a5», "2", some 3⟩⟩,
  ⟨⟨KzLaw.Acts.Z980000304_.«a13-2», "2/8", some 9⟩, ⟨KzLaw.Acts.Z980000304_.«a13-2», "2/1", some 2⟩⟩,
  ⟨⟨KzLaw.Acts.Z980000304_.«a19», "4", some 7⟩, ⟨KzLaw.Acts.Z980000304_.«a19», "3/3", some 5⟩⟩,
  ⟨⟨KzLaw.Acts.Z980000304_.«a19», "4", some 7⟩, ⟨KzLaw.Acts.Z980000304_.«a19», "3/1", some 3⟩⟩,
  ⟨⟨KzLaw.Acts.Z980000304_.«a19», "4", some 7⟩, ⟨KzLaw.Acts.Z980000304_.«a19», "3/2", some 4⟩⟩,
  ⟨⟨KzLaw.Acts.Z980000304_.«a19», "4", some 7⟩, ⟨KzLaw.Acts.Z980000304_.«a19», "3/4", some 6⟩⟩,
  ⟨⟨KzLaw.Acts.Z980000304_.«a21», "1/3", some 5⟩, ⟨KzLaw.Acts.Z980000304_.«a24», "", none⟩⟩,
  ⟨⟨KzLaw.Acts.Z980000304_.«a24», "", none⟩, ⟨KzLaw.Acts.Z980000304_.«a3», "2", some 1⟩⟩]
theorem r0_ok : r0.all Ref.ok = true := by decide +kernel

end KzLaw.Refs.Z980000304_.R0
