import KzLaw.Acts.Z050000066_.S0

namespace KzLaw.Refs.Z050000066_.R0
open KzLaw

noncomputable def r0 : List Ref := [
  ⟨⟨KzLaw.Acts.Z050000066_.«a6», "2/3-1", some 79⟩, ⟨KzLaw.Acts.Z050000066_.«a18», "8", some 14⟩⟩,
  ⟨⟨KzLaw.Acts.Z050000066_.«a9», "3", some 18⟩, ⟨KzLaw.Acts.Z050000066_.«a9», "2", some 1⟩⟩,
  ⟨⟨KzLaw.Acts.Z050000066_.«a10», "2", some 1⟩, ⟨KzLaw.Acts.Z050000066_.«a9», "3", some 18⟩⟩,
  ⟨⟨KzLaw.Acts.Z050000066_.«a11», "2", some 4⟩, ⟨KzLaw.Acts.Z050000066_.«a9», "3", some 18⟩⟩,
  ⟨⟨KzLaw.Acts.Z050000066_.«a11», "4", some 37⟩, ⟨KzLaw.Acts.Z050000066_.«a11», "6", some 41⟩⟩]
theorem r0_ok : r0.all Ref.ok = true := by decide +kernel

end KzLaw.Refs.Z050000066_.R0
