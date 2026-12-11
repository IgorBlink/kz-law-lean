import KzLaw.Acts.Z980000278_.S0

namespace KzLaw.Refs.Z980000278_.R0
open KzLaw

noncomputable def r0 : List Ref := [
  ⟨⟨KzLaw.Acts.Z980000278_.«a18», "5", some 12⟩, ⟨KzLaw.Acts.Z980000278_.«a19», "", none⟩⟩,
  ⟨⟨KzLaw.Acts.Z980000278_.«a18», "5", some 12⟩, ⟨KzLaw.Acts.Z980000278_.«a20», "", none⟩⟩,
  ⟨⟨KzLaw.Acts.Z980000278_.«a18», "7/1", some 15⟩, ⟨KzLaw.Acts.Z980000278_.«a18», "2/1", some 2⟩⟩,
  ⟨⟨KzLaw.Acts.Z980000278_.«a18», "7/1", some 15⟩, ⟨KzLaw.Acts.Z980000278_.«a18», "2/2", some 3⟩⟩,
  ⟨⟨KzLaw.Acts.Z980000278_.«a18», "7/2", some 16⟩, ⟨KzLaw.Acts.Z980000278_.«a18», "3/1", some 7⟩⟩,
  ⟨⟨KzLaw.Acts.Z980000278_.«a20-1», "5", some 12⟩, ⟨KzLaw.Acts.Z980000278_.«a20-1», "4", some 5⟩⟩]
theorem r0_ok : r0.all Ref.ok = true := by decide +kernel

end KzLaw.Refs.Z980000278_.R0
