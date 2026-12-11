import KzLaw.Acts.Z1800000169.S0

namespace KzLaw.Refs.Z1800000169.R0
open KzLaw

noncomputable def r0 : List Ref := [
  ⟨⟨KzLaw.Acts.Z1800000169.«a11», "", none⟩, ⟨KzLaw.Acts.Z1800000169.«a10», "", none⟩⟩,
  ⟨⟨KzLaw.Acts.Z1800000169.«a12», "", none⟩, ⟨KzLaw.Acts.Z1800000169.«a11», "", none⟩⟩,
  ⟨⟨KzLaw.Acts.Z1800000169.«a13», "", none⟩, ⟨KzLaw.Acts.Z1800000169.«a12», "", none⟩⟩,
  ⟨⟨KzLaw.Acts.Z1800000169.«a14», "", none⟩, ⟨KzLaw.Acts.Z1800000169.«a13», "", none⟩⟩]
theorem r0_ok : r0.all Ref.ok = true := by decide +kernel

end KzLaw.Refs.Z1800000169.R0
