import KzLaw.Acts.Z1200000528.S0

namespace KzLaw.Refs.Z1200000528.R0
open KzLaw

noncomputable def r0 : List Ref := [
  ⟨⟨KzLaw.Acts.Z1200000528.«a11», "2", some 3⟩, ⟨KzLaw.Acts.Z1200000528.«a11», "1/1", some 1⟩⟩,
  ⟨⟨KzLaw.Acts.Z1200000528.«a11», "2", some 3⟩, ⟨KzLaw.Acts.Z1200000528.«a11», "1/2", some 2⟩⟩,
  ⟨⟨KzLaw.Acts.Z1200000528.«a11», "3", some 4⟩, ⟨KzLaw.Acts.Z1200000528.«a11», "1", some 0⟩⟩,
  ⟨⟨KzLaw.Acts.Z1200000528.«a13», "", none⟩, ⟨KzLaw.Acts.Z1200000528.«a5», "0/1", some 0⟩⟩,
  ⟨⟨KzLaw.Acts.Z1200000528.«a13», "", none⟩, ⟨KzLaw.Acts.Z1200000528.«a5», "0/2", some 1⟩⟩,
  ⟨⟨KzLaw.Acts.Z1200000528.«a13», "", none⟩, ⟨KzLaw.Acts.Z1200000528.«a5», "0/3", some 2⟩⟩,
  ⟨⟨KzLaw.Acts.Z1200000528.«a13», "", none⟩, ⟨KzLaw.Acts.Z1200000528.«a5», "0/4", some 3⟩⟩,
  ⟨⟨KzLaw.Acts.Z1200000528.«a13», "", none⟩, ⟨KzLaw.Acts.Z1200000528.«a5», "0/5", some 4⟩⟩,
  ⟨⟨KzLaw.Acts.Z1200000528.«a27», "4", some 3⟩, ⟨KzLaw.Acts.Z1200000528.«a27», "2", some 1⟩⟩,
  ⟨⟨KzLaw.Acts.Z1200000528.«a32», "3", some 5⟩, ⟨KzLaw.Acts.Z1200000528.«a32», "1", some 0⟩⟩,
  ⟨⟨KzLaw.Acts.Z1200000528.«a32», "3", some 5⟩, ⟨KzLaw.Acts.Z1200000528.«a32», "2", some 4⟩⟩,
  ⟨⟨KzLaw.Acts.Z1200000528.«a32», "6", some 8⟩, ⟨KzLaw.Acts.Z1200000528.«a32», "5", some 7⟩⟩,
  ⟨⟨KzLaw.Acts.Z1200000528.«a34», "2", some 1⟩, ⟨KzLaw.Acts.Z1200000528.«a34», "1", some 0⟩⟩,
  ⟨⟨KzLaw.Acts.Z1200000528.«a34», "3", some 2⟩, ⟨KzLaw.Acts.Z1200000528.«a34», "1", some 0⟩⟩]
theorem r0_ok : r0.all Ref.ok = true := by decide +kernel

end KzLaw.Refs.Z1200000528.R0
