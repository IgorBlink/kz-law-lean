import KzLaw.Acts.Z030000474_.S0
import KzLaw.Acts.Z2600000258.S0

/-! References checked at the article: the unit the words name below it could not be read
exactly (a part of an article without numbered parts is a paragraph), so each is checked to
name an article that exists and is in force, and these theorems claim less than the R modules'. -/

namespace KzLaw.Refs.Z2600000258.C0
open KzLaw

noncomputable def r0 : List Ref := [
  ⟨⟨KzLaw.Acts.Z2600000258.«a65», "3", some 2⟩, ⟨KzLaw.Acts.Z030000474_.«a15-33», "", none⟩⟩]
theorem r0_ok : r0.all Ref.ok = true := by decide +kernel

end KzLaw.Refs.Z2600000258.C0
