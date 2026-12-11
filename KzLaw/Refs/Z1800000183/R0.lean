import KzLaw.Acts.Z1800000183.S0

namespace KzLaw.Refs.Z1800000183.R0
open KzLaw

noncomputable def r0 : List Ref := [
  ⟨⟨KzLaw.Acts.Z1800000183.«a22», "7", some 9⟩, ⟨KzLaw.Acts.Z1800000183.«a22», "1", some 0⟩⟩,
  ⟨⟨KzLaw.Acts.Z1800000183.«a22», "7", some 9⟩, ⟨KzLaw.Acts.Z1800000183.«a22», "3", some 5⟩⟩,
  ⟨⟨KzLaw.Acts.Z1800000183.«a22», "7", some 9⟩, ⟨KzLaw.Acts.Z1800000183.«a22», "4", some 6⟩⟩,
  ⟨⟨KzLaw.Acts.Z1800000183.«a22», "7", some 9⟩, ⟨KzLaw.Acts.Z1800000183.«a22», "5", some 7⟩⟩,
  ⟨⟨KzLaw.Acts.Z1800000183.«a22», "7", some 9⟩, ⟨KzLaw.Acts.Z1800000183.«a22», "6", some 8⟩⟩,
  ⟨⟨KzLaw.Acts.Z1800000183.«a23», "5", some 8⟩, ⟨KzLaw.Acts.Z1800000183.«a23», "1", some 0⟩⟩,
  ⟨⟨KzLaw.Acts.Z1800000183.«a23», "5", some 8⟩, ⟨KzLaw.Acts.Z1800000183.«a23», "2", some 1⟩⟩,
  ⟨⟨KzLaw.Acts.Z1800000183.«a23», "5", some 8⟩, ⟨KzLaw.Acts.Z1800000183.«a23», "3", some 2⟩⟩,
  ⟨⟨KzLaw.Acts.Z1800000183.«a23», "5", some 8⟩, ⟨KzLaw.Acts.Z1800000183.«a23», "4", some 7⟩⟩,
  ⟨⟨KzLaw.Acts.Z1800000183.«a27», "1", some 0⟩, ⟨KzLaw.Acts.Z1800000183.«a16», "2", some 7⟩⟩]
theorem r0_ok : r0.all Ref.ok = true := by decide +kernel

end KzLaw.Refs.Z1800000183.R0
