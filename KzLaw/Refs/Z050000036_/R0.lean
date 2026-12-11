import KzLaw.Acts.Z010000142_.S0
import KzLaw.Acts.Z050000036_.S0

namespace KzLaw.Refs.Z050000036_.R0
open KzLaw

noncomputable def r0 : List Ref := [
  ⟨⟨KzLaw.Acts.Z050000036_.«a4-1», "0/16", some 15⟩, ⟨KzLaw.Acts.Z010000142_.«a41», "5", some 4⟩⟩,
  ⟨⟨KzLaw.Acts.Z050000036_.«a5-1», "", none⟩, ⟨KzLaw.Acts.Z010000142_.«a41», "5", some 4⟩⟩,
  ⟨⟨KzLaw.Acts.Z050000036_.«a6», "3", some 2⟩, ⟨KzLaw.Acts.Z050000036_.«a5», "1", some 0⟩⟩,
  ⟨⟨KzLaw.Acts.Z050000036_.«a6», "3", some 2⟩, ⟨KzLaw.Acts.Z050000036_.«a5», "2", some 20⟩⟩]
theorem r0_ok : r0.all Ref.ok = true := by decide +kernel

end KzLaw.Refs.Z050000036_.R0
