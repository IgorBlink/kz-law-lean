import KzLaw.Acts.Z1900000293.S0

namespace KzLaw.Refs.Z1900000293.R0
open KzLaw

noncomputable def r0 : List Ref := [
  ⟨⟨KzLaw.Acts.Z1900000293.«a7», "2", some 22⟩, ⟨KzLaw.Acts.Z1900000293.«a7», "1", some 0⟩⟩,
  ⟨⟨KzLaw.Acts.Z1900000293.«a20», "", none⟩, ⟨KzLaw.Acts.Z1900000293.«a8», "3/2", some 4⟩⟩]
theorem r0_ok : r0.all Ref.ok = true := by decide +kernel

end KzLaw.Refs.Z1900000293.R0
