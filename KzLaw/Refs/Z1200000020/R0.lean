import KzLaw.Acts.Z1200000020.S0

namespace KzLaw.Refs.Z1200000020.R0
open KzLaw

noncomputable def r0 : List Ref := [
  ⟨⟨KzLaw.Acts.Z1200000020.«a10», "2", some 3⟩, ⟨KzLaw.Acts.Z1200000020.«a10», "1", some 0⟩⟩,
  ⟨⟨KzLaw.Acts.Z1200000020.«a10», "2", some 3⟩, ⟨KzLaw.Acts.Z1200000020.«a10», "1/1", some 1⟩⟩,
  ⟨⟨KzLaw.Acts.Z1200000020.«a11», "2", some 1⟩, ⟨KzLaw.Acts.Z1200000020.«a11», "3", some 2⟩⟩,
  ⟨⟨KzLaw.Acts.Z1200000020.«a14», "2/3", some 4⟩, ⟨KzLaw.Acts.Z1200000020.«a14», "2/1", some 2⟩⟩,
  ⟨⟨KzLaw.Acts.Z1200000020.«a14», "2/3", some 4⟩, ⟨KzLaw.Acts.Z1200000020.«a14», "2/2", some 3⟩⟩,
  ⟨⟨KzLaw.Acts.Z1200000020.«a15», "2", some 1⟩, ⟨KzLaw.Acts.Z1200000020.«a16», "6", some 7⟩⟩,
  ⟨⟨KzLaw.Acts.Z1200000020.«a16», "7", some 8⟩, ⟨KzLaw.Acts.Z1200000020.«a16», "6", some 7⟩⟩,
  ⟨⟨KzLaw.Acts.Z1200000020.«a17», "5", some 4⟩, ⟨KzLaw.Acts.Z1200000020.«a17», "1", some 0⟩⟩,
  ⟨⟨KzLaw.Acts.Z1200000020.«a24», "3", some 8⟩, ⟨KzLaw.Acts.Z1200000020.«a24», "2/2", some 3⟩⟩,
  ⟨⟨KzLaw.Acts.Z1200000020.«a24», "4", some 9⟩, ⟨KzLaw.Acts.Z1200000020.«a24», "2", some 1⟩⟩,
  ⟨⟨KzLaw.Acts.Z1200000020.«a27», "2/1", some 12⟩, ⟨KzLaw.Acts.Z1200000020.«a27», "1/8", some 8⟩⟩,
  ⟨⟨KzLaw.Acts.Z1200000020.«a27», "2/1", some 12⟩, ⟨KzLaw.Acts.Z1200000020.«a27», "1/10", some 10⟩⟩,
  ⟨⟨KzLaw.Acts.Z1200000020.«a27», "2/2", some 13⟩, ⟨KzLaw.Acts.Z1200000020.«a27», "1/9", some 9⟩⟩,
  ⟨⟨KzLaw.Acts.Z1200000020.«a27», "3", some 14⟩, ⟨KzLaw.Acts.Z1200000020.«a27», "1", some 0⟩⟩]
theorem r0_ok : r0.all Ref.ok = true := by decide +kernel

end KzLaw.Refs.Z1200000020.R0
