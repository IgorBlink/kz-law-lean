import KzLaw.Kernel.Sanctions
import KzLaw.Acts.K1400000235.S2

namespace KzLaw.Sanctions.S38
set_option maxHeartbeats 7000000
noncomputable def rules : List Rule := [
  ⟨⟨KzLaw.Acts.K1400000235.«a681», "", none⟩, 13423, 0x85174f987df4430d3e0ccc53834f2d90985e6b6a5a52611c21579dd122c4e387, 58, .fine, false, [⟨.fine, .general, .exact, 100, 100, 23, 57, .direct⟩]⟩]
theorem checked : rules.all Rule.valid = true := by decide +kernel
theorem counts : metrics rules = [1, 1, 0, 0, 0] := by decide +kernel
end KzLaw.Sanctions.S38
