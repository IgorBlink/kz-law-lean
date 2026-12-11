import KzLaw.Acts.K1100000518.S0

/-! References checked at the article: the unit the words name below it could not be read
exactly (a part of an article without numbered parts is a paragraph), so each is checked to
name an article that exists and is in force, and these theorems claim less than the R modules'. -/

namespace KzLaw.Refs.K1100000518.C0
open KzLaw

noncomputable def r0 : List Ref := [
  ⟨⟨KzLaw.Acts.K1100000518.«a268», "", none⟩, ⟨KzLaw.Acts.K1100000518.«a268», "", none⟩⟩,
  ⟨⟨KzLaw.Acts.K1100000518.«a273», "", none⟩, ⟨KzLaw.Acts.K1100000518.«a273», "", none⟩⟩]
theorem r0_ok : r0.all Ref.ok = true := by decide +kernel

end KzLaw.Refs.K1100000518.C0
