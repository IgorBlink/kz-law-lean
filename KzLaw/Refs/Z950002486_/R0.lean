import KzLaw.Acts.Z950002486_.S0

namespace KzLaw.Refs.Z950002486_.R0
open KzLaw

noncomputable def r0 : List Ref := [
  ⟨⟨KzLaw.Acts.Z950002486_.«a6», "3", some 11⟩, ⟨KzLaw.Acts.Z950002486_.«a15», "", none⟩⟩,
  ⟨⟨KzLaw.Acts.Z950002486_.«a7», "3", some 2⟩, ⟨KzLaw.Acts.Z950002486_.«a15», "", none⟩⟩,
  ⟨⟨KzLaw.Acts.Z950002486_.«a11», "3/2", some 7⟩, ⟨KzLaw.Acts.Z950002486_.«a11», "5", some 11⟩⟩,
  ⟨⟨KzLaw.Acts.Z950002486_.«a11», "8", some 14⟩, ⟨KzLaw.Acts.Z950002486_.«a15», "", none⟩⟩,
  ⟨⟨KzLaw.Acts.Z950002486_.«a13», "1", some 0⟩, ⟨KzLaw.Acts.Z950002486_.«a11», "1", some 0⟩⟩,
  ⟨⟨KzLaw.Acts.Z950002486_.«a13», "1", some 0⟩, ⟨KzLaw.Acts.Z950002486_.«a11», "2", some 1⟩⟩,
  ⟨⟨KzLaw.Acts.Z950002486_.«a15», "6/4", some 21⟩, ⟨KzLaw.Acts.Z950002486_.«a15», "8", some 23⟩⟩,
  ⟨⟨KzLaw.Acts.Z950002486_.«a15», "12/9", some 28⟩, ⟨KzLaw.Acts.Z950002486_.«a15», "2", some 1⟩⟩,
  ⟨⟨KzLaw.Acts.Z950002486_.«a20», "4", some 6⟩, ⟨KzLaw.Acts.Z950002486_.«a25», "", none⟩⟩,
  ⟨⟨KzLaw.Acts.Z950002486_.«a22», "4", some 3⟩, ⟨KzLaw.Acts.Z950002486_.«a14», "", none⟩⟩]
theorem r0_ok : r0.all Ref.ok = true := by decide +kernel

end KzLaw.Refs.Z950002486_.R0
