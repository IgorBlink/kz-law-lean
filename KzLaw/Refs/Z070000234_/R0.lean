import KzLaw.Acts.Z070000234_.S0

namespace KzLaw.Refs.Z070000234_.R0
open KzLaw

noncomputable def r0 : List Ref := [
  ⟨⟨KzLaw.Acts.Z070000234_.«a2», "5/1", some 10⟩, ⟨KzLaw.Acts.Z070000234_.«a2», "3", some 5⟩⟩,
  ⟨⟨KzLaw.Acts.Z070000234_.«a2», "5/2", some 11⟩, ⟨KzLaw.Acts.Z070000234_.«a2», "3-1", some 6⟩⟩,
  ⟨⟨KzLaw.Acts.Z070000234_.«a2», "5/2", some 11⟩, ⟨KzLaw.Acts.Z070000234_.«a2», "3-2", some 7⟩⟩,
  ⟨⟨KzLaw.Acts.Z070000234_.«a7», "3", some 2⟩, ⟨KzLaw.Acts.Z070000234_.«a7», "2", some 1⟩⟩,
  ⟨⟨KzLaw.Acts.Z070000234_.«a8», "2", some 3⟩, ⟨KzLaw.Acts.Z070000234_.«a8», "2/1", some 4⟩⟩,
  ⟨⟨KzLaw.Acts.Z070000234_.«a8», "2", some 3⟩, ⟨KzLaw.Acts.Z070000234_.«a8», "2/2", some 5⟩⟩,
  ⟨⟨KzLaw.Acts.Z070000234_.«a8», "2", some 3⟩, ⟨KzLaw.Acts.Z070000234_.«a8», "2/3", some 6⟩⟩,
  ⟨⟨KzLaw.Acts.Z070000234_.«a8», "2", some 3⟩, ⟨KzLaw.Acts.Z070000234_.«a8», "2/4", some 7⟩⟩,
  ⟨⟨KzLaw.Acts.Z070000234_.«a8», "2", some 3⟩, ⟨KzLaw.Acts.Z070000234_.«a16», "2", some 1⟩⟩,
  ⟨⟨KzLaw.Acts.Z070000234_.«a19», "3", some 6⟩, ⟨KzLaw.Acts.Z070000234_.«a19», "3-1", some 7⟩⟩,
  ⟨⟨KzLaw.Acts.Z070000234_.«a19», "4", some 8⟩, ⟨KzLaw.Acts.Z070000234_.«a18», "", none⟩⟩,
  ⟨⟨KzLaw.Acts.Z070000234_.«a19», "5", some 10⟩, ⟨KzLaw.Acts.Z070000234_.«a19», "1", some 0⟩⟩,
  ⟨⟨KzLaw.Acts.Z070000234_.«a19», "5", some 10⟩, ⟨KzLaw.Acts.Z070000234_.«a19», "2", some 5⟩⟩,
  ⟨⟨KzLaw.Acts.Z070000234_.«a19», "5", some 10⟩, ⟨KzLaw.Acts.Z070000234_.«a19», "3", some 6⟩⟩,
  ⟨⟨KzLaw.Acts.Z070000234_.«a19», "5", some 10⟩, ⟨KzLaw.Acts.Z070000234_.«a19», "3-1", some 7⟩⟩,
  ⟨⟨KzLaw.Acts.Z070000234_.«a19», "5", some 10⟩, ⟨KzLaw.Acts.Z070000234_.«a19», "4-1", some 9⟩⟩,
  ⟨⟨KzLaw.Acts.Z070000234_.«a26», "3", some 2⟩, ⟨KzLaw.Acts.Z070000234_.«a2», "3", some 5⟩⟩]
theorem r0_ok : r0.all Ref.ok = true := by decide +kernel

end KzLaw.Refs.Z070000234_.R0
