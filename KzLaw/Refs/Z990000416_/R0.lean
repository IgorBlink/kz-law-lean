import KzLaw.Acts.Z040000567_.S0
import KzLaw.Acts.Z990000416_.S0

namespace KzLaw.Refs.Z990000416_.R0
open KzLaw

noncomputable def r0 : List Ref := [
  ⟨⟨KzLaw.Acts.Z990000416_.«a10-2», "1", some 0⟩, ⟨KzLaw.Acts.Z990000416_.«a4», "3/4", some 13⟩⟩,
  ⟨⟨KzLaw.Acts.Z990000416_.«a10-2», "2", some 1⟩, ⟨KzLaw.Acts.Z990000416_.«a4», "3/4", some 13⟩⟩,
  ⟨⟨KzLaw.Acts.Z990000416_.«a10-3», "1", some 0⟩, ⟨KzLaw.Acts.Z990000416_.«a4», "3/4", some 13⟩⟩,
  ⟨⟨KzLaw.Acts.Z990000416_.«a10-3», "1-1", some 6⟩, ⟨KzLaw.Acts.Z990000416_.«a4», "3/4", some 13⟩⟩,
  ⟨⟨KzLaw.Acts.Z990000416_.«a13-1», "7", some 9⟩, ⟨KzLaw.Acts.Z990000416_.«a13-1», "6/1", some 6⟩⟩,
  ⟨⟨KzLaw.Acts.Z990000416_.«a15-1», "2/2", some 11⟩, ⟨KzLaw.Acts.Z040000567_.«a41-1», "1-2", some 2⟩⟩,
  ⟨⟨KzLaw.Acts.Z990000416_.«a15-1», "3", some 17⟩, ⟨KzLaw.Acts.Z990000416_.«a15-1», "1", some 0⟩⟩,
  ⟨⟨KzLaw.Acts.Z990000416_.«a15-1», "3", some 17⟩, ⟨KzLaw.Acts.Z990000416_.«a15-1», "2", some 9⟩⟩,
  ⟨⟨KzLaw.Acts.Z990000416_.«a23-1», "3", some 2⟩, ⟨KzLaw.Acts.Z990000416_.«a23-2», "", none⟩⟩,
  ⟨⟨KzLaw.Acts.Z990000416_.«a23-2», "4", some 6⟩, ⟨KzLaw.Acts.Z990000416_.«a23-2», "3/1", some 3⟩⟩,
  ⟨⟨KzLaw.Acts.Z990000416_.«a23-2», "11/10", some 25⟩, ⟨KzLaw.Acts.Z990000416_.«a23-5», "", none⟩⟩,
  ⟨⟨KzLaw.Acts.Z990000416_.«a23-2», "21", some 62⟩, ⟨KzLaw.Acts.Z990000416_.«a23-2», "20/3", some 60⟩⟩,
  ⟨⟨KzLaw.Acts.Z990000416_.«a23-2», "21", some 62⟩, ⟨KzLaw.Acts.Z990000416_.«a23-2», "20/4", some 61⟩⟩,
  ⟨⟨KzLaw.Acts.Z990000416_.«a23-4», "1/1", some 1⟩, ⟨KzLaw.Acts.Z990000416_.«a23-2», "7", some 9⟩⟩,
  ⟨⟨KzLaw.Acts.Z990000416_.«a23-5», "1", some 0⟩, ⟨KzLaw.Acts.Z990000416_.«a23-2», "7", some 9⟩⟩,
  ⟨⟨KzLaw.Acts.Z990000416_.«a23-5», "2/1", some 8⟩, ⟨KzLaw.Acts.Z990000416_.«a23-2», "7", some 9⟩⟩]
theorem r0_ok : r0.all Ref.ok = true := by decide +kernel

end KzLaw.Refs.Z990000416_.R0
