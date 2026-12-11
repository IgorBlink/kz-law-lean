import KzLaw.Acts.Z2100000047.S0

namespace KzLaw.Refs.Z2100000047.R0
open KzLaw

noncomputable def r0 : List Ref := [
  ⟨⟨KzLaw.Acts.Z2100000047.«a5», "3", some 5⟩, ⟨KzLaw.Acts.Z2100000047.«a18», "", none⟩⟩,
  ⟨⟨KzLaw.Acts.Z2100000047.«a7», "2", some 4⟩, ⟨KzLaw.Acts.Z2100000047.«a7», "1", some 0⟩⟩,
  ⟨⟨KzLaw.Acts.Z2100000047.«a10», "4", some 6⟩, ⟨KzLaw.Acts.Z2100000047.«a10», "2", some 1⟩⟩,
  ⟨⟨KzLaw.Acts.Z2100000047.«a10», "5", some 7⟩, ⟨KzLaw.Acts.Z2100000047.«a10», "2", some 1⟩⟩,
  ⟨⟨KzLaw.Acts.Z2100000047.«a11», "2", some 8⟩, ⟨KzLaw.Acts.Z2100000047.«a11», "1", some 0⟩⟩,
  ⟨⟨KzLaw.Acts.Z2100000047.«a11», "3", some 9⟩, ⟨KzLaw.Acts.Z2100000047.«a11», "1/1", some 1⟩⟩,
  ⟨⟨KzLaw.Acts.Z2100000047.«a11», "3", some 9⟩, ⟨KzLaw.Acts.Z2100000047.«a11», "1/3", some 3⟩⟩,
  ⟨⟨KzLaw.Acts.Z2100000047.«a11», "4", some 10⟩, ⟨KzLaw.Acts.Z2100000047.«a11», "1/2", some 2⟩⟩,
  ⟨⟨KzLaw.Acts.Z2100000047.«a15», "8", some 16⟩, ⟨KzLaw.Acts.Z2100000047.«a15», "7", some 15⟩⟩,
  ⟨⟨KzLaw.Acts.Z2100000047.«a16», "5", some 4⟩, ⟨KzLaw.Acts.Z2100000047.«a16», "2", some 1⟩⟩,
  ⟨⟨KzLaw.Acts.Z2100000047.«a16», "5", some 4⟩, ⟨KzLaw.Acts.Z2100000047.«a16», "3", some 2⟩⟩,
  ⟨⟨KzLaw.Acts.Z2100000047.«a16», "6", some 5⟩, ⟨KzLaw.Acts.Z2100000047.«a16», "2", some 1⟩⟩,
  ⟨⟨KzLaw.Acts.Z2100000047.«a16», "6", some 5⟩, ⟨KzLaw.Acts.Z2100000047.«a16», "3", some 2⟩⟩,
  ⟨⟨KzLaw.Acts.Z2100000047.«a16», "8", some 7⟩, ⟨KzLaw.Acts.Z2100000047.«a16», "2", some 1⟩⟩,
  ⟨⟨KzLaw.Acts.Z2100000047.«a16», "8", some 7⟩, ⟨KzLaw.Acts.Z2100000047.«a16», "3", some 2⟩⟩,
  ⟨⟨KzLaw.Acts.Z2100000047.«a16», "9", some 8⟩, ⟨KzLaw.Acts.Z2100000047.«a16», "8", some 7⟩⟩]
theorem r0_ok : r0.all Ref.ok = true := by decide +kernel

end KzLaw.Refs.Z2100000047.R0
