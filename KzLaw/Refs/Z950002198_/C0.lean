import KzLaw.Acts.Z950002198_.S0

/-! References checked at the article: the unit the words name below it could not be read
exactly (a part of an article without numbered parts is a paragraph), so each is checked to
name an article that exists and is in force, and these theorems claim less than the R modules'. -/

namespace KzLaw.Refs.Z950002198_.C0
open KzLaw

noncomputable def r0 : List Ref := [
  ⟨⟨KzLaw.Acts.Z950002198_.«a7», "", none⟩, ⟨KzLaw.Acts.Z950002198_.«a7», "", none⟩⟩,
  ⟨⟨KzLaw.Acts.Z950002198_.«a14», "", none⟩, ⟨KzLaw.Acts.Z950002198_.«a6», "", none⟩⟩,
  ⟨⟨KzLaw.Acts.Z950002198_.«a14-2», "", none⟩, ⟨KzLaw.Acts.Z950002198_.«a14-2», "", none⟩⟩]
theorem r0_ok : r0.all Ref.ok = true := by decide +kernel

end KzLaw.Refs.Z950002198_.C0
