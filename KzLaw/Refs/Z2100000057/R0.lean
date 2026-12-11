import KzLaw.Acts.Z2100000057.S0

namespace KzLaw.Refs.Z2100000057.R0
open KzLaw

noncomputable def r0 : List Ref := [
  ⟨⟨KzLaw.Acts.Z2100000057.«a2», "1", some 0⟩, ⟨KzLaw.Acts.Z2100000057.«a3», "", none⟩⟩,
  ⟨⟨KzLaw.Acts.Z2100000057.«a9», "1/1", some 1⟩, ⟨KzLaw.Acts.Z2100000057.«a3», "1/1", some 1⟩⟩,
  ⟨⟨KzLaw.Acts.Z2100000057.«a9», "1/1", some 1⟩, ⟨KzLaw.Acts.Z2100000057.«a3», "1/2", some 2⟩⟩,
  ⟨⟨KzLaw.Acts.Z2100000057.«a9», "1/1", some 1⟩, ⟨KzLaw.Acts.Z2100000057.«a3», "1/3", some 3⟩⟩,
  ⟨⟨KzLaw.Acts.Z2100000057.«a17», "3", some 2⟩, ⟨KzLaw.Acts.Z2100000057.«a3», "1/1", some 1⟩⟩,
  ⟨⟨KzLaw.Acts.Z2100000057.«a17», "3", some 2⟩, ⟨KzLaw.Acts.Z2100000057.«a3», "1/2", some 2⟩⟩,
  ⟨⟨KzLaw.Acts.Z2100000057.«a17», "3", some 2⟩, ⟨KzLaw.Acts.Z2100000057.«a3», "1/3", some 3⟩⟩]
theorem r0_ok : r0.all Ref.ok = true := by decide +kernel

end KzLaw.Refs.Z2100000057.R0
