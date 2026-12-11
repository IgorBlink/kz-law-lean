import KzLaw.Acts.K940001000_.S0
import KzLaw.Acts.Z1800000133.S0

namespace KzLaw.Refs.Z1800000133.R0
open KzLaw

noncomputable def r0 : List Ref := [
  ⟨⟨KzLaw.Acts.Z1800000133.«a1», "0/8", some 7⟩, ⟨KzLaw.Acts.Z1800000133.«a14», "2", some 7⟩⟩,
  ⟨⟨KzLaw.Acts.Z1800000133.«a11», "4/2", some 5⟩, ⟨KzLaw.Acts.Z1800000133.«a15», "2", some 17⟩⟩,
  ⟨⟨KzLaw.Acts.Z1800000133.«a14», "2", some 7⟩, ⟨KzLaw.Acts.Z1800000133.«a14», "1/2", some 2⟩⟩,
  ⟨⟨KzLaw.Acts.Z1800000133.«a14», "2", some 7⟩, ⟨KzLaw.Acts.Z1800000133.«a14», "1/3", some 3⟩⟩,
  ⟨⟨KzLaw.Acts.Z1800000133.«a14», "2", some 7⟩, ⟨KzLaw.Acts.Z1800000133.«a14», "1/6", some 6⟩⟩,
  ⟨⟨KzLaw.Acts.Z1800000133.«a14», "4", some 9⟩, ⟨KzLaw.Acts.Z1800000133.«a14», "3", some 8⟩⟩,
  ⟨⟨KzLaw.Acts.Z1800000133.«a16», "6/4", some 11⟩, ⟨KzLaw.Acts.K940001000_.«a49», "", none⟩⟩,
  ⟨⟨KzLaw.Acts.Z1800000133.«a17», "1/6", some 6⟩, ⟨KzLaw.Acts.Z1800000133.«a18», "3", some 9⟩⟩,
  ⟨⟨KzLaw.Acts.Z1800000133.«a18», "3", some 9⟩, ⟨KzLaw.Acts.Z1800000133.«a18», "2", some 3⟩⟩,
  ⟨⟨KzLaw.Acts.Z1800000133.«a19», "3", some 5⟩, ⟨KzLaw.Acts.Z1800000133.«a25», "4", some 10⟩⟩,
  ⟨⟨KzLaw.Acts.Z1800000133.«a22», "2", some 1⟩, ⟨KzLaw.Acts.Z1800000133.«a22», "1", some 0⟩⟩,
  ⟨⟨KzLaw.Acts.Z1800000133.«a25», "4/2", some 12⟩, ⟨KzLaw.Acts.Z1800000133.«a25», "1/2", some 2⟩⟩,
  ⟨⟨KzLaw.Acts.Z1800000133.«a29», "4", some 3⟩, ⟨KzLaw.Acts.Z1800000133.«a16», "6", some 7⟩⟩,
  ⟨⟨KzLaw.Acts.Z1800000133.«a33», "1", some 0⟩, ⟨KzLaw.Acts.Z1800000133.«a30», "0/3", some 3⟩⟩]
theorem r0_ok : r0.all Ref.ok = true := by decide +kernel

end KzLaw.Refs.Z1800000133.R0
