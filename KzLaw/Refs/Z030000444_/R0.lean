import KzLaw.Acts.K940001000_.S1
import KzLaw.Acts.K990000409_.S1
import KzLaw.Acts.Z030000444_.S0

namespace KzLaw.Refs.Z030000444_.R0
open KzLaw

noncomputable def r0 : List Ref := [
  ⟨⟨KzLaw.Acts.Z030000444_.«a7», "4", some 3⟩, ⟨KzLaw.Acts.Z030000444_.«a7», "1", some 0⟩⟩,
  ⟨⟨KzLaw.Acts.Z030000444_.«a9», "4", some 3⟩, ⟨KzLaw.Acts.Z030000444_.«a9», "2", some 1⟩⟩,
  ⟨⟨KzLaw.Acts.Z030000444_.«a9», "4", some 3⟩, ⟨KzLaw.Acts.Z030000444_.«a9», "3", some 2⟩⟩,
  ⟨⟨KzLaw.Acts.Z030000444_.«a10», "5", some 5⟩, ⟨KzLaw.Acts.K990000409_.«a826», "", none⟩⟩,
  ⟨⟨KzLaw.Acts.Z030000444_.«a10-1», "3", some 2⟩, ⟨KzLaw.Acts.Z030000444_.«a24-1», "", none⟩⟩,
  ⟨⟨KzLaw.Acts.Z030000444_.«a11», "3", some 2⟩, ⟨KzLaw.Acts.Z030000444_.«a11», "4", some 3⟩⟩,
  ⟨⟨KzLaw.Acts.Z030000444_.«a12», "4", some 3⟩, ⟨KzLaw.Acts.Z030000444_.«a12», "3", some 2⟩⟩,
  ⟨⟨KzLaw.Acts.Z030000444_.«a13», "1/5-1", some 6⟩, ⟨KzLaw.Acts.Z030000444_.«a24-1», "", none⟩⟩,
  ⟨⟨KzLaw.Acts.Z030000444_.«a13», "3", some 17⟩, ⟨KzLaw.Acts.Z030000444_.«a13», "2/4", some 13⟩⟩,
  ⟨⟨KzLaw.Acts.Z030000444_.«a13», "3", some 17⟩, ⟨KzLaw.Acts.Z030000444_.«a13», "2/5", some 14⟩⟩,
  ⟨⟨KzLaw.Acts.Z030000444_.«a13», "3", some 17⟩, ⟨KzLaw.Acts.Z030000444_.«a13», "2/7", some 16⟩⟩,
  ⟨⟨KzLaw.Acts.Z030000444_.«a14», "1/5", some 5⟩, ⟨KzLaw.Acts.Z030000444_.«a23», "", none⟩⟩,
  ⟨⟨KzLaw.Acts.Z030000444_.«a14», "1/6", some 6⟩, ⟨KzLaw.Acts.Z030000444_.«a24», "", none⟩⟩,
  ⟨⟨KzLaw.Acts.Z030000444_.«a15», "1/5-1", some 6⟩, ⟨KzLaw.Acts.Z030000444_.«a24-1», "", none⟩⟩,
  ⟨⟨KzLaw.Acts.Z030000444_.«a15», "2", some 9⟩, ⟨KzLaw.Acts.Z030000444_.«a15», "1", some 0⟩⟩,
  ⟨⟨KzLaw.Acts.Z030000444_.«a16», "4", some 7⟩, ⟨KzLaw.Acts.Z030000444_.«a17», "", none⟩⟩,
  ⟨⟨KzLaw.Acts.Z030000444_.«a17», "1", some 0⟩, ⟨KzLaw.Acts.Z030000444_.«a16», "2", some 5⟩⟩,
  ⟨⟨KzLaw.Acts.Z030000444_.«a17», "2", some 1⟩, ⟨KzLaw.Acts.Z030000444_.«a16», "1", some 0⟩⟩,
  ⟨⟨KzLaw.Acts.Z030000444_.«a18», "3", some 2⟩, ⟨KzLaw.Acts.K940001000_.«a353», "", none⟩⟩,
  ⟨⟨KzLaw.Acts.Z030000444_.«a20», "2", some 1⟩, ⟨KzLaw.Acts.Z030000444_.«a20», "1", some 0⟩⟩,
  ⟨⟨KzLaw.Acts.Z030000444_.«a22», "1", some 0⟩, ⟨KzLaw.Acts.Z030000444_.«a21», "", none⟩⟩,
  ⟨⟨KzLaw.Acts.Z030000444_.«a22», "2", some 1⟩, ⟨KzLaw.Acts.Z030000444_.«a22», "1", some 0⟩⟩,
  ⟨⟨KzLaw.Acts.Z030000444_.«a22», "4", some 3⟩, ⟨KzLaw.Acts.K940001000_.«a353», "", none⟩⟩,
  ⟨⟨KzLaw.Acts.Z030000444_.«a23», "2", some 7⟩, ⟨KzLaw.Acts.Z030000444_.«a23», "1", some 0⟩⟩]
theorem r0_ok : r0.all Ref.ok = true := by decide +kernel

end KzLaw.Refs.Z030000444_.R0
