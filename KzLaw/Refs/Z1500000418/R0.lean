import KzLaw.Acts.Z1500000418.S0

namespace KzLaw.Refs.Z1500000418.R0
open KzLaw

noncomputable def r0 : List Ref := [
  ⟨⟨KzLaw.Acts.Z1500000418.«a4», "4", some 6⟩, ⟨KzLaw.Acts.Z1500000418.«a39-1», "", none⟩⟩,
  ⟨⟨KzLaw.Acts.Z1500000418.«a7-2», "4", some 14⟩, ⟨KzLaw.Acts.Z1500000418.«a7-2», "2", some 12⟩⟩,
  ⟨⟨KzLaw.Acts.Z1500000418.«a7-3», "4", some 8⟩, ⟨KzLaw.Acts.Z1500000418.«a7-3», "2", some 6⟩⟩,
  ⟨⟨KzLaw.Acts.Z1500000418.«a7-5», "2", some 7⟩, ⟨KzLaw.Acts.Z1500000418.«a7-2», "1/2", some 2⟩⟩,
  ⟨⟨KzLaw.Acts.Z1500000418.«a11», "2/1", some 2⟩, ⟨KzLaw.Acts.Z1500000418.«a61», "", none⟩⟩,
  ⟨⟨KzLaw.Acts.Z1500000418.«a13», "2", some 24⟩, ⟨KzLaw.Acts.Z1500000418.«a13», "1", some 0⟩⟩,
  ⟨⟨KzLaw.Acts.Z1500000418.«a14», "2", some 25⟩, ⟨KzLaw.Acts.Z1500000418.«a14», "1", some 0⟩⟩,
  ⟨⟨KzLaw.Acts.Z1500000418.«a17», "1/2", some 2⟩, ⟨KzLaw.Acts.Z1500000418.«a17», "1/1", some 1⟩⟩,
  ⟨⟨KzLaw.Acts.Z1500000418.«a18-1», "", none⟩, ⟨KzLaw.Acts.Z1500000418.«a36», "6", some 6⟩⟩,
  ⟨⟨KzLaw.Acts.Z1500000418.«a30-1», "2", some 1⟩, ⟨KzLaw.Acts.Z1500000418.«a30-1», "1", some 0⟩⟩,
  ⟨⟨KzLaw.Acts.Z1500000418.«a39-1», "", none⟩, ⟨KzLaw.Acts.Z1500000418.«a39», "", none⟩⟩,
  ⟨⟨KzLaw.Acts.Z1500000418.«a64», "", none⟩, ⟨KzLaw.Acts.Z1500000418.«a64-2», "", none⟩⟩,
  ⟨⟨KzLaw.Acts.Z1500000418.«a64-2», "4/1", some 21⟩, ⟨KzLaw.Acts.Z1500000418.«a64-2», "8", some 46⟩⟩,
  ⟨⟨KzLaw.Acts.Z1500000418.«a64-2», "5", some 25⟩, ⟨KzLaw.Acts.Z1500000418.«a64-2», "8", some 46⟩⟩,
  ⟨⟨KzLaw.Acts.Z1500000418.«a64-2», "16", some 72⟩, ⟨KzLaw.Acts.Z1500000418.«a64-2», "3/6", some 19⟩⟩]
theorem r0_ok : r0.all Ref.ok = true := by decide +kernel

end KzLaw.Refs.Z1500000418.R0
