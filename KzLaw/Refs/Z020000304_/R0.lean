import KzLaw.Acts.K1500000377.S0
import KzLaw.Acts.K2600000000.S0
import KzLaw.Acts.Z020000304_.S0
import KzLaw.Acts.Z1600000480.S0

namespace KzLaw.Refs.Z020000304_.R0
open KzLaw

noncomputable def r0 : List Ref := [
  ⟨⟨KzLaw.Acts.Z020000304_.«a14», "1/2", some 2⟩, ⟨KzLaw.Acts.K2600000000.«a5», "", none⟩⟩,
  ⟨⟨KzLaw.Acts.Z020000304_.«a22-2», "", none⟩, ⟨KzLaw.Acts.Z020000304_.«a18», "0/1-1", some 1⟩⟩,
  ⟨⟨KzLaw.Acts.Z020000304_.«a23-1», "1", some 0⟩, ⟨KzLaw.Acts.Z020000304_.«a18», "0/1-1", some 1⟩⟩,
  ⟨⟨KzLaw.Acts.Z020000304_.«a23-1», "6/1", some 6⟩, ⟨KzLaw.Acts.Z1600000480.«a35-1», "", none⟩⟩,
  ⟨⟨KzLaw.Acts.Z020000304_.«a23-1», "6/2", some 7⟩, ⟨KzLaw.Acts.Z020000304_.«a18», "0/1-1", some 1⟩⟩,
  ⟨⟨KzLaw.Acts.Z020000304_.«a23-1», "16", some 32⟩, ⟨KzLaw.Acts.Z020000304_.«a23-1», "10", some 23⟩⟩,
  ⟨⟨KzLaw.Acts.Z020000304_.«a23-1», "16", some 32⟩, ⟨KzLaw.Acts.Z020000304_.«a23-1», "18", some 39⟩⟩,
  ⟨⟨KzLaw.Acts.Z020000304_.«a23-1», "16", some 32⟩, ⟨KzLaw.Acts.Z020000304_.«a23-1», "9", some 22⟩⟩,
  ⟨⟨KzLaw.Acts.Z020000304_.«a23-1», "29", some 62⟩, ⟨KzLaw.Acts.Z020000304_.«a14», "", none⟩⟩,
  ⟨⟨KzLaw.Acts.Z020000304_.«a23-1», "29", some 62⟩, ⟨KzLaw.Acts.Z020000304_.«a23-1», "28", some 61⟩⟩,
  ⟨⟨KzLaw.Acts.Z020000304_.«a24», "0/5", some 4⟩, ⟨KzLaw.Acts.K1500000377.«a55», "", none⟩⟩]
theorem r0_ok : r0.all Ref.ok = true := by decide +kernel

end KzLaw.Refs.Z020000304_.R0
