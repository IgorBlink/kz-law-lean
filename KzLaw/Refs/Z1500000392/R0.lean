import KzLaw.Acts.K2500000171.S0
import KzLaw.Acts.Z1500000392.S0

namespace KzLaw.Refs.Z1500000392.R0
open KzLaw

noncomputable def r0 : List Ref := [
  ⟨⟨KzLaw.Acts.Z1500000392.«a12», "6", some 62⟩, ⟨KzLaw.Acts.Z1500000392.«a12», "5/2", some 60⟩⟩,
  ⟨⟨KzLaw.Acts.Z1500000392.«a12», "6", some 62⟩, ⟨KzLaw.Acts.Z1500000392.«a12», "5/3", some 61⟩⟩,
  ⟨⟨KzLaw.Acts.Z1500000392.«a17», "1/2", some 2⟩, ⟨KzLaw.Acts.K2500000171.«a116», "", none⟩⟩,
  ⟨⟨KzLaw.Acts.Z1500000392.«a18», "9", some 15⟩, ⟨KzLaw.Acts.Z1500000392.«a15», "", none⟩⟩,
  ⟨⟨KzLaw.Acts.Z1500000392.«a30», "4/2", some 5⟩, ⟨KzLaw.Acts.Z1500000392.«a32», "", none⟩⟩,
  ⟨⟨KzLaw.Acts.Z1500000392.«a32», "2/4", some 5⟩, ⟨KzLaw.Acts.Z1500000392.«a32», "2/1", some 2⟩⟩,
  ⟨⟨KzLaw.Acts.Z1500000392.«a32», "2/4", some 5⟩, ⟨KzLaw.Acts.Z1500000392.«a32», "2/2", some 3⟩⟩,
  ⟨⟨KzLaw.Acts.Z1500000392.«a36-1», "1/3", some 3⟩, ⟨KzLaw.Acts.Z1500000392.«a36-1», "1/2", some 2⟩⟩,
  ⟨⟨KzLaw.Acts.Z1500000392.«a36-1», "1/4", some 4⟩, ⟨KzLaw.Acts.Z1500000392.«a22», "", none⟩⟩,
  ⟨⟨KzLaw.Acts.Z1500000392.«a37», "3", some 16⟩, ⟨KzLaw.Acts.Z1500000392.«a37», "1/4", some 4⟩⟩,
  ⟨⟨KzLaw.Acts.Z1500000392.«a38», "3", some 5⟩, ⟨KzLaw.Acts.Z1500000392.«a38», "1", some 0⟩⟩,
  ⟨⟨KzLaw.Acts.Z1500000392.«a38», "3", some 5⟩, ⟨KzLaw.Acts.Z1500000392.«a38», "2", some 4⟩⟩,
  ⟨⟨KzLaw.Acts.Z1500000392.«a39», "8/4", some 11⟩, ⟨KzLaw.Acts.Z1500000392.«a19», "2", some 1⟩⟩,
  ⟨⟨KzLaw.Acts.Z1500000392.«a39», "8", some 7⟩, ⟨KzLaw.Acts.Z1500000392.«a39», "8/1", some 8⟩⟩,
  ⟨⟨KzLaw.Acts.Z1500000392.«a39», "8", some 7⟩, ⟨KzLaw.Acts.Z1500000392.«a39», "8/2", some 9⟩⟩,
  ⟨⟨KzLaw.Acts.Z1500000392.«a39», "8", some 7⟩, ⟨KzLaw.Acts.Z1500000392.«a39», "8/3", some 10⟩⟩,
  ⟨⟨KzLaw.Acts.Z1500000392.«a43», "2", some 1⟩, ⟨KzLaw.Acts.Z1500000392.«a43», "1", some 0⟩⟩,
  ⟨⟨KzLaw.Acts.Z1500000392.«a58-3», "1", some 0⟩, ⟨KzLaw.Acts.Z1500000392.«a58-2», "", none⟩⟩,
  ⟨⟨KzLaw.Acts.Z1500000392.«a58-4», "4", some 5⟩, ⟨KzLaw.Acts.Z1500000392.«a58-4», "1", some 0⟩⟩,
  ⟨⟨KzLaw.Acts.Z1500000392.«a61», "", none⟩, ⟨KzLaw.Acts.Z1500000392.«a39», "", none⟩⟩,
  ⟨⟨KzLaw.Acts.Z1500000392.«a62», "2", some 3⟩, ⟨KzLaw.Acts.Z1500000392.«a1», "0/8", some 7⟩⟩]
theorem r0_ok : r0.all Ref.ok = true := by decide +kernel

end KzLaw.Refs.Z1500000392.R0
