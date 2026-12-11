import KzLaw.Acts.Z1100000483.S0

namespace KzLaw.Refs.Z1100000483.R0
open KzLaw

noncomputable def r0 : List Ref := [
  ⟨⟨KzLaw.Acts.Z1100000483.«a7», "3/1", some 3⟩, ⟨KzLaw.Acts.Z1100000483.«a7», "2", some 1⟩⟩,
  ⟨⟨KzLaw.Acts.Z1100000483.«a7», "3/1", some 3⟩, ⟨KzLaw.Acts.Z1100000483.«a7», "4", some 6⟩⟩,
  ⟨⟨KzLaw.Acts.Z1100000483.«a7-1», "1", some 0⟩, ⟨KzLaw.Acts.Z1100000483.«a7», "2", some 1⟩⟩,
  ⟨⟨KzLaw.Acts.Z1100000483.«a7-1», "5", some 10⟩, ⟨KzLaw.Acts.Z1100000483.«a7-1», "1", some 0⟩⟩,
  ⟨⟨KzLaw.Acts.Z1100000483.«a7-1», "6", some 16⟩, ⟨KzLaw.Acts.Z1100000483.«a7-1», "3", some 2⟩⟩,
  ⟨⟨KzLaw.Acts.Z1100000483.«a7-1», "6", some 16⟩, ⟨KzLaw.Acts.Z1100000483.«a7-1», "4", some 9⟩⟩,
  ⟨⟨KzLaw.Acts.Z1100000483.«a7-1», "6", some 16⟩, ⟨KzLaw.Acts.Z1100000483.«a7-1», "5", some 10⟩⟩,
  ⟨⟨KzLaw.Acts.Z1100000483.«a7-1», "8", some 18⟩, ⟨KzLaw.Acts.Z1100000483.«a7-1», "7", some 17⟩⟩,
  ⟨⟨KzLaw.Acts.Z1100000483.«a7-1», "8", some 18⟩, ⟨KzLaw.Acts.Z1100000483.«a7-1», "3", some 2⟩⟩,
  ⟨⟨KzLaw.Acts.Z1100000483.«a7-1», "8", some 18⟩, ⟨KzLaw.Acts.Z1100000483.«a7-1», "4", some 9⟩⟩,
  ⟨⟨KzLaw.Acts.Z1100000483.«a15», "6", some 12⟩, ⟨KzLaw.Acts.Z1100000483.«a15», "5", some 11⟩⟩,
  ⟨⟨KzLaw.Acts.Z1100000483.«a19», "3", some 5⟩, ⟨KzLaw.Acts.Z1100000483.«a19», "2", some 1⟩⟩]
theorem r0_ok : r0.all Ref.ok = true := by decide +kernel

end KzLaw.Refs.Z1100000483.R0
