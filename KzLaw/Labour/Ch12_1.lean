import KzLaw.Labour.Basic
import KzLaw.Acts.K1500000414

/-! # Глава 12-1. Цифровая кадровая система (статьи 146-3 - 146-5) -/

noncomputable section
namespace KzLaw.Labour.Ch12_1
open Logic KzLaw.Labour KzLaw.Acts.K1500000414

namespace DigitalHR
abbrev publicBody := 0
abbrev exempt := 1
def q : Question := { about := "вести кадровые процессы в цифровой кадровой системе", measures := ["государственное учреждение или субъект квазигосударственного сектора", "исключение ст. 146-3 п. 2: своя система госоргана, спецорганы и Минобороны, Нацбанк-акционер"], provs := [
  rd «a146-4» "1" (allOf [yes publicBody, no exempt]) must "ведут кадровые процессы в цифровой кадровой системе",
  rd «a146-3» "2" (yes exempt) mayNot "Положения настоящей главы не распространяются на"] }
theorem sound : q.Sound := Question.sound_of_check (by decide +kernel)
end DigitalHR

def questions : List Question := [DigitalHR.q]

def skipped : List (String × String) := [("146-5", "ведение системы и доступ к ней: компетенция органов")]

end KzLaw.Labour.Ch12_1
end
