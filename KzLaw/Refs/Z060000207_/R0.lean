import KzLaw.Acts.Z060000207_.S0

namespace KzLaw.Refs.Z060000207_.R0
open KzLaw

noncomputable def r0 : List Ref := [
  ⟨⟨KzLaw.Acts.Z060000207_.«a9-1», "7", some 15⟩, ⟨KzLaw.Acts.Z060000207_.«a9-1», "5/5", some 10⟩⟩,
  ⟨⟨KzLaw.Acts.Z060000207_.«a29», "2/3", some 4⟩, ⟨KzLaw.Acts.Z060000207_.«a9-1», "5/5", some 10⟩⟩,
  ⟨⟨KzLaw.Acts.Z060000207_.«a33», "1/1", some 1⟩, ⟨KzLaw.Acts.Z060000207_.«a32», "2", some 1⟩⟩,
  ⟨⟨KzLaw.Acts.Z060000207_.«a33», "1/2", some 2⟩, ⟨KzLaw.Acts.Z060000207_.«a32», "3", some 18⟩⟩,
  ⟨⟨KzLaw.Acts.Z060000207_.«a35», "1", some 0⟩, ⟨KzLaw.Acts.Z060000207_.«a32», "2", some 1⟩⟩,
  ⟨⟨KzLaw.Acts.Z060000207_.«a35», "2", some 1⟩, ⟨KzLaw.Acts.Z060000207_.«a32», "2", some 1⟩⟩,
  ⟨⟨KzLaw.Acts.Z060000207_.«a36», "1", some 0⟩, ⟨KzLaw.Acts.Z060000207_.«a32», "2", some 1⟩⟩,
  ⟨⟨KzLaw.Acts.Z060000207_.«a36», "1/3", some 3⟩, ⟨KzLaw.Acts.Z060000207_.«a35», "1", some 0⟩⟩,
  ⟨⟨KzLaw.Acts.Z060000207_.«a38», "2", some 1⟩, ⟨KzLaw.Acts.Z060000207_.«a38», "1", some 0⟩⟩]
theorem r0_ok : r0.all Ref.ok = true := by decide +kernel

end KzLaw.Refs.Z060000207_.R0
