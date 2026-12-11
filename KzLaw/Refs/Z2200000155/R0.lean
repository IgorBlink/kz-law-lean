import KzLaw.Acts.K2600000000.S0
import KzLaw.Acts.Z2200000155.S0

namespace KzLaw.Refs.Z2200000155.R0
open KzLaw

noncomputable def r0 : List Ref := [
  ⟨⟨KzLaw.Acts.Z2200000155.«a9», "0/16", some 15⟩, ⟨KzLaw.Acts.K2600000000.«a72», "4", some 3⟩⟩,
  ⟨⟨KzLaw.Acts.Z2200000155.«a18», "1/3", some 3⟩, ⟨KzLaw.Acts.Z2200000155.«a18», "2", some 4⟩⟩,
  ⟨⟨KzLaw.Acts.Z2200000155.«a19», "1", some 0⟩, ⟨KzLaw.Acts.Z2200000155.«a18», "4", some 11⟩⟩,
  ⟨⟨KzLaw.Acts.Z2200000155.«a24», "2", some 8⟩, ⟨KzLaw.Acts.Z2200000155.«a11», "", none⟩⟩,
  ⟨⟨KzLaw.Acts.Z2200000155.«a25», "3", some 2⟩, ⟨KzLaw.Acts.Z2200000155.«a25», "1", some 0⟩⟩,
  ⟨⟨KzLaw.Acts.Z2200000155.«a48», "2", some 1⟩, ⟨KzLaw.Acts.Z2200000155.«a11», "1/3", some 3⟩⟩]
theorem r0_ok : r0.all Ref.ok = true := by decide +kernel

end KzLaw.Refs.Z2200000155.R0
