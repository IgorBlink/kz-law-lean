import KzLaw.Acts.Z980000254_.S0

namespace KzLaw.Refs.Z980000254_.R0
open KzLaw

noncomputable def r0 : List Ref := [
  ⟨⟨KzLaw.Acts.Z980000254_.«a6», "1", some 0⟩, ⟨KzLaw.Acts.Z980000254_.«a8», "", none⟩⟩,
  ⟨⟨KzLaw.Acts.Z980000254_.«a9», "3", some 11⟩, ⟨KzLaw.Acts.Z980000254_.«a9», "2", some 1⟩⟩,
  ⟨⟨KzLaw.Acts.Z980000254_.«a10», "2", some 5⟩, ⟨KzLaw.Acts.Z980000254_.«a6», "", none⟩⟩,
  ⟨⟨KzLaw.Acts.Z980000254_.«a10», "2", some 5⟩, ⟨KzLaw.Acts.Z980000254_.«a9-3», "", none⟩⟩,
  ⟨⟨KzLaw.Acts.Z980000254_.«a10», "2", some 5⟩, ⟨KzLaw.Acts.Z980000254_.«a9-4», "", none⟩⟩,
  ⟨⟨KzLaw.Acts.Z980000254_.«a10», "4", some 8⟩, ⟨KzLaw.Acts.Z980000254_.«a3», "", none⟩⟩,
  ⟨⟨KzLaw.Acts.Z980000254_.«a11», "1/2", some 2⟩, ⟨KzLaw.Acts.Z980000254_.«a9», "", none⟩⟩,
  ⟨⟨KzLaw.Acts.Z980000254_.«a11», "2", some 5⟩, ⟨KzLaw.Acts.Z980000254_.«a9-3», "", none⟩⟩,
  ⟨⟨KzLaw.Acts.Z980000254_.«a11», "2", some 5⟩, ⟨KzLaw.Acts.Z980000254_.«a9-4», "", none⟩⟩,
  ⟨⟨KzLaw.Acts.Z980000254_.«a17», "2", some 2⟩, ⟨KzLaw.Acts.Z980000254_.«a17», "1", some 0⟩⟩,
  ⟨⟨KzLaw.Acts.Z980000254_.«a17», "3", some 7⟩, ⟨KzLaw.Acts.Z980000254_.«a17», "2", some 2⟩⟩,
  ⟨⟨KzLaw.Acts.Z980000254_.«a18», "2", some 1⟩, ⟨KzLaw.Acts.Z980000254_.«a3», "", none⟩⟩,
  ⟨⟨KzLaw.Acts.Z980000254_.«a22», "", none⟩, ⟨KzLaw.Acts.Z980000254_.«a23», "", none⟩⟩]
theorem r0_ok : r0.all Ref.ok = true := by decide +kernel

end KzLaw.Refs.Z980000254_.R0
