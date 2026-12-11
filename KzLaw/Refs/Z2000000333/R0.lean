import KzLaw.Acts.Z2000000333.S0

namespace KzLaw.Refs.Z2000000333.R0
open KzLaw

noncomputable def r0 : List Ref := [
  ⟨⟨KzLaw.Acts.Z2000000333.«a5», "1/3", some 3⟩, ⟨KzLaw.Acts.Z2000000333.«a15», "", none⟩⟩,
  ⟨⟨KzLaw.Acts.Z2000000333.«a5», "2/5", some 17⟩, ⟨KzLaw.Acts.Z2000000333.«a17», "", none⟩⟩,
  ⟨⟨KzLaw.Acts.Z2000000333.«a5», "2/5", some 17⟩, ⟨KzLaw.Acts.Z2000000333.«a18», "", none⟩⟩,
  ⟨⟨KzLaw.Acts.Z2000000333.«a8», "3/1", some 6⟩, ⟨KzLaw.Acts.Z2000000333.«a11», "", none⟩⟩,
  ⟨⟨KzLaw.Acts.Z2000000333.«a8», "3/1", some 6⟩, ⟨KzLaw.Acts.Z2000000333.«a13», "", none⟩⟩,
  ⟨⟨KzLaw.Acts.Z2000000333.«a8», "3/2", some 7⟩, ⟨KzLaw.Acts.Z2000000333.«a11», "", none⟩⟩,
  ⟨⟨KzLaw.Acts.Z2000000333.«a8», "3/2", some 7⟩, ⟨KzLaw.Acts.Z2000000333.«a13», "", none⟩⟩,
  ⟨⟨KzLaw.Acts.Z2000000333.«a8», "3/4", some 9⟩, ⟨KzLaw.Acts.Z2000000333.«a11», "", none⟩⟩,
  ⟨⟨KzLaw.Acts.Z2000000333.«a8», "3/4", some 9⟩, ⟨KzLaw.Acts.Z2000000333.«a13», "", none⟩⟩,
  ⟨⟨KzLaw.Acts.Z2000000333.«a8», "3/7", some 12⟩, ⟨KzLaw.Acts.Z2000000333.«a17», "", none⟩⟩,
  ⟨⟨KzLaw.Acts.Z2000000333.«a8», "3/7", some 12⟩, ⟨KzLaw.Acts.Z2000000333.«a18», "", none⟩⟩,
  ⟨⟨KzLaw.Acts.Z2000000333.«a8», "3/8", some 13⟩, ⟨KzLaw.Acts.Z2000000333.«a17», "", none⟩⟩,
  ⟨⟨KzLaw.Acts.Z2000000333.«a8», "3/8", some 13⟩, ⟨KzLaw.Acts.Z2000000333.«a18», "", none⟩⟩,
  ⟨⟨KzLaw.Acts.Z2000000333.«a9», "1", some 0⟩, ⟨KzLaw.Acts.Z2000000333.«a9», "5", some 4⟩⟩,
  ⟨⟨KzLaw.Acts.Z2000000333.«a11», "1/2", some 2⟩, ⟨KzLaw.Acts.Z2000000333.«a14», "", none⟩⟩,
  ⟨⟨KzLaw.Acts.Z2000000333.«a13», "1/3", some 3⟩, ⟨KzLaw.Acts.Z2000000333.«a14», "", none⟩⟩,
  ⟨⟨KzLaw.Acts.Z2000000333.«a14», "1/2", some 2⟩, ⟨KzLaw.Acts.Z2000000333.«a5», "6", some 35⟩⟩,
  ⟨⟨KzLaw.Acts.Z2000000333.«a14», "1/4", some 4⟩, ⟨KzLaw.Acts.Z2000000333.«a10», "", none⟩⟩,
  ⟨⟨KzLaw.Acts.Z2000000333.«a14», "1/4", some 4⟩, ⟨KzLaw.Acts.Z2000000333.«a12», "", none⟩⟩,
  ⟨⟨KzLaw.Acts.Z2000000333.«a14», "1/8", some 8⟩, ⟨KzLaw.Acts.Z2000000333.«a9», "5", some 4⟩⟩,
  ⟨⟨KzLaw.Acts.Z2000000333.«a14», "1/8", some 8⟩, ⟨KzLaw.Acts.Z2000000333.«a9», "6", some 11⟩⟩,
  ⟨⟨KzLaw.Acts.Z2000000333.«a15», "1/1", some 1⟩, ⟨KzLaw.Acts.Z2000000333.«a11», "", none⟩⟩,
  ⟨⟨KzLaw.Acts.Z2000000333.«a15», "1/1", some 1⟩, ⟨KzLaw.Acts.Z2000000333.«a13», "", none⟩⟩,
  ⟨⟨KzLaw.Acts.Z2000000333.«a17», "3", some 2⟩, ⟨KzLaw.Acts.Z2000000333.«a18», "", none⟩⟩,
  ⟨⟨KzLaw.Acts.Z2000000333.«a18», "1/4", some 4⟩, ⟨KzLaw.Acts.Z2000000333.«a17», "3", some 2⟩⟩]
theorem r0_ok : r0.all Ref.ok = true := by decide +kernel

end KzLaw.Refs.Z2000000333.R0
