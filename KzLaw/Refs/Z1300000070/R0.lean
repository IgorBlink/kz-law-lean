import KzLaw.Acts.Z1300000070.S0

namespace KzLaw.Refs.Z1300000070.R0
open KzLaw

noncomputable def r0 : List Ref := [
  ⟨⟨KzLaw.Acts.Z1300000070.«a9», "3/4", some 6⟩, ⟨KzLaw.Acts.Z1300000070.«a9», "3/5", some 7⟩⟩,
  ⟨⟨KzLaw.Acts.Z1300000070.«a15», "4", some 3⟩, ⟨KzLaw.Acts.Z1300000070.«a15», "4/4", some 7⟩⟩,
  ⟨⟨KzLaw.Acts.Z1300000070.«a15», "4", some 3⟩, ⟨KzLaw.Acts.Z1300000070.«a15», "4/5", some 8⟩⟩,
  ⟨⟨KzLaw.Acts.Z1300000070.«a15», "5", some 10⟩, ⟨KzLaw.Acts.Z1300000070.«a15», "4", some 3⟩⟩,
  ⟨⟨KzLaw.Acts.Z1300000070.«a16», "2", some 1⟩, ⟨KzLaw.Acts.Z1300000070.«a16», "1", some 0⟩⟩,
  ⟨⟨KzLaw.Acts.Z1300000070.«a16», "3", some 4⟩, ⟨KzLaw.Acts.Z1300000070.«a16», "1", some 0⟩⟩,
  ⟨⟨KzLaw.Acts.Z1300000070.«a16-1», "2", some 4⟩, ⟨KzLaw.Acts.Z1300000070.«a16-1», "1", some 0⟩⟩,
  ⟨⟨KzLaw.Acts.Z1300000070.«a16-1», "3", some 7⟩, ⟨KzLaw.Acts.Z1300000070.«a16-1», "1", some 0⟩⟩,
  ⟨⟨KzLaw.Acts.Z1300000070.«a17», "2", some 4⟩, ⟨KzLaw.Acts.Z1300000070.«a17», "4", some 9⟩⟩,
  ⟨⟨KzLaw.Acts.Z1300000070.«a17», "2", some 4⟩, ⟨KzLaw.Acts.Z1300000070.«a17», "2/3", some 7⟩⟩,
  ⟨⟨KzLaw.Acts.Z1300000070.«a24», "5", some 4⟩, ⟨KzLaw.Acts.Z1300000070.«a24», "1", some 0⟩⟩,
  ⟨⟨KzLaw.Acts.Z1300000070.«a24», "5", some 4⟩, ⟨KzLaw.Acts.Z1300000070.«a24», "4", some 3⟩⟩,
  ⟨⟨KzLaw.Acts.Z1300000070.«a48», "4", some 3⟩, ⟨KzLaw.Acts.Z1300000070.«a16», "1", some 0⟩⟩,
  ⟨⟨KzLaw.Acts.Z1300000070.«a50», "1", some 0⟩, ⟨KzLaw.Acts.Z1300000070.«a45», "", none⟩⟩,
  ⟨⟨KzLaw.Acts.Z1300000070.«a50», "1", some 0⟩, ⟨KzLaw.Acts.Z1300000070.«a46», "", none⟩⟩,
  ⟨⟨KzLaw.Acts.Z1300000070.«a50», "1", some 0⟩, ⟨KzLaw.Acts.Z1300000070.«a48», "", none⟩⟩,
  ⟨⟨KzLaw.Acts.Z1300000070.«a50», "1", some 0⟩, ⟨KzLaw.Acts.Z1300000070.«a49», "", none⟩⟩,
  ⟨⟨KzLaw.Acts.Z1300000070.«a50», "1", some 0⟩, ⟨KzLaw.Acts.Z1300000070.«a52», "", none⟩⟩,
  ⟨⟨KzLaw.Acts.Z1300000070.«a51», "2", some 1⟩, ⟨KzLaw.Acts.Z1300000070.«a48», "2", some 1⟩⟩,
  ⟨⟨KzLaw.Acts.Z1300000070.«a80», "1-1/1", some 2⟩, ⟨KzLaw.Acts.Z1300000070.«a23», "2/1", some 2⟩⟩,
  ⟨⟨KzLaw.Acts.Z1300000070.«a80», "1-1/2", some 3⟩, ⟨KzLaw.Acts.Z1300000070.«a66», "0/9-1", some 9⟩⟩,
  ⟨⟨KzLaw.Acts.Z1300000070.«a80», "1-1/3", some 4⟩, ⟨KzLaw.Acts.Z1300000070.«a66», "0/10", some 10⟩⟩,
  ⟨⟨KzLaw.Acts.Z1300000070.«a80», "1-1/4", some 5⟩, ⟨KzLaw.Acts.Z1300000070.«a67», "1/11-1", some 12⟩⟩]
theorem r0_ok : r0.all Ref.ok = true := by decide +kernel

end KzLaw.Refs.Z1300000070.R0
