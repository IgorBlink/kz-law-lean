import KzLaw.Acts.Z1300000088.S0
import KzLaw.Acts.Z1300000094.S0

namespace KzLaw.Refs.Z1300000088.R0
open KzLaw

noncomputable def r0 : List Ref := [
  ⟨⟨KzLaw.Acts.Z1300000088.«a4», "1/5", some 7⟩, ⟨KzLaw.Acts.Z1300000088.«a15», "", none⟩⟩,
  ⟨⟨KzLaw.Acts.Z1300000088.«a13», "2", some 1⟩, ⟨KzLaw.Acts.Z1300000088.«a15», "", none⟩⟩,
  ⟨⟨KzLaw.Acts.Z1300000088.«a15», "4", some 3⟩, ⟨KzLaw.Acts.Z1300000088.«a15», "3", some 2⟩⟩,
  ⟨⟨KzLaw.Acts.Z1300000088.«a19-1», "2/6", some 7⟩, ⟨KzLaw.Acts.Z1300000094.«a8», "", none⟩⟩,
  ⟨⟨KzLaw.Acts.Z1300000088.«a19-1», "4", some 9⟩, ⟨KzLaw.Acts.Z1300000088.«a19-1», "2", some 1⟩⟩,
  ⟨⟨KzLaw.Acts.Z1300000088.«a27-2», "5", some 15⟩, ⟨KzLaw.Acts.Z1300000088.«a27-1», "6/1", some 15⟩⟩,
  ⟨⟨KzLaw.Acts.Z1300000088.«a27-2», "6", some 16⟩, ⟨KzLaw.Acts.Z1300000088.«a27-1», "6/1", some 15⟩⟩,
  ⟨⟨KzLaw.Acts.Z1300000088.«a27-2», "6", some 16⟩, ⟨KzLaw.Acts.Z1300000088.«a27-2», "4", some 12⟩⟩]
theorem r0_ok : r0.all Ref.ok = true := by decide +kernel

end KzLaw.Refs.Z1300000088.R0
