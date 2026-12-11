import KzLaw.Acts.K990000409_.S1
import KzLaw.Acts.Z060000163_.S0

namespace KzLaw.Refs.Z060000163_.R0
open KzLaw

noncomputable def r0 : List Ref := [
  ⟨⟨KzLaw.Acts.Z060000163_.«a10», "4", some 18⟩, ⟨KzLaw.Acts.Z060000163_.«a22», "3", some 2⟩⟩,
  ⟨⟨KzLaw.Acts.Z060000163_.«a11», "3", some 7⟩, ⟨KzLaw.Acts.Z060000163_.«a11», "2", some 6⟩⟩,
  ⟨⟨KzLaw.Acts.Z060000163_.«a11», "4", some 8⟩, ⟨KzLaw.Acts.Z060000163_.«a11», "2", some 6⟩⟩,
  ⟨⟨KzLaw.Acts.Z060000163_.«a14», "3", some 2⟩, ⟨KzLaw.Acts.K990000409_.«a825-1», "", none⟩⟩,
  ⟨⟨KzLaw.Acts.Z060000163_.«a15», "3", some 10⟩, ⟨KzLaw.Acts.Z060000163_.«a15», "1", some 0⟩⟩,
  ⟨⟨KzLaw.Acts.Z060000163_.«a15», "3", some 10⟩, ⟨KzLaw.Acts.Z060000163_.«a15», "2", some 1⟩⟩]
theorem r0_ok : r0.all Ref.ok = true := by decide +kernel

end KzLaw.Refs.Z060000163_.R0
