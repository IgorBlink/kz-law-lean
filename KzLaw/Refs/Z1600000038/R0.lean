import KzLaw.Acts.K1400000226.S0
import KzLaw.Acts.K1400000234.S0
import KzLaw.Acts.Z1600000038.S0

namespace KzLaw.Refs.Z1600000038.R0
open KzLaw

noncomputable def r0 : List Ref := [
  ⟨⟨KzLaw.Acts.Z1600000038.«a4», "2", some 1⟩, ⟨KzLaw.Acts.Z1600000038.«a4», "1", some 0⟩⟩,
  ⟨⟨KzLaw.Acts.Z1600000038.«a4», "3", some 5⟩, ⟨KzLaw.Acts.Z1600000038.«a4», "1", some 0⟩⟩,
  ⟨⟨KzLaw.Acts.Z1600000038.«a6», "2", some 5⟩, ⟨KzLaw.Acts.Z1600000038.«a6», "1", some 0⟩⟩,
  ⟨⟨KzLaw.Acts.Z1600000038.«a7», "", none⟩, ⟨KzLaw.Acts.Z1600000038.«a11», "", none⟩⟩,
  ⟨⟨KzLaw.Acts.Z1600000038.«a13», "2", some 5⟩, ⟨KzLaw.Acts.Z1600000038.«a13», "1", some 0⟩⟩,
  ⟨⟨KzLaw.Acts.Z1600000038.«a13», "3", some 6⟩, ⟨KzLaw.Acts.Z1600000038.«a6», "", none⟩⟩,
  ⟨⟨KzLaw.Acts.Z1600000038.«a13», "4", some 7⟩, ⟨KzLaw.Acts.Z1600000038.«a9», "2/9", some 10⟩⟩,
  ⟨⟨KzLaw.Acts.Z1600000038.«a15», "2", some 3⟩, ⟨KzLaw.Acts.K1400000226.«a44», "", none⟩⟩,
  ⟨⟨KzLaw.Acts.Z1600000038.«a15», "2", some 3⟩, ⟨KzLaw.Acts.Z1600000038.«a15», "1", some 0⟩⟩,
  ⟨⟨KzLaw.Acts.Z1600000038.«a17», "1/3", some 3⟩, ⟨KzLaw.Acts.K1400000226.«a73», "", none⟩⟩,
  ⟨⟨KzLaw.Acts.Z1600000038.«a17», "1/4", some 4⟩, ⟨KzLaw.Acts.K1400000226.«a73», "", none⟩⟩,
  ⟨⟨KzLaw.Acts.Z1600000038.«a17», "4", some 8⟩, ⟨KzLaw.Acts.Z1600000038.«a15», "", none⟩⟩,
  ⟨⟨KzLaw.Acts.Z1600000038.«a17», "5", some 9⟩, ⟨KzLaw.Acts.Z1600000038.«a17», "1/4", some 4⟩⟩,
  ⟨⟨KzLaw.Acts.Z1600000038.«a17», "5", some 9⟩, ⟨KzLaw.Acts.Z1600000038.«a17», "1/5", some 5⟩⟩,
  ⟨⟨KzLaw.Acts.Z1600000038.«a19», "2/2", some 5⟩, ⟨KzLaw.Acts.K1400000226.«a84», "1", some 0⟩⟩,
  ⟨⟨KzLaw.Acts.Z1600000038.«a19», "3", some 6⟩, ⟨KzLaw.Acts.K1400000234.«a69», "", none⟩⟩,
  ⟨⟨KzLaw.Acts.Z1600000038.«a19», "3", some 6⟩, ⟨KzLaw.Acts.K1400000234.«a169», "", none⟩⟩,
  ⟨⟨KzLaw.Acts.Z1600000038.«a19», "3", some 6⟩, ⟨KzLaw.Acts.K1400000234.«a174», "", none⟩⟩,
  ⟨⟨KzLaw.Acts.Z1600000038.«a19», "4", some 7⟩, ⟨KzLaw.Acts.Z1600000038.«a19», "3", some 6⟩⟩]
theorem r0_ok : r0.all Ref.ok = true := by decide +kernel

end KzLaw.Refs.Z1600000038.R0
