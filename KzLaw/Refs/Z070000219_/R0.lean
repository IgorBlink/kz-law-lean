import KzLaw.Acts.Z070000219_.S0

namespace KzLaw.Refs.Z070000219_.R0
open KzLaw

noncomputable def r0 : List Ref := [
  ⟨⟨KzLaw.Acts.Z070000219_.«a6», "2/1", some 6⟩, ⟨KzLaw.Acts.Z070000219_.«a6», "1", some 0⟩⟩,
  ⟨⟨KzLaw.Acts.Z070000219_.«a6», "2/4", some 11⟩, ⟨KzLaw.Acts.Z070000219_.«a11», "1", some 0⟩⟩,
  ⟨⟨KzLaw.Acts.Z070000219_.«a11», "2", some 1⟩, ⟨KzLaw.Acts.Z070000219_.«a11», "1", some 0⟩⟩,
  ⟨⟨KzLaw.Acts.Z070000219_.«a12», "8", some 8⟩, ⟨KzLaw.Acts.Z070000219_.«a14», "", none⟩⟩,
  ⟨⟨KzLaw.Acts.Z070000219_.«a12», "17", some 21⟩, ⟨KzLaw.Acts.Z070000219_.«a12», "16/1", some 18⟩⟩,
  ⟨⟨KzLaw.Acts.Z070000219_.«a15-1», "5", some 4⟩, ⟨KzLaw.Acts.Z070000219_.«a15-1», "2", some 1⟩⟩,
  ⟨⟨KzLaw.Acts.Z070000219_.«a15-1», "6", some 5⟩, ⟨KzLaw.Acts.Z070000219_.«a15», "1", some 0⟩⟩,
  ⟨⟨KzLaw.Acts.Z070000219_.«a15-1», "7", some 6⟩, ⟨KzLaw.Acts.Z070000219_.«a15», "1", some 0⟩⟩]
theorem r0_ok : r0.all Ref.ok = true := by decide +kernel

end KzLaw.Refs.Z070000219_.R0
