import KzLaw.Labour.Basic
import KzLaw.Acts.K1500000414

/-! # Глава 17. Безопасность и охрана труда: общие положения (статьи 179-180) -/

noncomputable section
namespace KzLaw.Labour.Ch17
open Logic KzLaw.Labour KzLaw.Acts.K1500000414

namespace Cost
def q : Question := { about := "расходы работника на безопасность и охрану труда, тенге", measures := [], provs := [
  rd «a180» "3" .always (.value 0) "Работники не несут расходов на эти цели"] }
theorem sound : q.Sound := Question.sound_of_check (by decide +kernel)
end Cost

namespace Binding
def q : Question := { about := "работодатель и работник исполняют требования безопасности и охраны труда", measures := [], provs := [
  rd «a180» "2" .always must "обязательны для исполнения работодателями и работниками"] }
theorem sound : q.Sound := Question.sound_of_check (by decide +kernel)
end Binding

def questions : List Question := [Cost.q, Binding.q]

def skipped : List (String × String) := [("179", "государственное регулирование: перечень")]

end KzLaw.Labour.Ch17
end
