import KzLaw.Acts.Z1500000390.S0

namespace KzLaw.Refs.Z1500000390.R0
open KzLaw

noncomputable def r0 : List Ref := [
  ⟨⟨KzLaw.Acts.Z1500000390.«a9», "5/3", some 10⟩, ⟨KzLaw.Acts.Z1500000390.«a9», "4", some 3⟩⟩,
  ⟨⟨KzLaw.Acts.Z1500000390.«a19», "3", some 14⟩, ⟨KzLaw.Acts.Z1500000390.«a28», "1", some 0⟩⟩,
  ⟨⟨KzLaw.Acts.Z1500000390.«a19», "4", some 15⟩, ⟨KzLaw.Acts.Z1500000390.«a28», "1", some 0⟩⟩,
  ⟨⟨KzLaw.Acts.Z1500000390.«a20», "5", some 10⟩, ⟨KzLaw.Acts.Z1500000390.«a24», "", none⟩⟩,
  ⟨⟨KzLaw.Acts.Z1500000390.«a20», "5", some 10⟩, ⟨KzLaw.Acts.Z1500000390.«a25», "", none⟩⟩,
  ⟨⟨KzLaw.Acts.Z1500000390.«a20», "5", some 10⟩, ⟨KzLaw.Acts.Z1500000390.«a26», "", none⟩⟩]
theorem r0_ok : r0.all Ref.ok = true := by decide +kernel

end KzLaw.Refs.Z1500000390.R0
