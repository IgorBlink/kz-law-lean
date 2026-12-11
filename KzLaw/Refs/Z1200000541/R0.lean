import KzLaw.Acts.Z1200000541.S0

namespace KzLaw.Refs.Z1200000541.R0
open KzLaw

noncomputable def r0 : List Ref := [
  ⟨⟨KzLaw.Acts.Z1200000541.«a8», "3", some 2⟩, ⟨KzLaw.Acts.Z1200000541.«a8», "1", some 0⟩⟩,
  ⟨⟨KzLaw.Acts.Z1200000541.«a8», "3", some 2⟩, ⟨KzLaw.Acts.Z1200000541.«a8», "2", some 1⟩⟩,
  ⟨⟨KzLaw.Acts.Z1200000541.«a9», "2", some 15⟩, ⟨KzLaw.Acts.Z1200000541.«a9», "1", some 0⟩⟩,
  ⟨⟨KzLaw.Acts.Z1200000541.«a9», "2", some 15⟩, ⟨KzLaw.Acts.Z1200000541.«a9», "1-1", some 9⟩⟩,
  ⟨⟨KzLaw.Acts.Z1200000541.«a9», "2", some 15⟩, ⟨KzLaw.Acts.Z1200000541.«a9», "1/3", some 3⟩⟩,
  ⟨⟨KzLaw.Acts.Z1200000541.«a9», "2", some 15⟩, ⟨KzLaw.Acts.Z1200000541.«a9», "1/4", some 4⟩⟩,
  ⟨⟨KzLaw.Acts.Z1200000541.«a9», "2", some 15⟩, ⟨KzLaw.Acts.Z1200000541.«a9», "1/6", some 6⟩⟩,
  ⟨⟨KzLaw.Acts.Z1200000541.«a12», "2", some 1⟩, ⟨KzLaw.Acts.Z1200000541.«a12», "1", some 0⟩⟩,
  ⟨⟨KzLaw.Acts.Z1200000541.«a15», "3", some 4⟩, ⟨KzLaw.Acts.Z1200000541.«a15», "1", some 0⟩⟩,
  ⟨⟨KzLaw.Acts.Z1200000541.«a15», "3", some 4⟩, ⟨KzLaw.Acts.Z1200000541.«a15», "2", some 1⟩⟩,
  ⟨⟨KzLaw.Acts.Z1200000541.«a15-1», "3", some 2⟩, ⟨KzLaw.Acts.Z1200000541.«a15-1», "2", some 1⟩⟩,
  ⟨⟨KzLaw.Acts.Z1200000541.«a21», "1", some 0⟩, ⟨KzLaw.Acts.Z1200000541.«a21», "2", some 4⟩⟩,
  ⟨⟨KzLaw.Acts.Z1200000541.«a21», "1", some 0⟩, ⟨KzLaw.Acts.Z1200000541.«a21», "3", some 9⟩⟩,
  ⟨⟨KzLaw.Acts.Z1200000541.«a21», "1", some 0⟩, ⟨KzLaw.Acts.Z1200000541.«a21», "4", some 12⟩⟩,
  ⟨⟨KzLaw.Acts.Z1200000541.«a21», "1", some 0⟩, ⟨KzLaw.Acts.Z1200000541.«a21», "5", some 16⟩⟩,
  ⟨⟨KzLaw.Acts.Z1200000541.«a21», "3", some 9⟩, ⟨KzLaw.Acts.Z1200000541.«a9», "", none⟩⟩,
  ⟨⟨KzLaw.Acts.Z1200000541.«a21», "3", some 9⟩, ⟨KzLaw.Acts.Z1200000541.«a9», "1-1", some 9⟩⟩]
theorem r0_ok : r0.all Ref.ok = true := by decide +kernel

end KzLaw.Refs.Z1200000541.R0
