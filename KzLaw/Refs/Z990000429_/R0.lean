import KzLaw.Acts.Z990000429_.S0

namespace KzLaw.Refs.Z990000429_.R0
open KzLaw

noncomputable def r0 : List Ref := [
  ⟨⟨KzLaw.Acts.Z990000429_.«a9», "3/3", some 10⟩, ⟨KzLaw.Acts.Z990000429_.«a1», "0/3", some 2⟩⟩,
  ⟨⟨KzLaw.Acts.Z990000429_.«a9», "3/3", some 10⟩, ⟨KzLaw.Acts.Z990000429_.«a1», "0/4", some 3⟩⟩,
  ⟨⟨KzLaw.Acts.Z990000429_.«a10», "5", some 6⟩, ⟨KzLaw.Acts.Z990000429_.«a9», "2", some 3⟩⟩,
  ⟨⟨KzLaw.Acts.Z990000429_.«a12», "2", some 4⟩, ⟨KzLaw.Acts.Z990000429_.«a12», "1/1", some 1⟩⟩,
  ⟨⟨KzLaw.Acts.Z990000429_.«a12», "2", some 4⟩, ⟨KzLaw.Acts.Z990000429_.«a12», "1/2", some 2⟩⟩]
theorem r0_ok : r0.all Ref.ok = true := by decide +kernel

end KzLaw.Refs.Z990000429_.R0
