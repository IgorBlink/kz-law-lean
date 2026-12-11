import KzLaw.Acts.Z2500000199.S0

namespace KzLaw.Refs.Z2500000199.R0
open KzLaw

noncomputable def r0 : List Ref := [
  ⟨⟨KzLaw.Acts.Z2500000199.«a10», "5", some 16⟩, ⟨KzLaw.Acts.Z2500000199.«a10», "1", some 0⟩⟩,
  ⟨⟨KzLaw.Acts.Z2500000199.«a10», "5", some 16⟩, ⟨KzLaw.Acts.Z2500000199.«a10», "2", some 7⟩⟩,
  ⟨⟨KzLaw.Acts.Z2500000199.«a13», "4", some 31⟩, ⟨KzLaw.Acts.Z2500000199.«a13», "2", some 29⟩⟩,
  ⟨⟨KzLaw.Acts.Z2500000199.«a22», "8", some 16⟩, ⟨KzLaw.Acts.Z2500000199.«a22», "7/4", some 10⟩⟩,
  ⟨⟨KzLaw.Acts.Z2500000199.«a22», "8", some 16⟩, ⟨KzLaw.Acts.Z2500000199.«a22», "7/5", some 11⟩⟩,
  ⟨⟨KzLaw.Acts.Z2500000199.«a22», "8", some 16⟩, ⟨KzLaw.Acts.Z2500000199.«a22», "7/8", some 14⟩⟩,
  ⟨⟨KzLaw.Acts.Z2500000199.«a22», "8", some 16⟩, ⟨KzLaw.Acts.Z2500000199.«a22», "7/9", some 15⟩⟩,
  ⟨⟨KzLaw.Acts.Z2500000199.«a22», "9", some 17⟩, ⟨KzLaw.Acts.Z2500000199.«a22», "7", some 6⟩⟩,
  ⟨⟨KzLaw.Acts.Z2500000199.«a22», "9/2", some 19⟩, ⟨KzLaw.Acts.Z2500000199.«a22», "7/4", some 10⟩⟩,
  ⟨⟨KzLaw.Acts.Z2500000199.«a22», "9/2", some 19⟩, ⟨KzLaw.Acts.Z2500000199.«a22», "7/5", some 11⟩⟩,
  ⟨⟨KzLaw.Acts.Z2500000199.«a22», "9/2", some 19⟩, ⟨KzLaw.Acts.Z2500000199.«a22», "7/8", some 14⟩⟩,
  ⟨⟨KzLaw.Acts.Z2500000199.«a22», "9/2", some 19⟩, ⟨KzLaw.Acts.Z2500000199.«a22», "7/9", some 15⟩⟩,
  ⟨⟨KzLaw.Acts.Z2500000199.«a22», "9/2", some 19⟩, ⟨KzLaw.Acts.Z2500000199.«a22», "9/3", some 20⟩⟩,
  ⟨⟨KzLaw.Acts.Z2500000199.«a26», "4", some 3⟩, ⟨KzLaw.Acts.Z2500000199.«a21», "1", some 0⟩⟩,
  ⟨⟨KzLaw.Acts.Z2500000199.«a27», "1", some 0⟩, ⟨KzLaw.Acts.Z2500000199.«a21», "1", some 0⟩⟩]
theorem r0_ok : r0.all Ref.ok = true := by decide +kernel

end KzLaw.Refs.Z2500000199.R0
