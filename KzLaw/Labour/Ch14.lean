import KzLaw.Labour.Basic
import KzLaw.Acts.K1500000414

/-! # Глава 14. Коллективный договор (статьи 156-158) -/

noncomputable section
namespace KzLaw.Labour.Ch14
open Logic KzLaw.Labour KzLaw.Acts.K1500000414

namespace Answer
def q : Question := { about := "рабочих дней, чтобы рассмотреть предложение о коллективных переговорах и вступить в них", measures := [], provs := [
  rd «a156» "2" .always (.atMost 10) "обязана в течение десяти рабочих дней рассмотреть его и вступить в переговоры"] }
theorem sound : q.Sound := Question.sound_of_check (by decide +kernel)
end Answer

namespace One
def q : Question := { about := "коллективных договоров в организации", measures := [], provs := [
  rd «a156» "3" .always (.value 1) "В организации заключается один коллективный договор"] }
theorem sound : q.Sound := Question.sound_of_check (by decide +kernel)
end One

namespace Copies
def q : Question := { about := "экземпляров коллективного договора", measures := [], provs := [
  rd «a156» "6" .always (.atLeast 2) "составляется не менее чем в двух экземплярах"] }
theorem sound : q.Sound := Question.sound_of_check (by decide +kernel)
end Copies

namespace Disagree
def q : Question := { about := "месяцев на подписание с протоколом разногласий", measures := [], provs := [
  rd «a156» "7" .always (.atMost 1) "в течение одного месяца со дня их возникновения"] }
theorem sound : q.Sound := Question.sound_of_check (by decide +kernel)
end Disagree

namespace Change
abbrev both_ := 0
def q : Question := { about := "изменить коллективный договор", measures := ["взаимное согласие сторон"], provs := [
  rd «a156» "8" (no both_) mustNot "производятся только по взаимному согласию сторон"] }
theorem sound : q.Sound := Question.sound_of_check (by decide +kernel)
end Change

namespace Secrets
abbrev secret := 0
def q : Question := { about := "сторона переговоров разглашает полученные сведения", measures := ["сведения — охраняемая законом тайна"], provs := [
  rd «a156» "9" (yes secret) mustNot "не вправе разглашать полученные сведения, если эти сведения составляют государственные секреты"] }
theorem sound : q.Sound := Question.sound_of_check (by decide +kernel)
end Secrets

namespace Submit
def q : Question := { about := "месяцев на представление договора для мониторинга", measures := [], provs := [
  rd «a156» "11" .always (.atMost 1) "в течение одного месяца со дня подписания"] }
theorem sound : q.Sound := Question.sound_of_check (by decide +kernel)
end Submit

namespace Worse
abbrev worse := 0
def q : Question := { about := "применить положение коллективного договора", measures := ["ухудшает положение работников по сравнению с законодательством или соглашениями"], provs := [
  rd «a157» "3" (yes worse) mustNot "Такие положения признаются недействительными и не подлежат применению"] }
theorem sound : q.Sound := Question.sound_of_check (by decide +kernel)
end Worse

namespace Prolong
abbrev proposed := 0
abbrev unlimited := 1
def q : Question := { about := "месяцев продления истёкшего коллективного договора", measures := ["до истечения срока внесено предложение о новом договоре", "договор предусматривает продление без ограничения"], provs := [
  rd «a158» "2" (allOf [yes proposed, no unlimited]) (.atMost 12) "считается продленным ..., но не более чем на срок до одного года, при условии, что ... внесено предложение"] }
theorem sound : q.Sound := Question.sound_of_check (by decide +kernel)
end Prolong

def questions : List Question := [Answer.q, One.q, Copies.q, Disagree.q, Change.q, Secrets.q, Submit.q, Worse.q, Prolong.q]

def skipped : List (String × String) := []

end KzLaw.Labour.Ch14
end
