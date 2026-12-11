import KzLaw.Acts.Z070000301_.S0

namespace KzLaw.Refs.Z070000301_.R0
open KzLaw

noncomputable def r0 : List Ref := [
  ⟨⟨KzLaw.Acts.Z070000301_.«a11», "0/6", some 5⟩, ⟨KzLaw.Acts.Z070000301_.«a11», "0/5", some 4⟩⟩,
  ⟨⟨KzLaw.Acts.Z070000301_.«a20», "2/2", some 3⟩, ⟨KzLaw.Acts.Z070000301_.«a9», "", none⟩⟩,
  ⟨⟨KzLaw.Acts.Z070000301_.«a20», "3", some 4⟩, ⟨KzLaw.Acts.Z070000301_.«a12», "4", some 8⟩⟩,
  ⟨⟨KzLaw.Acts.Z070000301_.«a21», "2", some 1⟩, ⟨KzLaw.Acts.Z070000301_.«a21», "1", some 0⟩⟩]
theorem r0_ok : r0.all Ref.ok = true := by decide +kernel

end KzLaw.Refs.Z070000301_.R0
