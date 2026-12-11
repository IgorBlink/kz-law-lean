import KzLaw.Acts.Z040000567_.S0
import KzLaw.Acts.Z1100000413.S0
import KzLaw.Acts.Z1200000527.S0

namespace KzLaw.Refs.Z1200000527.R0
open KzLaw

noncomputable def r0 : List Ref := [
  ⟨⟨KzLaw.Acts.Z1200000527.«a18», "4", some 11⟩, ⟨KzLaw.Acts.Z1200000527.«a15», "", none⟩⟩,
  ⟨⟨KzLaw.Acts.Z1200000527.«a20», "3/2", some 12⟩, ⟨KzLaw.Acts.Z1100000413.«a98», "3-1", some 3⟩⟩,
  ⟨⟨KzLaw.Acts.Z1200000527.«a20», "3/2", some 12⟩, ⟨KzLaw.Acts.Z1100000413.«a98», "3-2", some 4⟩⟩,
  ⟨⟨KzLaw.Acts.Z1200000527.«a23», "4", some 11⟩, ⟨KzLaw.Acts.Z040000567_.«a41-1», "1-2", some 2⟩⟩,
  ⟨⟨KzLaw.Acts.Z1200000527.«a30», "1", some 0⟩, ⟨KzLaw.Acts.Z1200000527.«a20», "4", some 13⟩⟩]
theorem r0_ok : r0.all Ref.ok = true := by decide +kernel

end KzLaw.Refs.Z1200000527.R0
