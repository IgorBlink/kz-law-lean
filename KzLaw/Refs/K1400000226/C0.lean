import KzLaw.Acts.K1400000226.S1

/-! References checked at the article: the unit the words name below it could not be read
exactly (a part of an article without numbered parts is a paragraph), so each is checked to
name an article that exists and is in force, and these theorems claim less than the R modules'. -/

namespace KzLaw.Refs.K1400000226.C0
open KzLaw

noncomputable def r0 : List Ref := [
  ⟨⟨KzLaw.Acts.K1400000226.«a379», "2", some 0⟩, ⟨KzLaw.Acts.K1400000226.«a379», "", none⟩⟩]
theorem r0_ok : r0.all Ref.ok = true := by decide +kernel

end KzLaw.Refs.K1400000226.C0
