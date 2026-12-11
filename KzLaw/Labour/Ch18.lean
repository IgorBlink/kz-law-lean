import KzLaw.Labour.Basic
import KzLaw.Acts.K1500000414

/-! # Глава 18. Права и обязанности в области безопасности и охраны труда (статьи 181-182-1) -/

noncomputable section
namespace KzLaw.Labour.Ch18
open Logic KzLaw.Labour KzLaw.Acts.K1500000414

/-! Отказ от работы при угрозе (ст. 181 п. 1 подп. 5; для работника направляющей стороны ст. 137-1 п. 9). -/
namespace Refuse
abbrev noPPE := 0
abbrev threat := 1
abbrev notified := 2
def q : Question := { about := "работник отказывается выполнять работу", measures := ["не выданы средства защиты", "угроза здоровью или жизни", "письменно известил руководителя или работодателя"], provs := [
  rd «a181» "1/5" (allOf [anyOf [yes noPPE, yes threat], yes notified]) may "отказ от выполнения работы в случае необеспечения ... средствами ... защиты и при возникновении ситуации, создающей угрозу",
  rd «a137-1» "9" (allOf [yes threat, yes notified]) may "имеет право на отказ от выполнения работы при возникновении ситуации, создающей угрозу его здоровью или жизни"] }
theorem sound : q.Sound := Question.sound_of_check (by decide +kernel)
end Refuse

namespace KeepPay
abbrev stopped := 0
def q : Question := { about := "сохранить зарплату", measures := ["работа организации приостановлена из-за нарушений безопасности"], provs := [
  rd «a181» "1/8" (yes stopped) must "сохранение заработной платы на время приостановки работы организации"] }
theorem sound : q.Sound := Question.sound_of_check (by decide +kernel)
end KeepPay

namespace Report
abbrev injury := 0
def q : Question := { about := "работник немедленно сообщает работодателю", measures := ["травма, признаки профзаболевания или угроза жизни"], provs := [
  rd «a181» "2/2" (yes injury) must "немедленно сообщать работодателю ... о каждой производственной травме",
  rd «a181-1» "2/2" (yes injury) must "немедленно сообщать работодателю или представителю принимающей стороны"] }
theorem sound : q.Sound := Question.sound_of_check (by decide +kernel)
end Report

namespace Loads
abbrev minor := 0
abbrev woman := 1
abbrev over := 2
def q : Question := { about := "допустить переноску тяжестей", measures := ["моложе 18 лет", "женщина", "тяжесть выше предельной нормы для этой группы"], provs := [
  rd «a182» "2/6" (allOf [yes minor, yes over]) mustNot "не допускать к переноске ... работников, не достигших восемнадцатилетнего возраста, тяжестей, превышающих ... предельные нормы",
  rd «a182» "2/7" (allOf [yes woman, yes over]) mustNot "не допускать подъема и перемещения вручную женщинами тяжестей, превышающих ... предельных норм",
  rd «a182-1» "2/5" (allOf [yes minor, yes over]) mustNot "не допускать работников направляющей стороны, не достигших восемнадцатилетнего возраста",
  rd «a182-1» "2/6" (allOf [yes woman, yes over]) mustNot "не допускать подъема и перемещения вручную женщинами"] }
theorem sound : q.Sound := Question.sound_of_check (by decide +kernel)
end Loads

namespace Periods
abbrev kind := 0
def q : Question := { about := "месяцев между событиями (kind: 1 обучение руководителей по охране труда, 2 отчёт в орган по труду, 3 аттестация производственных объектов)", measures := ["вид"], provs := [
  rd «a182» "2/3" (eq kind 1) (.atMost 36) "периодически не реже одного раза в три года",
  rd «a182» "2/9" (eq kind 2) (.atMost 3) "один раз в квартал предоставлять",
  rd «a182» "2/12" (eq kind 3) (.atMost 60) "периодическую, не реже чем один раз в пять лет, аттестацию",
  rd «a183» "2" (eq kind 3) (.atMost 60) "периодически не реже чем один раз в пять лет"] }
theorem sound : q.Sound := Question.sound_of_check (by decide +kernel)
end Periods

namespace Insure
def q : Question := { about := "страховать работника от несчастных случаев", measures := [], provs := [
  rd «a182» "2/14" .always must "страховать работника от несчастных случаев при исполнении им трудовых (служебных) обязанностей"] }
theorem sound : q.Sound := Question.sound_of_check (by decide +kernel)
end Insure

namespace Exams
abbrev harmful := 0
abbrev required := 1
def q : Question := { about := "провести за свой счёт медицинские осмотры", measures := ["тяжёлые, вредные или опасные работы", "осмотр предусмотрен законом, соглашением, договором, переводом или признаками профзаболевания"], provs := [
  rd «a185» "1" (yes harmful) must "обязан организовывать проведение периодических медицинских осмотров ... работников, занятых на тяжелых работах",
  rd «a182» "2/17" (yes required) must "проводить за счет собственных средств обязательные, периодические ... медицинские осмотры"] }
theorem sound : q.Sound := Question.sound_of_check (by decide +kernel)
end Exams

namespace Staffing
abbrev results := 0
def q : Question := { about := "заключить договор о предоставлении персонала", measures := ["принимающая сторона представила результаты аттестации"], provs := [
  rd «a182-1» "2/1" (no results) mustNot "запрещается заключение договора на оказание услуг по предоставлению персонала"] }
theorem sound : q.Sound := Question.sound_of_check (by decide +kernel)
end Staffing

def questions : List Question := [Refuse.q, KeepPay.q, Report.q, Loads.q, Periods.q, Insure.q, Exams.q, Staffing.q]

def skipped : List (String × String) := []

end KzLaw.Labour.Ch18
end
