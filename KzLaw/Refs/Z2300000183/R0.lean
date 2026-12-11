import KzLaw.Acts.K1500000375.S0
import KzLaw.Acts.Z2300000183.S0

namespace KzLaw.Refs.Z2300000183.R0
open KzLaw

noncomputable def r0 : List Ref := [
  ⟨⟨KzLaw.Acts.Z2300000183.«a16», "4", some 10⟩, ⟨KzLaw.Acts.Z2300000183.«a12», "", none⟩⟩,
  ⟨⟨KzLaw.Acts.Z2300000183.«a33», "2", some 4⟩, ⟨KzLaw.Acts.Z2300000183.«a33», "1", some 0⟩⟩,
  ⟨⟨KzLaw.Acts.Z2300000183.«a34», "1", some 0⟩, ⟨KzLaw.Acts.Z2300000183.«a33», "1", some 0⟩⟩,
  ⟨⟨KzLaw.Acts.Z2300000183.«a34», "2", some 14⟩, ⟨KzLaw.Acts.Z2300000183.«a33», "1", some 0⟩⟩,
  ⟨⟨KzLaw.Acts.Z2300000183.«a36», "3", some 4⟩, ⟨KzLaw.Acts.Z2300000183.«a36», "1", some 0⟩⟩,
  ⟨⟨KzLaw.Acts.Z2300000183.«a47», "2/1", some 2⟩, ⟨KzLaw.Acts.Z2300000183.«a5», "1/1", some 1⟩⟩,
  ⟨⟨KzLaw.Acts.Z2300000183.«a47», "2/1", some 2⟩, ⟨KzLaw.Acts.Z2300000183.«a5», "1/2", some 2⟩⟩,
  ⟨⟨KzLaw.Acts.Z2300000183.«a47», "2/1", some 2⟩, ⟨KzLaw.Acts.Z2300000183.«a5», "1/5", some 5⟩⟩,
  ⟨⟨KzLaw.Acts.Z2300000183.«a48», "3/4", some 6⟩, ⟨KzLaw.Acts.Z2300000183.«a5», "1/1", some 1⟩⟩,
  ⟨⟨KzLaw.Acts.Z2300000183.«a48», "3/4", some 6⟩, ⟨KzLaw.Acts.Z2300000183.«a5», "1/2", some 2⟩⟩,
  ⟨⟨KzLaw.Acts.Z2300000183.«a50», "", none⟩, ⟨KzLaw.Acts.Z2300000183.«a5», "1/1", some 1⟩⟩,
  ⟨⟨KzLaw.Acts.Z2300000183.«a50», "", none⟩, ⟨KzLaw.Acts.Z2300000183.«a5», "1/2", some 2⟩⟩,
  ⟨⟨KzLaw.Acts.Z2300000183.«a51», "1", some 0⟩, ⟨KzLaw.Acts.Z2300000183.«a5», "1/1", some 1⟩⟩,
  ⟨⟨KzLaw.Acts.Z2300000183.«a51», "1", some 0⟩, ⟨KzLaw.Acts.Z2300000183.«a5», "1/2", some 2⟩⟩,
  ⟨⟨KzLaw.Acts.Z2300000183.«a51», "1", some 0⟩, ⟨KzLaw.Acts.K1500000375.«a154», "1", some 0⟩⟩]
theorem r0_ok : r0.all Ref.ok = true := by decide +kernel

end KzLaw.Refs.Z2300000183.R0
