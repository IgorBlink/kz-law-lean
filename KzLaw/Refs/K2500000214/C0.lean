import KzLaw.Acts.K2500000214.S1
import KzLaw.Acts.K2500000214.S2

/-! References checked at the article: the unit the words name below it could not be read
exactly (a part of an article without numbered parts is a paragraph), so each is checked to
name an article that exists and is in force, and these theorems claim less than the R modules'. -/

namespace KzLaw.Refs.K2500000214.C0
open KzLaw

noncomputable def r0 : List Ref := [
  ⟨⟨KzLaw.Acts.K2500000214.«a424», "", none⟩, ⟨KzLaw.Acts.K2500000214.«a424», "", none⟩⟩,
  ⟨⟨KzLaw.Acts.K2500000214.«a534», "", none⟩, ⟨KzLaw.Acts.K2500000214.«a536», "", none⟩⟩,
  ⟨⟨KzLaw.Acts.K2500000214.«a535», "1/4", some 4⟩, ⟨KzLaw.Acts.K2500000214.«a536», "", none⟩⟩,
  ⟨⟨KzLaw.Acts.K2500000214.«a536», "", none⟩, ⟨KzLaw.Acts.K2500000214.«a536», "", none⟩⟩,
  ⟨⟨KzLaw.Acts.K2500000214.«a541», "1", some 0⟩, ⟨KzLaw.Acts.K2500000214.«a536», "", none⟩⟩,
  ⟨⟨KzLaw.Acts.K2500000214.«a668», "", none⟩, ⟨KzLaw.Acts.K2500000214.«a668», "", none⟩⟩,
  ⟨⟨KzLaw.Acts.K2500000214.«a700», "6", some 7⟩, ⟨KzLaw.Acts.K2500000214.«a686», "", none⟩⟩,
  ⟨⟨KzLaw.Acts.K2500000214.«a726», "", none⟩, ⟨KzLaw.Acts.K2500000214.«a726», "", none⟩⟩,
  ⟨⟨KzLaw.Acts.K2500000214.«a835», "", none⟩, ⟨KzLaw.Acts.K2500000214.«a746», "", none⟩⟩]
theorem r0_ok : r0.all Ref.ok = true := by decide +kernel

end KzLaw.Refs.K2500000214.C0
