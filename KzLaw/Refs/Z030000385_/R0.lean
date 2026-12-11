import KzLaw.Acts.Z030000385_.S0

namespace KzLaw.Refs.Z030000385_.R0
open KzLaw

noncomputable def r0 : List Ref := [
  ⟨⟨KzLaw.Acts.Z030000385_.«a6-1», "0/11", some 12⟩, ⟨KzLaw.Acts.Z030000385_.«a6-1», "0/12", some 13⟩⟩,
  ⟨⟨KzLaw.Acts.Z030000385_.«a9», "3/3", some 10⟩, ⟨KzLaw.Acts.Z030000385_.«a14», "2", some 1⟩⟩,
  ⟨⟨KzLaw.Acts.Z030000385_.«a13», "2-2", some 6⟩, ⟨KzLaw.Acts.Z030000385_.«a6», "1/13-1", some 24⟩⟩]
theorem r0_ok : r0.all Ref.ok = true := by decide +kernel

end KzLaw.Refs.Z030000385_.R0
