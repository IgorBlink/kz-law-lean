import KzLaw.Acts.K2600000000.S0
import KzLaw.Acts.Z2600000297.S0

namespace KzLaw.Refs.Z2600000297.R0
open KzLaw

noncomputable def r0 : List Ref := [
  ⟨⟨KzLaw.Acts.Z2600000297.«a4», "3", some 2⟩, ⟨KzLaw.Acts.K2600000000.«a51», "3", some 2⟩⟩,
  ⟨⟨KzLaw.Acts.Z2600000297.«a21», "3", some 2⟩, ⟨KzLaw.Acts.K2600000000.«a60», "3", some 2⟩⟩,
  ⟨⟨KzLaw.Acts.Z2600000297.«a24», "2", some 1⟩, ⟨KzLaw.Acts.K2600000000.«a58», "3", some 2⟩⟩,
  ⟨⟨KzLaw.Acts.Z2600000297.«a27», "3", some 2⟩, ⟨KzLaw.Acts.Z2600000297.«a27», "2", some 1⟩⟩,
  ⟨⟨KzLaw.Acts.Z2600000297.«a27», "5", some 4⟩, ⟨KzLaw.Acts.K2600000000.«a62», "3", some 2⟩⟩,
  ⟨⟨KzLaw.Acts.Z2600000297.«a34», "", none⟩, ⟨KzLaw.Acts.K2600000000.«a60», "6", some 21⟩⟩,
  ⟨⟨KzLaw.Acts.Z2600000297.«a39», "2", some 1⟩, ⟨KzLaw.Acts.K2600000000.«a50», "2", some 1⟩⟩,
  ⟨⟨KzLaw.Acts.Z2600000297.«a39», "2", some 1⟩, ⟨KzLaw.Acts.K2600000000.«a50», "3", some 2⟩⟩,
  ⟨⟨KzLaw.Acts.Z2600000297.«a39», "2", some 1⟩, ⟨KzLaw.Acts.K2600000000.«a56», "0/17", some 16⟩⟩,
  ⟨⟨KzLaw.Acts.Z2600000297.«a39», "2", some 1⟩, ⟨KzLaw.Acts.K2600000000.«a56», "0/18", some 17⟩⟩,
  ⟨⟨KzLaw.Acts.Z2600000297.«a44», "5", some 9⟩, ⟨KzLaw.Acts.Z2600000297.«a44», "4/1", some 4⟩⟩,
  ⟨⟨KzLaw.Acts.Z2600000297.«a44», "5", some 9⟩, ⟨KzLaw.Acts.Z2600000297.«a44», "4/2", some 5⟩⟩,
  ⟨⟨KzLaw.Acts.Z2600000297.«a44», "5", some 9⟩, ⟨KzLaw.Acts.Z2600000297.«a44», "4/3", some 6⟩⟩,
  ⟨⟨KzLaw.Acts.Z2600000297.«a44», "6", some 10⟩, ⟨KzLaw.Acts.Z2600000297.«a44», "4/4", some 7⟩⟩,
  ⟨⟨KzLaw.Acts.Z2600000297.«a44», "6", some 10⟩, ⟨KzLaw.Acts.Z2600000297.«a44», "4/5", some 8⟩⟩,
  ⟨⟨KzLaw.Acts.Z2600000297.«a46», "2/11", some 12⟩, ⟨KzLaw.Acts.Z2600000297.«a17», "4", some 3⟩⟩,
  ⟨⟨KzLaw.Acts.Z2600000297.«a51», "1", some 0⟩, ⟨KzLaw.Acts.K2600000000.«a65», "0/8", some 7⟩⟩,
  ⟨⟨KzLaw.Acts.Z2600000297.«a51», "4/2", some 5⟩, ⟨KzLaw.Acts.K2600000000.«a65», "0/8", some 7⟩⟩]
theorem r0_ok : r0.all Ref.ok = true := by decide +kernel

end KzLaw.Refs.Z2600000297.R0
