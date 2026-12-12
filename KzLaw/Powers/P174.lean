import KzLaw.Kernel.Powers
import KzLaw.Acts.Z940007000_.S0
namespace KzLaw.Powers.P174
set_option maxHeartbeats 8000000
noncomputable def entries : List Entry := [
  ⟨⟨KzLaw.Acts.Z940007000_.«a26», "", none⟩, 949, 0x2aba25369be8fc02f258800b17aed3057cbab89c9ab0375e96f1f42cf9de8e65, .accord, .legislation, 242, 18, 34, 35, 85⟩]
theorem anchored : entries.all Entry.valid = true := by decide +kernel
theorem size : entries.length = 1 := by decide +kernel
end KzLaw.Powers.P174
