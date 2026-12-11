import KzLaw.Acts.Z1600000495.S0

namespace KzLaw.Refs.Z1600000495.R0
open KzLaw

noncomputable def r0 : List Ref := [
  ⟨⟨KzLaw.Acts.Z1600000495.«a18», "", none⟩, ⟨KzLaw.Acts.Z1600000495.«a5», "2", some 4⟩⟩,
  ⟨⟨KzLaw.Acts.Z1600000495.«a18», "", none⟩, ⟨KzLaw.Acts.Z1600000495.«a5», "4", some 6⟩⟩]
theorem r0_ok : r0.all Ref.ok = true := by decide +kernel

end KzLaw.Refs.Z1600000495.R0
