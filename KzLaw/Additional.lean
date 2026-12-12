import KzLaw.Additional.X0
import KzLaw.Additional.X1
import KzLaw.Additional.X2
import KzLaw.Additional.X3
import KzLaw.Additional.X4
import KzLaw.Additional.X5
import KzLaw.Additional.X6
import KzLaw.Additional.X7
import KzLaw.Additional.X8
import KzLaw.Additional.X9
import KzLaw.Additional.X10
import KzLaw.Additional.X11
import KzLaw.Additional.X12
import KzLaw.Additional.X13
import KzLaw.Additional.X14
import KzLaw.Additional.X15
import KzLaw.Additional.X16
import KzLaw.Additional.X17
import KzLaw.Additional.X18

namespace KzLaw.Additional
open KzLaw.Sources
set_option maxRecDepth 10000
set_option maxHeartbeats 9000000
noncomputable def registry := [X0.files, X1.files, X2.files, X3.files, X4.files, X5.files, X6.files, X7.files, X8.files, X9.files, X10.files, X11.files, X12.files, X13.files, X14.files, X15.files, X16.files, X17.files, X18.files]
theorem checked : registry.all (fun xs => xs.all Record.ok) = true := by
  simp only [registry, List.all_cons, List.all_nil, Bool.and_self, X0.checked, X1.checked, X2.checked, X3.checked, X4.checked, X5.checked, X6.checked, X7.checked, X8.checked, X9.checked, X10.checked, X11.checked, X12.checked, X13.checked, X14.checked, X15.checked, X16.checked, X17.checked, X18.checked]
theorem totals : (registry.map List.length).sum = 844 ∧
    (registry.map fun xs => (xs.map (·.articles.length)).sum).sum = 28019 ∧
    (registry.map fun xs => xs.countP (·.marked)).sum = 351 := by decide +kernel
def changes : List Change := [
  ⟨"Z950002733_", "Z2600000296", "43", 3, ⟨2026,7,1⟩, 0x7c25a1da1842f06c54f83da0b89eb07cea8f7b6efba68d9ff0ba52d1a5d495e5, 0xed955086e845769e5c48966d836b0b8f74ea555c1c91a6eb6382c808d69acd85⟩,
  ⟨"Z950002529_", "Z2600000297", "60", 4, ⟨2026,7,1⟩, 0x079fb4a1eaa37f21ff718924426c56307d4f018bd695867baa04eff025fd3d6c, 0xecf44a71b13addf28a5d95cd6c2b0ea68ff8c2ade064f1fe603ced24a7926331⟩,
  ⟨"Z970000101_", "Z2600000297", "60", 5, ⟨2026,7,1⟩, 0x079fb4a1eaa37f21ff718924426c56307d4f018bd695867baa04eff025fd3d6c, 0x68e485555597bd9b097375dde8378582d6be665bc6fbd43f72a05d8cc276402a⟩,
  ⟨"Z080000070_", "Z2600000298", "23", 3, ⟨2026,7,1⟩, 0xf9531f360b072069d99764cb82bc1c09fc5120b86cd9647067fe034affdd2d02, 0x12cbb858038967bba97bb14c4f8d7b63279437f47480353d7576090f2f7d8f64⟩,
  ⟨"Z930004200_", "Z2600000300", "22", 3, ⟨2026,7,1⟩, 0x434433d91aabec9dbc92964544c720393cb1a96cf7b406ea61735ea4c7e60eef, 0x48e9e9d26cad23c3d637f2dec4a468e89582bd65d5c0a71c47f02016571fa754⟩]
theorem linked : changes.all Change.valid = true ∧ changes.length = 5 := by decide +kernel
end KzLaw.Additional
