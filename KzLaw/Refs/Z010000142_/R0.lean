import KzLaw.Acts.K940001000_.S0
import KzLaw.Acts.Z010000142_.S0

namespace KzLaw.Refs.Z010000142_.R0
open KzLaw

noncomputable def r0 : List Ref := [
  ⟨⟨KzLaw.Acts.Z010000142_.«a12», "1-1", some 1⟩, ⟨KzLaw.Acts.Z010000142_.«a12», "1", some 0⟩⟩,
  ⟨⟨KzLaw.Acts.Z010000142_.«a13», "2", some 1⟩, ⟨KzLaw.Acts.Z010000142_.«a35», "", none⟩⟩,
  ⟨⟨KzLaw.Acts.Z010000142_.«a13», "3", some 2⟩, ⟨KzLaw.Acts.Z010000142_.«a35», "", none⟩⟩,
  ⟨⟨KzLaw.Acts.Z010000142_.«a13», "4", some 3⟩, ⟨KzLaw.Acts.Z010000142_.«a35», "", none⟩⟩,
  ⟨⟨KzLaw.Acts.Z010000142_.«a13», "5", some 4⟩, ⟨KzLaw.Acts.Z010000142_.«a35», "", none⟩⟩,
  ⟨⟨KzLaw.Acts.Z010000142_.«a22», "4", some 13⟩, ⟨KzLaw.Acts.Z010000142_.«a22», "1/4", some 4⟩⟩,
  ⟨⟨KzLaw.Acts.Z010000142_.«a22», "4", some 13⟩, ⟨KzLaw.Acts.Z010000142_.«a22», "1/5", some 5⟩⟩,
  ⟨⟨KzLaw.Acts.Z010000142_.«a22», "4", some 13⟩, ⟨KzLaw.Acts.Z010000142_.«a22», "1", some 0⟩⟩,
  ⟨⟨KzLaw.Acts.Z010000142_.«a22», "4-1", some 14⟩, ⟨KzLaw.Acts.Z010000142_.«a22», "1/4", some 4⟩⟩,
  ⟨⟨KzLaw.Acts.Z010000142_.«a22», "4-1", some 14⟩, ⟨KzLaw.Acts.Z010000142_.«a22», "1/5", some 5⟩⟩,
  ⟨⟨KzLaw.Acts.Z010000142_.«a22», "4-1", some 14⟩, ⟨KzLaw.Acts.Z010000142_.«a22», "1/6", some 6⟩⟩,
  ⟨⟨KzLaw.Acts.Z010000142_.«a22», "5", some 15⟩, ⟨KzLaw.Acts.Z010000142_.«a22», "1", some 0⟩⟩,
  ⟨⟨KzLaw.Acts.Z010000142_.«a27», "4", some 3⟩, ⟨KzLaw.Acts.K940001000_.«a51», "", none⟩⟩,
  ⟨⟨KzLaw.Acts.Z010000142_.«a41», "5", some 4⟩, ⟨KzLaw.Acts.Z010000142_.«a17», "", none⟩⟩,
  ⟨⟨KzLaw.Acts.Z010000142_.«a42», "2", some 1⟩, ⟨KzLaw.Acts.Z010000142_.«a42», "1", some 0⟩⟩]
theorem r0_ok : r0.all Ref.ok = true := by decide +kernel

end KzLaw.Refs.Z010000142_.R0
