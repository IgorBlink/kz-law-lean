import KzLaw.Acts.K2600000000.S0
import KzLaw.Acts.Z030000391_.S0

namespace KzLaw.Refs.Z030000391_.R0
open KzLaw

noncomputable def r0 : List Ref := [
  ⟨⟨KzLaw.Acts.Z030000391_.«a5», "2", some 1⟩, ⟨KzLaw.Acts.K2600000000.«a41», "3", some 2⟩⟩,
  ⟨⟨KzLaw.Acts.Z030000391_.«a6», "3", some 24⟩, ⟨KzLaw.Acts.Z030000391_.«a6», "1", some 0⟩⟩,
  ⟨⟨KzLaw.Acts.Z030000391_.«a6», "3", some 24⟩, ⟨KzLaw.Acts.Z030000391_.«a6», "2", some 23⟩⟩,
  ⟨⟨KzLaw.Acts.Z030000391_.«a9», "2", some 17⟩, ⟨KzLaw.Acts.Z030000391_.«a9», "1/2", some 2⟩⟩,
  ⟨⟨KzLaw.Acts.Z030000391_.«a9», "2", some 17⟩, ⟨KzLaw.Acts.Z030000391_.«a9», "1/3", some 3⟩⟩,
  ⟨⟨KzLaw.Acts.Z030000391_.«a9», "2", some 17⟩, ⟨KzLaw.Acts.Z030000391_.«a9», "1/4", some 4⟩⟩,
  ⟨⟨KzLaw.Acts.Z030000391_.«a9», "2", some 17⟩, ⟨KzLaw.Acts.Z030000391_.«a9», "1/5", some 5⟩⟩,
  ⟨⟨KzLaw.Acts.Z030000391_.«a9», "2", some 17⟩, ⟨KzLaw.Acts.Z030000391_.«a9», "1/7", some 7⟩⟩,
  ⟨⟨KzLaw.Acts.Z030000391_.«a9», "2", some 17⟩, ⟨KzLaw.Acts.Z030000391_.«a9», "1/8", some 8⟩⟩,
  ⟨⟨KzLaw.Acts.Z030000391_.«a9», "2", some 17⟩, ⟨KzLaw.Acts.Z030000391_.«a9», "1/10", some 10⟩⟩,
  ⟨⟨KzLaw.Acts.Z030000391_.«a10», "2", some 11⟩, ⟨KzLaw.Acts.Z030000391_.«a10», "1/1", some 1⟩⟩,
  ⟨⟨KzLaw.Acts.Z030000391_.«a10», "2", some 11⟩, ⟨KzLaw.Acts.Z030000391_.«a10», "1/3", some 3⟩⟩]
theorem r0_ok : r0.all Ref.ok = true := by decide +kernel

end KzLaw.Refs.Z030000391_.R0
