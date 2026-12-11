import KzLaw.Acts.K940001000_.S0
import KzLaw.Acts.Z040000567_.S0
import KzLaw.Acts.Z2300000018.S0

namespace KzLaw.Refs.Z2300000018.R0
open KzLaw

noncomputable def r0 : List Ref := [
  ⟨⟨KzLaw.Acts.Z2300000018.«a9», "3/2", some 4⟩, ⟨KzLaw.Acts.Z2300000018.«a11», "", none⟩⟩,
  ⟨⟨KzLaw.Acts.Z2300000018.«a9», "4/4", some 9⟩, ⟨KzLaw.Acts.Z040000567_.«a41-1», "", none⟩⟩,
  ⟨⟨KzLaw.Acts.Z2300000018.«a14», "2", some 1⟩, ⟨KzLaw.Acts.Z040000567_.«a41-1», "", none⟩⟩,
  ⟨⟨KzLaw.Acts.Z2300000018.«a17», "1", some 0⟩, ⟨KzLaw.Acts.Z2300000018.«a16», "", none⟩⟩,
  ⟨⟨KzLaw.Acts.Z2300000018.«a18», "2", some 4⟩, ⟨KzLaw.Acts.K940001000_.«a145», "", none⟩⟩,
  ⟨⟨KzLaw.Acts.Z2300000018.«a24», "", none⟩, ⟨KzLaw.Acts.Z2300000018.«a9», "", none⟩⟩]
theorem r0_ok : r0.all Ref.ok = true := by decide +kernel

end KzLaw.Refs.Z2300000018.R0
