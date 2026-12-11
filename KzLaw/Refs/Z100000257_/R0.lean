import KzLaw.Acts.Z100000257_.S0

namespace KzLaw.Refs.Z100000257_.R0
open KzLaw

noncomputable def r0 : List Ref := [
  ⟨⟨KzLaw.Acts.Z100000257_.«a8», "1", some 0⟩, ⟨KzLaw.Acts.Z100000257_.«a8», "4", some 3⟩⟩,
  ⟨⟨KzLaw.Acts.Z100000257_.«a8», "5", some 13⟩, ⟨KzLaw.Acts.Z100000257_.«a8», "4", some 3⟩⟩,
  ⟨⟨KzLaw.Acts.Z100000257_.«a8», "6-1", some 15⟩, ⟨KzLaw.Acts.Z100000257_.«a8», "4", some 3⟩⟩,
  ⟨⟨KzLaw.Acts.Z100000257_.«a12-1», "7", some 22⟩, ⟨KzLaw.Acts.Z100000257_.«a12-1», "2/1", some 2⟩⟩,
  ⟨⟨KzLaw.Acts.Z100000257_.«a12-1», "7", some 22⟩, ⟨KzLaw.Acts.Z100000257_.«a12-1», "2/2", some 3⟩⟩,
  ⟨⟨KzLaw.Acts.Z100000257_.«a12-1», "7", some 22⟩, ⟨KzLaw.Acts.Z100000257_.«a12-1», "2/3", some 4⟩⟩,
  ⟨⟨KzLaw.Acts.Z100000257_.«a12-1», "7", some 22⟩, ⟨KzLaw.Acts.Z100000257_.«a12-1», "2/4", some 5⟩⟩,
  ⟨⟨KzLaw.Acts.Z100000257_.«a12-1», "7", some 22⟩, ⟨KzLaw.Acts.Z100000257_.«a12-1», "2/5", some 6⟩⟩,
  ⟨⟨KzLaw.Acts.Z100000257_.«a12-1», "7", some 22⟩, ⟨KzLaw.Acts.Z100000257_.«a12-1», "2/6", some 7⟩⟩,
  ⟨⟨KzLaw.Acts.Z100000257_.«a13», "", none⟩, ⟨KzLaw.Acts.Z100000257_.«a4», "0/2", some 1⟩⟩,
  ⟨⟨KzLaw.Acts.Z100000257_.«a16», "1", some 0⟩, ⟨KzLaw.Acts.Z100000257_.«a26», "", none⟩⟩,
  ⟨⟨KzLaw.Acts.Z100000257_.«a23-1», "2", some 5⟩, ⟨KzLaw.Acts.Z100000257_.«a23-1», "1", some 0⟩⟩,
  ⟨⟨KzLaw.Acts.Z100000257_.«a26», "3", some 3⟩, ⟨KzLaw.Acts.Z100000257_.«a8», "", none⟩⟩]
theorem r0_ok : r0.all Ref.ok = true := by decide +kernel

end KzLaw.Refs.Z100000257_.R0
