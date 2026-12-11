import KzLaw.Labour.Basic
import KzLaw.Acts.K1500000414

/-! # Глава 9. Профессиональная подготовка и квалификация (статьи 116-119) -/

noncomputable section
namespace KzLaw.Labour.Ch09
open Logic KzLaw.Labour KzLaw.Acts.K1500000414

namespace TrainingContract
abbrev items := 0
def q : Question := { about := "заключить договор обучения", measures := ["сколько из шести обязательных условий п. 4 в нём есть"], provs := [
  rd «a118» "4" (lt items 6) mustNot "Договор обучения должен содержать: специальность ..., права и обязанности ..., срок обучения и срок отработки ..., порядок возмещения ..., гарантии ..., ответственность сторон"] }
theorem sound : q.Sound := Question.sound_of_check (by decide +kernel)
end TrainingContract

namespace TrainingRelease
abbrev training := 0
abbrev agreed := 1
def q : Question := { about := "освободить обучающегося работника от работы или перевести на неполное время", measures := ["проходит подготовку, переподготовку, повышение или признание квалификации", "соглашение с работодателем"], provs := [
  rd «a118» "5" (allOf [yes training, yes agreed]) may "по соглашению с работодателем могут освобождаться от работы либо выполнять работу на условиях неполного рабочего времени"] }
theorem sound : q.Sound := Question.sound_of_check (by decide +kernel)
end TrainingRelease

namespace Practice
def q : Question := { about := "работодатель предоставляет места для практики и производственного обучения", measures := [], provs := [
  rd «a118» "8" .always must "Работодатели ... предоставляют места для прохождения профессиональной практики, а также производственного обучения"] }
theorem sound : q.Sound := Question.sound_of_check (by decide +kernel)
end Practice

namespace Dual
abbrev dual := 0
def q : Question := { about := "закрепить за обучающимся наставника", measures := ["действует договор о дуальном обучении"], provs := [
  rd «a119» "" (yes dual) must "На основе договора о дуальном обучении предприятие (организация) закрепляет за обучающимся наставника"] }
theorem sound : q.Sound := Question.sound_of_check (by decide +kernel)
end Dual

def questions : List Question := [TrainingContract.q, TrainingRelease.q, Practice.q, Dual.q]

def skipped : List (String × String) := [("116", "понятия главы: определения")]

end KzLaw.Labour.Ch09
end
