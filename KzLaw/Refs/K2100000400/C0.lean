import KzLaw.Acts.K2100000400.S0

/-! References checked at the article: the unit the words name below it could not be read
exactly (a part of an article without numbered parts is a paragraph), so each is checked to
name an article that exists and is in force, and these theorems claim less than the R modules'. -/

namespace KzLaw.Refs.K2100000400.C0
open KzLaw

noncomputable def r0 : List Ref := [
  ⟨⟨KzLaw.Acts.K2100000400.«a88», "1/3", some 3⟩, ⟨KzLaw.Acts.K2100000400.«a87», "", none⟩⟩,
  ⟨⟨KzLaw.Acts.K2100000400.«a96», "3", some 2⟩, ⟨KzLaw.Acts.K2100000400.«a87», "", none⟩⟩]
theorem r0_ok : r0.all Ref.ok = true := by decide +kernel

end KzLaw.Refs.K2100000400.C0
