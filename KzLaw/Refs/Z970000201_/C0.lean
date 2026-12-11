import KzLaw.Acts.Z970000201_.S0

/-! References checked at the article: the unit the words name below it could not be read
exactly (a part of an article without numbered parts is a paragraph), so each is checked to
name an article that exists and is in force, and these theorems claim less than the R modules'. -/

namespace KzLaw.Refs.Z970000201_.C0
open KzLaw

noncomputable def r0 : List Ref := [
  ⟨⟨KzLaw.Acts.Z970000201_.«a3», "", none⟩, ⟨KzLaw.Acts.Z970000201_.«a3», "", none⟩⟩,
  ⟨⟨KzLaw.Acts.Z970000201_.«a15», "", none⟩, ⟨KzLaw.Acts.Z970000201_.«a15», "", none⟩⟩]
theorem r0_ok : r0.all Ref.ok = true := by decide +kernel

end KzLaw.Refs.Z970000201_.C0
