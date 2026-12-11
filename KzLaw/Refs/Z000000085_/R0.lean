import KzLaw.Acts.K1500000414.S0
import KzLaw.Acts.Z000000085_.S0
import KzLaw.Acts.Z010000266_.S0

namespace KzLaw.Refs.Z000000085_.R0
open KzLaw

noncomputable def r0 : List Ref := [
  ⟨⟨KzLaw.Acts.Z000000085_.«a1-1», "4", some 3⟩, ⟨KzLaw.Acts.Z000000085_.«a1-1», "2", some 1⟩⟩,
  ⟨⟨KzLaw.Acts.Z000000085_.«a10», "6/6", some 12⟩, ⟨KzLaw.Acts.K1500000414.«a52», "1/9", some 11⟩⟩,
  ⟨⟨KzLaw.Acts.Z000000085_.«a10», "6/6", some 12⟩, ⟨KzLaw.Acts.K1500000414.«a52», "1/10", some 12⟩⟩,
  ⟨⟨KzLaw.Acts.Z000000085_.«a10», "6/6", some 12⟩, ⟨KzLaw.Acts.K1500000414.«a52», "1/11", some 13⟩⟩,
  ⟨⟨KzLaw.Acts.Z000000085_.«a10», "6/6", some 12⟩, ⟨KzLaw.Acts.K1500000414.«a52», "1/12", some 14⟩⟩,
  ⟨⟨KzLaw.Acts.Z000000085_.«a10», "6/6", some 12⟩, ⟨KzLaw.Acts.K1500000414.«a52», "1/15", some 17⟩⟩,
  ⟨⟨KzLaw.Acts.Z000000085_.«a10», "6/6", some 12⟩, ⟨KzLaw.Acts.K1500000414.«a52», "1/16", some 18⟩⟩,
  ⟨⟨KzLaw.Acts.Z000000085_.«a10», "6/6", some 12⟩, ⟨KzLaw.Acts.K1500000414.«a52», "1/17", some 19⟩⟩,
  ⟨⟨KzLaw.Acts.Z000000085_.«a10-1», "2/1", some 7⟩, ⟨KzLaw.Acts.Z000000085_.«a10», "6", some 5⟩⟩,
  ⟨⟨KzLaw.Acts.Z000000085_.«a15-1», "3", some 2⟩, ⟨KzLaw.Acts.Z000000085_.«a15-2», "", none⟩⟩,
  ⟨⟨KzLaw.Acts.Z000000085_.«a17-1», "3", some 2⟩, ⟨KzLaw.Acts.Z010000266_.«a33», "1-1", some 4⟩⟩,
  ⟨⟨KzLaw.Acts.Z000000085_.«a20», "5/1", some 5⟩, ⟨KzLaw.Acts.Z000000085_.«a8», "4", some 3⟩⟩]
theorem r0_ok : r0.all Ref.ok = true := by decide +kernel

end KzLaw.Refs.Z000000085_.R0
