import KzLaw.Acts.K990000409_.S1
import KzLaw.Acts.Z050000093_.S0

namespace KzLaw.Refs.Z050000093_.R0
open KzLaw

noncomputable def r0 : List Ref := [
  ⟨⟨KzLaw.Acts.Z050000093_.«a7», "5", some 5⟩, ⟨KzLaw.Acts.K990000409_.«a826», "", none⟩⟩,
  ⟨⟨KzLaw.Acts.Z050000093_.«a7-1», "3", some 2⟩, ⟨KzLaw.Acts.Z050000093_.«a22-1», "", none⟩⟩,
  ⟨⟨KzLaw.Acts.Z050000093_.«a11», "1/5-1", some 6⟩, ⟨KzLaw.Acts.Z050000093_.«a22-1», "", none⟩⟩,
  ⟨⟨KzLaw.Acts.Z050000093_.«a12», "1/7", some 7⟩, ⟨KzLaw.Acts.Z050000093_.«a21», "", none⟩⟩,
  ⟨⟨KzLaw.Acts.Z050000093_.«a12», "1/8", some 8⟩, ⟨KzLaw.Acts.Z050000093_.«a22», "", none⟩⟩,
  ⟨⟨KzLaw.Acts.Z050000093_.«a13», "0/5-1", some 5⟩, ⟨KzLaw.Acts.Z050000093_.«a22-1», "", none⟩⟩,
  ⟨⟨KzLaw.Acts.Z050000093_.«a15», "", none⟩, ⟨KzLaw.Acts.Z050000093_.«a14», "0/1", some 0⟩⟩,
  ⟨⟨KzLaw.Acts.Z050000093_.«a15», "", none⟩, ⟨KzLaw.Acts.Z050000093_.«a14», "0/2", some 1⟩⟩,
  ⟨⟨KzLaw.Acts.Z050000093_.«a17», "4", some 3⟩, ⟨KzLaw.Acts.Z050000093_.«a7», "2", some 1⟩⟩,
  ⟨⟨KzLaw.Acts.Z050000093_.«a20», "1", some 0⟩, ⟨KzLaw.Acts.Z050000093_.«a19», "", none⟩⟩,
  ⟨⟨KzLaw.Acts.Z050000093_.«a20», "2", some 1⟩, ⟨KzLaw.Acts.Z050000093_.«a20», "1", some 0⟩⟩]
theorem r0_ok : r0.all Ref.ok = true := by decide +kernel

end KzLaw.Refs.Z050000093_.R0
