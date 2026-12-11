import KzLaw.Acts.Z2200000166.S0

namespace KzLaw.Refs.Z2200000166.R0
open KzLaw

noncomputable def r0 : List Ref := [
  ⟨⟨KzLaw.Acts.Z2200000166.«a32», "1/2", some 2⟩, ⟨KzLaw.Acts.Z2200000166.«a21», "", none⟩⟩,
  ⟨⟨KzLaw.Acts.Z2200000166.«a32», "1/2", some 2⟩, ⟨KzLaw.Acts.Z2200000166.«a22», "", none⟩⟩,
  ⟨⟨KzLaw.Acts.Z2200000166.«a32», "1/2", some 2⟩, ⟨KzLaw.Acts.Z2200000166.«a23», "", none⟩⟩,
  ⟨⟨KzLaw.Acts.Z2200000166.«a32», "1/2", some 2⟩, ⟨KzLaw.Acts.Z2200000166.«a24», "", none⟩⟩,
  ⟨⟨KzLaw.Acts.Z2200000166.«a32», "1/2", some 2⟩, ⟨KzLaw.Acts.Z2200000166.«a25», "", none⟩⟩,
  ⟨⟨KzLaw.Acts.Z2200000166.«a32», "1/2", some 2⟩, ⟨KzLaw.Acts.Z2200000166.«a26», "", none⟩⟩]
theorem r0_ok : r0.all Ref.ok = true := by decide +kernel

end KzLaw.Refs.Z2200000166.R0
