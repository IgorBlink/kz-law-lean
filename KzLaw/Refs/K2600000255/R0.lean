import KzLaw.Acts.K2600000255.S0

namespace KzLaw.Refs.K2600000255.R0
open KzLaw

noncomputable def r0 : List Ref := [
  ⟨⟨KzLaw.Acts.K2600000255.«a39», "1", some 0⟩, ⟨KzLaw.Acts.K2600000255.«a39», "2", some 1⟩⟩,
  ⟨⟨KzLaw.Acts.K2600000255.«a48», "5", some 4⟩, ⟨KzLaw.Acts.K2600000255.«a48», "6", some 5⟩⟩,
  ⟨⟨KzLaw.Acts.K2600000255.«a50», "5", some 12⟩, ⟨KzLaw.Acts.K2600000255.«a50», "3", some 2⟩⟩,
  ⟨⟨KzLaw.Acts.K2600000255.«a50», "5", some 12⟩, ⟨KzLaw.Acts.K2600000255.«a50», "4", some 8⟩⟩,
  ⟨⟨KzLaw.Acts.K2600000255.«a55», "4", some 11⟩, ⟨KzLaw.Acts.K2600000255.«a55», "2", some 9⟩⟩,
  ⟨⟨KzLaw.Acts.K2600000255.«a55», "8", some 15⟩, ⟨KzLaw.Acts.K2600000255.«a55», "7", some 14⟩⟩,
  ⟨⟨KzLaw.Acts.K2600000255.«a56», "4", some 3⟩, ⟨KzLaw.Acts.K2600000255.«a56», "2", some 1⟩⟩,
  ⟨⟨KzLaw.Acts.K2600000255.«a96», "1", some 0⟩, ⟨KzLaw.Acts.K2600000255.«a96», "4", some 3⟩⟩]
theorem r0_ok : r0.all Ref.ok = true := by decide +kernel

end KzLaw.Refs.K2600000255.R0
