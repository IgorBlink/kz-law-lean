import KzLaw.Acts.Z1900000212.S0

namespace KzLaw.Refs.Z1900000212.R0
open KzLaw

noncomputable def r0 : List Ref := [
  ⟨⟨KzLaw.Acts.Z1900000212.«a5», "0/10", some 10⟩, ⟨KzLaw.Acts.Z1900000212.«a18», "", none⟩⟩,
  ⟨⟨KzLaw.Acts.Z1900000212.«a7», "5-1", some 9⟩, ⟨KzLaw.Acts.Z1900000212.«a7», "6/4", some 14⟩⟩,
  ⟨⟨KzLaw.Acts.Z1900000212.«a7», "6/2", some 12⟩, ⟨KzLaw.Acts.Z1900000212.«a7», "4", some 3⟩⟩,
  ⟨⟨KzLaw.Acts.Z1900000212.«a7», "6/3", some 13⟩, ⟨KzLaw.Acts.Z1900000212.«a9», "3", some 2⟩⟩,
  ⟨⟨KzLaw.Acts.Z1900000212.«a7», "6/3", some 13⟩, ⟨KzLaw.Acts.Z1900000212.«a9», "5", some 5⟩⟩,
  ⟨⟨KzLaw.Acts.Z1900000212.«a12», "1/5", some 7⟩, ⟨KzLaw.Acts.Z1900000212.«a18», "", none⟩⟩,
  ⟨⟨KzLaw.Acts.Z1900000212.«a12», "2", some 9⟩, ⟨KzLaw.Acts.Z1900000212.«a10», "1", some 0⟩⟩,
  ⟨⟨KzLaw.Acts.Z1900000212.«a12», "4", some 14⟩, ⟨KzLaw.Acts.Z1900000212.«a12», "3", some 10⟩⟩,
  ⟨⟨KzLaw.Acts.Z1900000212.«a12», "5", some 15⟩, ⟨KzLaw.Acts.Z1900000212.«a12», "3/1", some 11⟩⟩,
  ⟨⟨KzLaw.Acts.Z1900000212.«a13», "4/2", some 9⟩, ⟨KzLaw.Acts.Z1900000212.«a12», "5", some 15⟩⟩,
  ⟨⟨KzLaw.Acts.Z1900000212.«a13», "5/3", some 15⟩, ⟨KzLaw.Acts.Z1900000212.«a18», "", none⟩⟩,
  ⟨⟨KzLaw.Acts.Z1900000212.«a16», "2", some 1⟩, ⟨KzLaw.Acts.Z1900000212.«a13», "5", some 12⟩⟩]
theorem r0_ok : r0.all Ref.ok = true := by decide +kernel

end KzLaw.Refs.Z1900000212.R0
