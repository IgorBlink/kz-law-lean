import KzLaw.Acts.Z090000155_.S0

namespace KzLaw.Refs.Z090000155_.R0
open KzLaw

noncomputable def r0 : List Ref := [
  ⟨⟨KzLaw.Acts.Z090000155_.«a15», "2", some 1⟩, ⟨KzLaw.Acts.Z090000155_.«a15», "1", some 0⟩⟩,
  ⟨⟨KzLaw.Acts.Z090000155_.«a15», "3", some 2⟩, ⟨KzLaw.Acts.Z090000155_.«a15», "5/2", some 6⟩⟩,
  ⟨⟨KzLaw.Acts.Z090000155_.«a15», "3", some 2⟩, ⟨KzLaw.Acts.Z090000155_.«a15», "5/3", some 7⟩⟩,
  ⟨⟨KzLaw.Acts.Z090000155_.«a18-1», "4", some 6⟩, ⟨KzLaw.Acts.Z090000155_.«a18-1», "3", some 5⟩⟩,
  ⟨⟨KzLaw.Acts.Z090000155_.«a24», "1", some 0⟩, ⟨KzLaw.Acts.Z090000155_.«a24», "2", some 1⟩⟩,
  ⟨⟨KzLaw.Acts.Z090000155_.«a24», "1", some 0⟩, ⟨KzLaw.Acts.Z090000155_.«a24», "3", some 2⟩⟩,
  ⟨⟨KzLaw.Acts.Z090000155_.«a30», "2", some 1⟩, ⟨KzLaw.Acts.Z090000155_.«a30», "1", some 0⟩⟩]
theorem r0_ok : r0.all Ref.ok = true := by decide +kernel

end KzLaw.Refs.Z090000155_.R0
