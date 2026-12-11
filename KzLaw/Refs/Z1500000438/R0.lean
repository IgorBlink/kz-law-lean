import KzLaw.Acts.Z1500000438.S0

namespace KzLaw.Refs.Z1500000438.R0
open KzLaw

noncomputable def r0 : List Ref := [
  ⟨⟨KzLaw.Acts.Z1500000438.«a6», "4", some 8⟩, ⟨KzLaw.Acts.Z1500000438.«a6», "3", some 2⟩⟩,
  ⟨⟨KzLaw.Acts.Z1500000438.«a6», "5", some 9⟩, ⟨KzLaw.Acts.Z1500000438.«a6», "3", some 2⟩⟩,
  ⟨⟨KzLaw.Acts.Z1500000438.«a6», "5", some 9⟩, ⟨KzLaw.Acts.Z1500000438.«a6», "4", some 8⟩⟩,
  ⟨⟨KzLaw.Acts.Z1500000438.«a6», "6", some 10⟩, ⟨KzLaw.Acts.Z1500000438.«a6», "3", some 2⟩⟩,
  ⟨⟨KzLaw.Acts.Z1500000438.«a6», "6", some 10⟩, ⟨KzLaw.Acts.Z1500000438.«a6», "4", some 8⟩⟩,
  ⟨⟨KzLaw.Acts.Z1500000438.«a6», "8", some 17⟩, ⟨KzLaw.Acts.Z1500000438.«a6», "3", some 2⟩⟩,
  ⟨⟨KzLaw.Acts.Z1500000438.«a6», "8", some 17⟩, ⟨KzLaw.Acts.Z1500000438.«a6», "4", some 8⟩⟩,
  ⟨⟨KzLaw.Acts.Z1500000438.«a6», "8-2", some 21⟩, ⟨KzLaw.Acts.Z1500000438.«a6», "3", some 2⟩⟩,
  ⟨⟨KzLaw.Acts.Z1500000438.«a7», "3", some 3⟩, ⟨KzLaw.Acts.Z1500000438.«a7», "1", some 0⟩⟩,
  ⟨⟨KzLaw.Acts.Z1500000438.«a7», "3", some 3⟩, ⟨KzLaw.Acts.Z1500000438.«a7», "2", some 1⟩⟩,
  ⟨⟨KzLaw.Acts.Z1500000438.«a10», "3/3", some 5⟩, ⟨KzLaw.Acts.Z1500000438.«a4», "3", some 5⟩⟩,
  ⟨⟨KzLaw.Acts.Z1500000438.«a11», "2-1", some 2⟩, ⟨KzLaw.Acts.Z1500000438.«a11», "2", some 1⟩⟩,
  ⟨⟨KzLaw.Acts.Z1500000438.«a12», "2-1", some 2⟩, ⟨KzLaw.Acts.Z1500000438.«a12», "2", some 1⟩⟩,
  ⟨⟨KzLaw.Acts.Z1500000438.«a13», "1", some 0⟩, ⟨KzLaw.Acts.Z1500000438.«a13», "4", some 4⟩⟩]
theorem r0_ok : r0.all Ref.ok = true := by decide +kernel

end KzLaw.Refs.Z1500000438.R0
