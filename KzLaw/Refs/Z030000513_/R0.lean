import KzLaw.Acts.K990000409_.S1
import KzLaw.Acts.Z030000513_.S0

namespace KzLaw.Refs.Z030000513_.R0
open KzLaw

noncomputable def r0 : List Ref := [
  ⟨⟨KzLaw.Acts.Z030000513_.«a8-1», "3", some 2⟩, ⟨KzLaw.Acts.Z030000513_.«a20-1», "", none⟩⟩,
  ⟨⟨KzLaw.Acts.Z030000513_.«a12», "1/3-1", some 4⟩, ⟨KzLaw.Acts.Z030000513_.«a20-1», "", none⟩⟩,
  ⟨⟨KzLaw.Acts.Z030000513_.«a12», "2-1/6", some 19⟩, ⟨KzLaw.Acts.Z030000513_.«a20-1», "", none⟩⟩,
  ⟨⟨KzLaw.Acts.Z030000513_.«a13», "1/4", some 4⟩, ⟨KzLaw.Acts.Z030000513_.«a19», "", none⟩⟩,
  ⟨⟨KzLaw.Acts.Z030000513_.«a13», "1/5", some 5⟩, ⟨KzLaw.Acts.Z030000513_.«a20», "", none⟩⟩,
  ⟨⟨KzLaw.Acts.Z030000513_.«a13», "2/4-3", some 14⟩, ⟨KzLaw.Acts.Z030000513_.«a18», "", none⟩⟩,
  ⟨⟨KzLaw.Acts.Z030000513_.«a15», "2", some 1⟩, ⟨KzLaw.Acts.Z030000513_.«a15», "1", some 0⟩⟩,
  ⟨⟨KzLaw.Acts.Z030000513_.«a18», "6", some 7⟩, ⟨KzLaw.Acts.Z030000513_.«a18», "2", some 1⟩⟩,
  ⟨⟨KzLaw.Acts.Z030000513_.«a18», "7", some 8⟩, ⟨KzLaw.Acts.Z030000513_.«a18», "6", some 7⟩⟩,
  ⟨⟨KzLaw.Acts.Z030000513_.«a20», "2/4", some 7⟩, ⟨KzLaw.Acts.Z030000513_.«a18», "2", some 1⟩⟩,
  ⟨⟨KzLaw.Acts.Z030000513_.«a20», "2/6", some 9⟩, ⟨KzLaw.Acts.K990000409_.«a839», "1/1", some 1⟩⟩,
  ⟨⟨KzLaw.Acts.Z030000513_.«a20», "2/6", some 9⟩, ⟨KzLaw.Acts.K990000409_.«a839», "1/2", some 2⟩⟩,
  ⟨⟨KzLaw.Acts.Z030000513_.«a20», "2-1", some 10⟩, ⟨KzLaw.Acts.Z030000513_.«a20», "1", some 0⟩⟩,
  ⟨⟨KzLaw.Acts.Z030000513_.«a20», "2-1", some 10⟩, ⟨KzLaw.Acts.Z030000513_.«a20», "2", some 3⟩⟩,
  ⟨⟨KzLaw.Acts.Z030000513_.«a20», "4", some 15⟩, ⟨KzLaw.Acts.Z030000513_.«a18», "", none⟩⟩]
theorem r0_ok : r0.all Ref.ok = true := by decide +kernel

end KzLaw.Refs.Z030000513_.R0
