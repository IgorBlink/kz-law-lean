import KzLaw.Kernel.Powers
import KzLaw.Acts.K2000000360.S0
import KzLaw.Acts.Z2200000153.S0
import KzLaw.Acts.Z990000353_.S0
namespace KzLaw.Powers.P174
set_option maxHeartbeats 8000000
noncomputable def entries : List Entry := [
  ⟨⟨KzLaw.Acts.K2000000360.«a276», "1", some 0⟩, 8857, 0xe16cfd4b468ce76ff6e5b56271ff78c83d192aaa35650fcbfbe03eaa7020cf20, .accord, .regulation, 553, 445, 461, 462, 491⟩,
  ⟨⟨KzLaw.Acts.K2000000360.«a276», "4", some 11⟩, 8891, 0x530a986d2f127f43b1e5df90962994efb0d484be9364ae1a77f19593efe8efdb, .procedure, .regulator, 535, 486, 509, 510, 532⟩,
  ⟨⟨KzLaw.Acts.Z2200000153.«a23», "1", some 0⟩, 289, 0x6d500c724184219209413633c494a26abc961fe00038646f716547d1f4bce6d1, .accord, .pin, 161, 23, 39, 40, 53⟩,
  ⟨⟨KzLaw.Acts.Z2200000153.«a23», "2", some 4⟩, 297, 0xc6bbaa42213165e4e3c1e4d6b869ad1c47e17b28da5db6115c2895c18598ba42, .accord, .pin, 181, 23, 39, 40, 54⟩,
  ⟨⟨KzLaw.Acts.Z2200000153.«a23», "3", some 8⟩, 305, 0x6ca99d1f53d6ca3214a3b7a22cea804f16ecdb9447de77369ec76f61ac14b6c1, .accord, .pin, 117, 23, 39, 40, 54⟩,
  ⟨⟨KzLaw.Acts.Z990000353_.«a44», "2/7", some 15⟩, 849, 0x7f7b4f6478a647159122b6da2e464cabea9e75383879028d8c408b137b74ac06, .terms, .pin, 99, 24, 50, 51, 64⟩]
theorem anchored : entries.all Entry.valid = true := by decide +kernel
theorem size : entries.length = 6 := by decide +kernel
end KzLaw.Powers.P174
