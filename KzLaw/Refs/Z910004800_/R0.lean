import KzLaw.Acts.Z910004800_.S0

namespace KzLaw.Refs.Z910004800_.R0
open KzLaw

noncomputable def r0 : List Ref := [
  ⟨⟨KzLaw.Acts.Z910004800_.«a17», "0/11", some 12⟩, ⟨KzLaw.Acts.Z910004800_.«a21», "0/1", some 0⟩⟩,
  ⟨⟨KzLaw.Acts.Z910004800_.«a17», "0/11", some 12⟩, ⟨KzLaw.Acts.Z910004800_.«a21», "0/2", some 1⟩⟩,
  ⟨⟨KzLaw.Acts.Z910004800_.«a17», "0/11", some 12⟩, ⟨KzLaw.Acts.Z910004800_.«a21», "0/5", some 4⟩⟩,
  ⟨⟨KzLaw.Acts.Z910004800_.«a17», "0/12", some 13⟩, ⟨KzLaw.Acts.Z910004800_.«a21», "0/8", some 8⟩⟩,
  ⟨⟨KzLaw.Acts.Z910004800_.«a17», "0/13", some 14⟩, ⟨KzLaw.Acts.Z910004800_.«a20-1», "", none⟩⟩,
  ⟨⟨KzLaw.Acts.Z910004800_.«a17», "", none⟩, ⟨KzLaw.Acts.Z910004800_.«a17», "0/7", some 6⟩⟩,
  ⟨⟨KzLaw.Acts.Z910004800_.«a17», "", none⟩, ⟨KzLaw.Acts.Z910004800_.«a17», "0/14", some 15⟩⟩,
  ⟨⟨KzLaw.Acts.Z910004800_.«a28», "", none⟩, ⟨KzLaw.Acts.Z910004800_.«a33», "", none⟩⟩,
  ⟨⟨KzLaw.Acts.Z910004800_.«a32», "", none⟩, ⟨KzLaw.Acts.Z910004800_.«a30», "", none⟩⟩,
  ⟨⟨KzLaw.Acts.Z910004800_.«a32», "", none⟩, ⟨KzLaw.Acts.Z910004800_.«a31», "", none⟩⟩,
  ⟨⟨KzLaw.Acts.Z910004800_.«a34», "", none⟩, ⟨KzLaw.Acts.Z910004800_.«a1», "", none⟩⟩,
  ⟨⟨KzLaw.Acts.Z910004800_.«a35», "", none⟩, ⟨KzLaw.Acts.Z910004800_.«a29», "", none⟩⟩,
  ⟨⟨KzLaw.Acts.Z910004800_.«a38», "", none⟩, ⟨KzLaw.Acts.Z910004800_.«a16», "0/1", some 0⟩⟩]
theorem r0_ok : r0.all Ref.ok = true := by decide +kernel

end KzLaw.Refs.Z910004800_.R0
