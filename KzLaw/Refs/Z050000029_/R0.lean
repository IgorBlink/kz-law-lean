import KzLaw.Acts.Z050000029_.S0
import KzLaw.Acts.Z940007000_.S0

namespace KzLaw.Refs.Z050000029_.R0
open KzLaw

noncomputable def r0 : List Ref := [
  ⟨⟨KzLaw.Acts.Z050000029_.«a5», "2/6", some 9⟩, ⟨KzLaw.Acts.Z050000029_.«a18», "2", some 1⟩⟩,
  ⟨⟨KzLaw.Acts.Z050000029_.«a13», "2", some 1⟩, ⟨KzLaw.Acts.Z050000029_.«a24», "", none⟩⟩,
  ⟨⟨KzLaw.Acts.Z050000029_.«a15-1», "3", some 2⟩, ⟨KzLaw.Acts.Z050000029_.«a15-1», "2", some 1⟩⟩,
  ⟨⟨KzLaw.Acts.Z050000029_.«a22», "2/26-34", some 81⟩, ⟨KzLaw.Acts.Z940007000_.«a23-1», "5", some 4⟩⟩,
  ⟨⟨KzLaw.Acts.Z050000029_.«a23-2», "5", some 4⟩, ⟨KzLaw.Acts.Z050000029_.«a23-2», "2", some 1⟩⟩,
  ⟨⟨KzLaw.Acts.Z050000029_.«a23-2», "5", some 4⟩, ⟨KzLaw.Acts.Z050000029_.«a23-2», "3", some 2⟩⟩,
  ⟨⟨KzLaw.Acts.Z050000029_.«a23-2», "5", some 4⟩, ⟨KzLaw.Acts.Z050000029_.«a23-2», "4", some 3⟩⟩]
theorem r0_ok : r0.all Ref.ok = true := by decide +kernel

end KzLaw.Refs.Z050000029_.R0
