import KzLaw.Acts.Z1300000129.S0

namespace KzLaw.Refs.Z1300000129.R0
open KzLaw

noncomputable def r0 : List Ref := [
  ⟨⟨KzLaw.Acts.Z1300000129.«a6», "2", some 1⟩, ⟨KzLaw.Acts.Z1300000129.«a6», "1", some 0⟩⟩,
  ⟨⟨KzLaw.Acts.Z1300000129.«a6», "5", some 11⟩, ⟨KzLaw.Acts.Z1300000129.«a6», "1", some 0⟩⟩,
  ⟨⟨KzLaw.Acts.Z1300000129.«a6», "7", some 13⟩, ⟨KzLaw.Acts.Z1300000129.«a6», "1", some 0⟩⟩,
  ⟨⟨KzLaw.Acts.Z1300000129.«a7», "2", some 1⟩, ⟨KzLaw.Acts.Z1300000129.«a7», "1", some 0⟩⟩,
  ⟨⟨KzLaw.Acts.Z1300000129.«a19», "3/5", some 8⟩, ⟨KzLaw.Acts.Z1300000129.«a29», "2", some 1⟩⟩,
  ⟨⟨KzLaw.Acts.Z1300000129.«a29», "2", some 1⟩, ⟨KzLaw.Acts.Z1300000129.«a4», "2", some 11⟩⟩,
  ⟨⟨KzLaw.Acts.Z1300000129.«a29», "3", some 5⟩, ⟨KzLaw.Acts.Z1300000129.«a29», "2", some 1⟩⟩]
theorem r0_ok : r0.all Ref.ok = true := by decide +kernel

end KzLaw.Refs.Z1300000129.R0
