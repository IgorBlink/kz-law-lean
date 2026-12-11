import KzLaw.Acts.Z2300000014.S0

namespace KzLaw.Refs.Z2300000014.R0
open KzLaw

noncomputable def r0 : List Ref := [
  ⟨⟨KzLaw.Acts.Z2300000014.«a23», "5", some 12⟩, ⟨KzLaw.Acts.Z2300000014.«a23», "2", some 1⟩⟩,
  ⟨⟨KzLaw.Acts.Z2300000014.«a25», "3", some 2⟩, ⟨KzLaw.Acts.Z2300000014.«a26», "2", some 1⟩⟩,
  ⟨⟨KzLaw.Acts.Z2300000014.«a26», "3", some 6⟩, ⟨KzLaw.Acts.Z2300000014.«a26», "2", some 1⟩⟩]
theorem r0_ok : r0.all Ref.ok = true := by decide +kernel

end KzLaw.Refs.Z2300000014.R0
