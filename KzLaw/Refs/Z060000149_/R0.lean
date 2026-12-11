import KzLaw.Acts.Z060000149_.S0

namespace KzLaw.Refs.Z060000149_.R0
open KzLaw

noncomputable def r0 : List Ref := [
  ⟨⟨KzLaw.Acts.Z060000149_.«a1», "2", some 1⟩, ⟨KzLaw.Acts.Z060000149_.«a1», "1", some 0⟩⟩,
  ⟨⟨KzLaw.Acts.Z060000149_.«a1», "3", some 2⟩, ⟨KzLaw.Acts.Z060000149_.«a1», "1", some 0⟩⟩,
  ⟨⟨KzLaw.Acts.Z060000149_.«a1», "3", some 2⟩, ⟨KzLaw.Acts.Z060000149_.«a1», "2", some 1⟩⟩,
  ⟨⟨KzLaw.Acts.Z060000149_.«a3», "1", some 0⟩, ⟨KzLaw.Acts.Z060000149_.«a1», "1", some 0⟩⟩,
  ⟨⟨KzLaw.Acts.Z060000149_.«a3», "7", some 8⟩, ⟨KzLaw.Acts.Z060000149_.«a1», "1", some 0⟩⟩,
  ⟨⟨KzLaw.Acts.Z060000149_.«a3», "8", some 9⟩, ⟨KzLaw.Acts.Z060000149_.«a1», "1", some 0⟩⟩,
  ⟨⟨KzLaw.Acts.Z060000149_.«a4», "", none⟩, ⟨KzLaw.Acts.Z060000149_.«a1», "1", some 0⟩⟩,
  ⟨⟨KzLaw.Acts.Z060000149_.«a4», "", none⟩, ⟨KzLaw.Acts.Z060000149_.«a1», "2", some 1⟩⟩,
  ⟨⟨KzLaw.Acts.Z060000149_.«a5», "", none⟩, ⟨KzLaw.Acts.Z060000149_.«a1», "2", some 1⟩⟩]
theorem r0_ok : r0.all Ref.ok = true := by decide +kernel

end KzLaw.Refs.Z060000149_.R0
