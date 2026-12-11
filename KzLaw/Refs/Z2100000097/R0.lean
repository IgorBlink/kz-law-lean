import KzLaw.Acts.Z2100000097.S0

namespace KzLaw.Refs.Z2100000097.R0
open KzLaw

noncomputable def r0 : List Ref := [
  ⟨⟨KzLaw.Acts.Z2100000097.«a15», "3", some 10⟩, ⟨KzLaw.Acts.Z2100000097.«a15», "2", some 6⟩⟩,
  ⟨⟨KzLaw.Acts.Z2100000097.«a15», "3", some 10⟩, ⟨KzLaw.Acts.Z2100000097.«a15», "1/4", some 4⟩⟩,
  ⟨⟨KzLaw.Acts.Z2100000097.«a30», "1", some 0⟩, ⟨KzLaw.Acts.Z2100000097.«a7», "0/2", some 1⟩⟩,
  ⟨⟨KzLaw.Acts.Z2100000097.«a30», "2", some 1⟩, ⟨KzLaw.Acts.Z2100000097.«a18», "3", some 2⟩⟩,
  ⟨⟨KzLaw.Acts.Z2100000097.«a30», "5", some 6⟩, ⟨KzLaw.Acts.Z2100000097.«a30», "3", some 4⟩⟩,
  ⟨⟨KzLaw.Acts.Z2100000097.«a30», "5", some 6⟩, ⟨KzLaw.Acts.Z2100000097.«a30», "4", some 5⟩⟩,
  ⟨⟨KzLaw.Acts.Z2100000097.«a31», "0/1", some 0⟩, ⟨KzLaw.Acts.Z2100000097.«a21», "1/2", some 2⟩⟩,
  ⟨⟨KzLaw.Acts.Z2100000097.«a31», "0/2", some 1⟩, ⟨KzLaw.Acts.Z2100000097.«a18», "7", some 6⟩⟩,
  ⟨⟨KzLaw.Acts.Z2100000097.«a31», "0/3", some 2⟩, ⟨KzLaw.Acts.Z2100000097.«a18», "8", some 7⟩⟩]
theorem r0_ok : r0.all Ref.ok = true := by decide +kernel

end KzLaw.Refs.Z2100000097.R0
