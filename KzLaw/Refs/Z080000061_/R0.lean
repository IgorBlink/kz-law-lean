import KzLaw.Acts.Z080000061_.S0

namespace KzLaw.Refs.Z080000061_.R0
open KzLaw

noncomputable def r0 : List Ref := [
  ⟨⟨KzLaw.Acts.Z080000061_.«a13», "2", some 7⟩, ⟨KzLaw.Acts.Z080000061_.«a13», "1", some 0⟩⟩,
  ⟨⟨KzLaw.Acts.Z080000061_.«a15», "2", some 8⟩, ⟨KzLaw.Acts.Z080000061_.«a15», "1", some 0⟩⟩,
  ⟨⟨KzLaw.Acts.Z080000061_.«a17», "5", some 10⟩, ⟨KzLaw.Acts.Z080000061_.«a17», "4", some 7⟩⟩,
  ⟨⟨KzLaw.Acts.Z080000061_.«a18», "10", some 11⟩, ⟨KzLaw.Acts.Z080000061_.«a18», "9", some 8⟩⟩,
  ⟨⟨KzLaw.Acts.Z080000061_.«a20», "5", some 17⟩, ⟨KzLaw.Acts.Z080000061_.«a20», "4/6", some 15⟩⟩,
  ⟨⟨KzLaw.Acts.Z080000061_.«a21», "2-1", some 2⟩, ⟨KzLaw.Acts.Z080000061_.«a13», "2", some 7⟩⟩,
  ⟨⟨KzLaw.Acts.Z080000061_.«a22», "2", some 5⟩, ⟨KzLaw.Acts.Z080000061_.«a15», "1/3", some 3⟩⟩,
  ⟨⟨KzLaw.Acts.Z080000061_.«a22», "2", some 5⟩, ⟨KzLaw.Acts.Z080000061_.«a15», "1/4", some 5⟩⟩,
  ⟨⟨KzLaw.Acts.Z080000061_.«a22», "2", some 5⟩, ⟨KzLaw.Acts.Z080000061_.«a22», "1", some 0⟩⟩,
  ⟨⟨KzLaw.Acts.Z080000061_.«a22», "4", some 7⟩, ⟨KzLaw.Acts.Z080000061_.«a18», "", none⟩⟩,
  ⟨⟨KzLaw.Acts.Z080000061_.«a23», "1", some 0⟩, ⟨KzLaw.Acts.Z080000061_.«a22», "1", some 0⟩⟩,
  ⟨⟨KzLaw.Acts.Z080000061_.«a24», "2/1", some 2⟩, ⟨KzLaw.Acts.Z080000061_.«a21», "5", some 5⟩⟩,
  ⟨⟨KzLaw.Acts.Z080000061_.«a24», "3", some 13⟩, ⟨KzLaw.Acts.Z080000061_.«a24», "2", some 1⟩⟩,
  ⟨⟨KzLaw.Acts.Z080000061_.«a25», "4", some 3⟩, ⟨KzLaw.Acts.Z080000061_.«a26», "2", some 8⟩⟩,
  ⟨⟨KzLaw.Acts.Z080000061_.«a26», "4", some 11⟩, ⟨KzLaw.Acts.Z080000061_.«a25», "", none⟩⟩]
theorem r0_ok : r0.all Ref.ok = true := by decide +kernel

end KzLaw.Refs.Z080000061_.R0
