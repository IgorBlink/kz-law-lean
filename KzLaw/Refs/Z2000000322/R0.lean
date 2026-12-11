import KzLaw.Acts.Z2000000322.S0

namespace KzLaw.Refs.Z2000000322.R0
open KzLaw

noncomputable def r0 : List Ref := [
  ⟨⟨KzLaw.Acts.Z2000000322.«a3», "2", some 5⟩, ⟨KzLaw.Acts.Z2000000322.«a8», "", none⟩⟩,
  ⟨⟨KzLaw.Acts.Z2000000322.«a7», "", none⟩, ⟨KzLaw.Acts.Z2000000322.«a12», "2", some 6⟩⟩,
  ⟨⟨KzLaw.Acts.Z2000000322.«a8», "", none⟩, ⟨KzLaw.Acts.Z2000000322.«a13», "0/1", some 0⟩⟩,
  ⟨⟨KzLaw.Acts.Z2000000322.«a8», "", none⟩, ⟨KzLaw.Acts.Z2000000322.«a13», "0/2", some 1⟩⟩,
  ⟨⟨KzLaw.Acts.Z2000000322.«a8», "", none⟩, ⟨KzLaw.Acts.Z2000000322.«a8», "0/4", some 3⟩⟩,
  ⟨⟨KzLaw.Acts.Z2000000322.«a8», "", none⟩, ⟨KzLaw.Acts.Z2000000322.«a8», "0/5", some 4⟩⟩,
  ⟨⟨KzLaw.Acts.Z2000000322.«a8», "", none⟩, ⟨KzLaw.Acts.Z2000000322.«a8», "0/1", some 0⟩⟩,
  ⟨⟨KzLaw.Acts.Z2000000322.«a11», "4", some 15⟩, ⟨KzLaw.Acts.Z2000000322.«a6», "0/2", some 1⟩⟩,
  ⟨⟨KzLaw.Acts.Z2000000322.«a13», "0/1", some 0⟩, ⟨KzLaw.Acts.Z2000000322.«a8», "0/4", some 3⟩⟩,
  ⟨⟨KzLaw.Acts.Z2000000322.«a13», "0/1", some 0⟩, ⟨KzLaw.Acts.Z2000000322.«a8», "0/5", some 4⟩⟩,
  ⟨⟨KzLaw.Acts.Z2000000322.«a13», "0/2", some 1⟩, ⟨KzLaw.Acts.Z2000000322.«a8», "0/4", some 3⟩⟩,
  ⟨⟨KzLaw.Acts.Z2000000322.«a13», "0/2", some 1⟩, ⟨KzLaw.Acts.Z2000000322.«a8», "0/5", some 4⟩⟩,
  ⟨⟨KzLaw.Acts.Z2000000322.«a14», "1", some 0⟩, ⟨KzLaw.Acts.Z2000000322.«a8», "0/1", some 0⟩⟩]
theorem r0_ok : r0.all Ref.ok = true := by decide +kernel

end KzLaw.Refs.Z2000000322.R0
