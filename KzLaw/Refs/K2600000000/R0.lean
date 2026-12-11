import KzLaw.Acts.K2600000000.S0

namespace KzLaw.Refs.K2600000000.R0
open KzLaw

noncomputable def r0 : List Ref := [
  ⟨⟨KzLaw.Acts.K2600000000.«a41», "3", some 2⟩, ⟨KzLaw.Acts.K2600000000.«a12», "", none⟩⟩,
  ⟨⟨KzLaw.Acts.K2600000000.«a41», "3", some 2⟩, ⟨KzLaw.Acts.K2600000000.«a14», "", none⟩⟩,
  ⟨⟨KzLaw.Acts.K2600000000.«a41», "3", some 2⟩, ⟨KzLaw.Acts.K2600000000.«a16», "", none⟩⟩,
  ⟨⟨KzLaw.Acts.K2600000000.«a41», "3", some 2⟩, ⟨KzLaw.Acts.K2600000000.«a17», "", none⟩⟩,
  ⟨⟨KzLaw.Acts.K2600000000.«a41», "3", some 2⟩, ⟨KzLaw.Acts.K2600000000.«a20», "", none⟩⟩,
  ⟨⟨KzLaw.Acts.K2600000000.«a41», "3", some 2⟩, ⟨KzLaw.Acts.K2600000000.«a22», "", none⟩⟩,
  ⟨⟨KzLaw.Acts.K2600000000.«a41», "3", some 2⟩, ⟨KzLaw.Acts.K2600000000.«a25», "", none⟩⟩,
  ⟨⟨KzLaw.Acts.K2600000000.«a43», "5", some 4⟩, ⟨KzLaw.Acts.K2600000000.«a43», "1", some 0⟩⟩,
  ⟨⟨KzLaw.Acts.K2600000000.«a51», "3", some 2⟩, ⟨KzLaw.Acts.K2600000000.«a51», "1", some 0⟩⟩,
  ⟨⟨KzLaw.Acts.K2600000000.«a55», "5", some 9⟩, ⟨KzLaw.Acts.K2600000000.«a55», "2", some 1⟩⟩,
  ⟨⟨KzLaw.Acts.K2600000000.«a60», "4", some 19⟩, ⟨KzLaw.Acts.K2600000000.«a60», "3", some 2⟩⟩,
  ⟨⟨KzLaw.Acts.K2600000000.«a73», "4", some 10⟩, ⟨KzLaw.Acts.K2600000000.«a73», "1/4", some 4⟩⟩,
  ⟨⟨KzLaw.Acts.K2600000000.«a73», "4", some 10⟩, ⟨KzLaw.Acts.K2600000000.«a73», "1/5", some 5⟩⟩,
  ⟨⟨KzLaw.Acts.K2600000000.«a73», "4", some 10⟩, ⟨KzLaw.Acts.K2600000000.«a73», "1/6", some 6⟩⟩]
theorem r0_ok : r0.all Ref.ok = true := by decide +kernel

end KzLaw.Refs.K2600000000.R0
