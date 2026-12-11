import KzLaw.Acts.Z010000245_.S0

namespace KzLaw.Refs.Z010000245_.R0
open KzLaw

noncomputable def r0 : List Ref := [
  ⟨⟨KzLaw.Acts.Z010000245_.«a3», "4", some 8⟩, ⟨KzLaw.Acts.Z010000245_.«a3», "2", some 1⟩⟩,
  ⟨⟨KzLaw.Acts.Z010000245_.«a5-2», "2", some 4⟩, ⟨KzLaw.Acts.Z010000245_.«a5-2», "1/2", some 2⟩⟩,
  ⟨⟨KzLaw.Acts.Z010000245_.«a5-3», "3", some 2⟩, ⟨KzLaw.Acts.Z010000245_.«a5-3», "2", some 1⟩⟩,
  ⟨⟨KzLaw.Acts.Z010000245_.«a20», "2/4", some 5⟩, ⟨KzLaw.Acts.Z010000245_.«a5-2», "", none⟩⟩]
theorem r0_ok : r0.all Ref.ok = true := by decide +kernel

end KzLaw.Refs.Z010000245_.R0
