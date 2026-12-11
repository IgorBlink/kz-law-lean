import KzLaw.Acts.Z2200000122.S0

namespace KzLaw.Refs.Z2200000122.R0
open KzLaw

noncomputable def r0 : List Ref := [
  ⟨⟨KzLaw.Acts.Z2200000122.«a1», "0/4", some 3⟩, ⟨KzLaw.Acts.Z2200000122.«a9», "0/11", some 11⟩⟩,
  ⟨⟨KzLaw.Acts.Z2200000122.«a5», "2", some 16⟩, ⟨KzLaw.Acts.Z2200000122.«a5», "1", some 0⟩⟩,
  ⟨⟨KzLaw.Acts.Z2200000122.«a9», "0/13", some 13⟩, ⟨KzLaw.Acts.Z2200000122.«a10», "3", some 22⟩⟩,
  ⟨⟨KzLaw.Acts.Z2200000122.«a10», "2", some 15⟩, ⟨KzLaw.Acts.Z2200000122.«a10», "1", some 0⟩⟩,
  ⟨⟨KzLaw.Acts.Z2200000122.«a10», "3", some 22⟩, ⟨KzLaw.Acts.Z2200000122.«a10», "2", some 15⟩⟩,
  ⟨⟨KzLaw.Acts.Z2200000122.«a10», "4", some 35⟩, ⟨KzLaw.Acts.Z2200000122.«a10», "2", some 15⟩⟩,
  ⟨⟨KzLaw.Acts.Z2200000122.«a10», "4", some 35⟩, ⟨KzLaw.Acts.Z2200000122.«a10», "3", some 22⟩⟩,
  ⟨⟨KzLaw.Acts.Z2200000122.«a15», "2/8", some 9⟩, ⟨KzLaw.Acts.Z2200000122.«a10», "", none⟩⟩,
  ⟨⟨KzLaw.Acts.Z2200000122.«a15», "3", some 13⟩, ⟨KzLaw.Acts.Z2200000122.«a15», "2", some 1⟩⟩,
  ⟨⟨KzLaw.Acts.Z2200000122.«a16», "3", some 8⟩, ⟨KzLaw.Acts.Z2200000122.«a16», "2/1", some 2⟩⟩,
  ⟨⟨KzLaw.Acts.Z2200000122.«a18», "2/1", some 8⟩, ⟨KzLaw.Acts.Z2200000122.«a10», "1", some 0⟩⟩,
  ⟨⟨KzLaw.Acts.Z2200000122.«a18», "3", some 12⟩, ⟨KzLaw.Acts.Z2200000122.«a18», "2", some 7⟩⟩,
  ⟨⟨KzLaw.Acts.Z2200000122.«a31», "1", some 0⟩, ⟨KzLaw.Acts.Z2200000122.«a15», "2/1", some 2⟩⟩,
  ⟨⟨KzLaw.Acts.Z2200000122.«a31», "2", some 1⟩, ⟨KzLaw.Acts.Z2200000122.«a31», "1", some 0⟩⟩]
theorem r0_ok : r0.all Ref.ok = true := by decide +kernel

end KzLaw.Refs.Z2200000122.R0
