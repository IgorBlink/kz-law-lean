import KzLaw.Acts.Z1500000372.S0

namespace KzLaw.Refs.Z1500000372.R0
open KzLaw

noncomputable def r0 : List Ref := [
  ⟨⟨KzLaw.Acts.Z1500000372.«a30», "2", some 1⟩, ⟨KzLaw.Acts.Z1500000372.«a29», "1", some 0⟩⟩,
  ⟨⟨KzLaw.Acts.Z1500000372.«a34», "5", some 15⟩, ⟨KzLaw.Acts.Z1500000372.«a18», "", none⟩⟩,
  ⟨⟨KzLaw.Acts.Z1500000372.«a36», "1", some 0⟩, ⟨KzLaw.Acts.Z1500000372.«a37», "", none⟩⟩]
theorem r0_ok : r0.all Ref.ok = true := by decide +kernel

end KzLaw.Refs.Z1500000372.R0
