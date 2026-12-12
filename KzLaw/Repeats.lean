import KzLaw.Siblings
import KzLaw.Lists.R33

namespace KzLaw.Repeats
open KzLaw.Lists KzLaw.Siblings

theorem separate : R33.groups[7]?.any (fun g =>
    g.parent.art.act == "K2600000253" && g.parent.art.num == "29" &&
    g.parent.path == "1" && g.kind == .competence &&
    g.items.any (fun i => i.label == "16" && i.index == 16 && i.fingerprint == 0xf638a8bad29a8e19c24220e80573877a747fb93608580bb242305343b62dbe57) &&
    g.items.any (fun i => i.label == "20" && i.index == 20 && i.fingerprint == 0x90e45ca617de0e562a75fcaa1b05c59f1b8af3f9e11bef68a0987551be5cb678)) = true := by decide +kernel
theorem same_words : ru0_0 = ru0_1 ∧ kk0_0 = kk0_1 := by decide +kernel
theorem idempotent (applies : String → Prop) :
    (applies ru0_0 ∧ applies ru0_1) ↔ applies ru0_0 := by
  rw [← same_words.1, and_self]
end KzLaw.Repeats
