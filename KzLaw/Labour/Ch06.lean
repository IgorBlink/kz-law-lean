import KzLaw.Labour.Basic
import KzLaw.Acts.K1500000414

/-! # Глава 6. Рабочее время (статьи 67-79) -/

noncomputable section
namespace KzLaw.Labour.Ch06
open Logic KzLaw.Labour KzLaw.Acts.K1500000414

/-! Предел рабочей недели (ст. 68 п. 1, ст. 69). Потолки не сталкиваются: действует меньший. -/
namespace Weekly
abbrev age := 0
abbrev harmful := 1
abbrev disabled := 2
def q : Question := { about := "рабочих часов в неделю", measures := ["возраст, лет", "тяжёлые, вредные или опасные работы по Списку", "инвалидность первой или второй группы"], provs := [
  rd «a68» "1" .always (.atMost 40) "Нормальная продолжительность рабочего времени не должна превышать 40 часов в неделю",
  rd «a69» "1/1" (allOf [ge age 14, lt age 16]) (.atMost 24) "для возраста от четырнадцати до шестнадцати лет – не более 24 часов в неделю",
  rd «a69» "1/2" (allOf [ge age 16, lt age 18]) (.atMost 36) "в возрасте от шестнадцати до восемнадцати лет – не более 36 часов в неделю",
  rd «a69» "2" (yes harmful) (.atMost 36) "занятых на тяжелых работах, работах с вредными и (или) опасными условиями труда ... не более 36 часов в неделю",
  rd «a69» "3" (yes disabled) (.atMost 36) "Работникам с инвалидностью первой и второй групп ... не более 36 часов в неделю"] }
theorem sound : q.Sound := Question.sound_of_check (by decide +kernel)
/-- 15-летнему — 24 часа: потолки 40 и 24, меньший действует. -/
example : q.answers [15, 0, 0] = [.atMost 40, .atMost 24] := by decide +kernel
end Weekly

/-! Сокращённое время несовершеннолетних (ст. 69 п. 1). Пункт устанавливает его «для работников, не достигших
восемнадцатилетнего возраста», но называет потолки только от 14 до 16 и от 16 до 18 лет. Ст. 31 п. 2 подп. 3 разрешает
договор с лицом моложе 14 лет (кино, театр, цирк). Для него сокращённой нормы нет: пробел. -/
namespace MinorHours
abbrev age := 0
def q : Question := { about := "сокращённая продолжительность рабочей недели работника моложе 18 лет, часов", measures := ["возраст, лет"], provs := [
  rd «a69» "1/1" (allOf [ge age 14, lt age 16]) (.atMost 24) "для возраста от четырнадцати до шестнадцати лет – не более 24 часов в неделю",
  rd «a69» "1/2" (allOf [ge age 16, lt age 18]) (.atMost 36) "в возрасте от шестнадцати до восемнадцати лет – не более 36 часов в неделю"] }
theorem sound : q.Sound := Question.sound_of_check (by decide +kernel)
/-- Пробел: среди работников моложе 18 лет есть возраст, которому п. 1 не даёт сокращённой нормы. -/
theorem gap : ¬ q.law.toLaw.Complete (fun x => (lt age 18).eval x = true) :=
  Question.incomplete_of_check (by decide +kernel)
/-- Это возраст моложе 14 лет: 13-летнему актёру норма не названа. -/
example : q.answers [13] = [] := by decide +kernel
end MinorHours

/-! Продолжительность ежедневной работы (ст. 71 п. 4, 6; ст. 73-1 п. 1; ст. 68 п. 3). -/
namespace Daily
abbrev sliding := 0
abbrev other := 1
def q : Question := { about := "часов ежедневной работы (смены)", measures := ["скользящий график с суммированным учётом", "иной случай Кодекса или закона: творческие работники, СМИ, спортсмены, суммированный учёт, вахта"], provs := [
  rd «a71» "4" (allOf [no sliding, no other]) (.atMost 8) "Продолжительность ежедневной работы не может превышать 8 часов, за исключением случаев, предусмотренных настоящим Кодексом",
  rd «a73-1» "1" (yes sliding) (.atMost 11) "скользящий график ... с соблюдением ограничений ежедневной продолжительности рабочего времени не более 11 часов"] }
theorem sound : q.Sound := Question.sound_of_check (by decide +kernel)
end Daily

namespace WithSecondJob
def q : Question := { about := "часов в день на основной работе и по совместительству вместе", measures := [], provs := [
  rd «a68» "3" .always (.atMost 12) "не должна превышать норму продолжительности ежедневной работы, установленную пунктом 4 статьи 71 (8 часов), более чем на 4 часа"] }
theorem sound : q.Sound := Question.sound_of_check (by decide +kernel)
end WithSecondJob

namespace PartTime
abbrev applied := 0
abbrev entitled := 1
abbrev agreed := 2
def q : Question := { about := "установить работнику неполное рабочее время", measures := ["письменное заявление работника", "беременная, родитель ребёнка до трёх лет, ухаживающий за больным членом семьи", "письменное соглашение сторон"], provs := [
  rd «a70» "3" (allOf [yes applied, yes entitled]) must "по письменному заявлению беременной женщины, одного из родителей ... обязан установить им режим неполного рабочего времени",
  rd «a70» "1" (yes agreed) may "по письменному соглашению между работником и работодателем работнику может устанавливаться неполное рабочее время"] }
theorem sound : q.Sound := Question.sound_of_check (by decide +kernel)
end PartTime

namespace JointEmployment
abbrev listed := 0
abbrev agreed := 1
def q : Question := { about := "применить совместное трудоустройство", measures := ["уход за больным, родитель ребёнка до 3, одинокий родитель, учащийся, до пенсии меньше 2 лет или пенсионер", "соглашение сторон"], provs := [
  rd «a68» "4" (allOf [yes listed, yes agreed]) may "допускается по соглашению сторон применение совместного трудоустройства",
  rd «a68» "4" (anyOf [no listed, no agreed]) mustNot "работникам, осуществляющим уход ... допускается по соглашению сторон (другим — нет)"] }
theorem sound : q.Sound := Question.sound_of_check (by decide +kernel)
end JointEmployment

namespace Split
abbrev intensity := 0
abbrev initiative := 1
def q : Question := { about := "разделить рабочий день на части", measures := ["работы с различной интенсивностью", "по инициативе работника"], provs := [
  rd «a72» "1" (anyOf [yes intensity, yes initiative]) may "Разделение ежедневной работы ... допускается: на работах с различной интенсивностью ...; по инициативе работника",
  rd «a72» "1" (allOf [no intensity, no initiative]) mustNot "допускается (только в этих случаях)"] }
theorem sound : q.Sound := Question.sound_of_check (by decide +kernel)
end Split

namespace ShiftSchedule
abbrev hired := 0
def q : Question := { about := "за сколько календарных дней до введения доводится график сменности", measures := ["приём или перевод на сменную работу"], provs := [
  rd «a73» "3" (no hired) (.atLeast 10) "не позднее чем за десять календарных дней до введения их в действие"] }
theorem sound : q.Sound := Question.sound_of_check (by decide +kernel)
end ShiftSchedule

namespace DoubleShift
abbrev art86 := 0
def q : Question := { about := "привлечь работника к работе две смены подряд", measures := ["случай ст. 86"], provs := [
  rd «a73» "4" (no art86) mustNot "Привлечение работника к работе в течение двух рабочих смен подряд запрещается, за исключением случаев, предусмотренных статьей 86"] }
theorem sound : q.Sound := Question.sound_of_check (by decide +kernel)
end DoubleShift

/-! Учётные периоды (ст. 73-1 п. 2, ст. 74 п. 4, ст. 75 п. 3), месяцев. -/
namespace Periods
abbrev kind := 0
def q : Question := { about := "учётный период, месяцев (kind: 1 скользящий график, 2 гибкое время, 3 суммированный учёт)", measures := ["режим"], provs := [
  rd «a73-1» "2" (eq kind 1) (.atMost 3) "но не более квартала",
  rd «a74» "4" (eq kind 2) (.atMost 6) "Учетный период при гибком рабочем времени не может превышать шесть месяцев",
  rd «a75» "3" (eq kind 3) (.atMost 12) "может быть любой календарный период, но не более чем один год"] }
theorem sound : q.Sound := Question.sound_of_check (by decide +kernel)
end Periods

namespace Summarized
abbrev continuous := 0
abbrev age := 1
abbrev pregnant := 2
abbrev over8 := 3
abbrev group1 := 4
abbrev banned := 5
def q : Question := { about := "применить суммированный учёт рабочего времени", measures := ["непрерывное производство, норму нельзя соблюсти", "возраст, лет", "беременная", "смена дольше 8 часов", "инвалидность первой группы", "экспертная комиссия запретила режим (II, III группа)"], provs := [
  rd «a75» "1" (allOf [yes continuous, ge age 18, anyOf [no pregnant, no over8], no group1, no banned]) may "применяется в непрерывно действующих производствах ...",
  rd «a75» "6" (lt age 18) mustNot "Привлечение работников, не достигших возраста восемнадцати лет, к работе с применением суммированного учета ... не допускается",
  rd «a75» "7" (allOf [yes pregnant, yes over8]) mustNot "для беременных женщин не допускается, если продолжительность рабочего дня ... будет превышать восемь часов",
  rd «a75» "8" (yes group1) mustNot "Не допускается ... для работников с инвалидностью первой группы",
  rd «a75» "8" (yes banned) mustNot "Не может устанавливаться ... если такой режим запрещен им на основании заключения экспертной профпатологической комиссии"] }
theorem sound : q.Sound := Question.sound_of_check (by decide +kernel)
end Summarized

namespace Night
abbrev hour := 0
def q : Question := { about := "час относится к ночному времени (1) или нет (0)", measures := ["час суток, 0-23"], provs := [
  rd «a76» "1" (anyOf [ge hour 22, lt hour 6]) (.value 1) "Ночным считается время с 22 до 6 часов",
  rd «a76» "1" (allOf [ge hour 6, lt hour 22]) (.value 0) "Ночным считается время с 22 до 6 часов"] }
theorem sound : q.Sound := Question.sound_of_check (by decide +kernel)
end Night

/-! Работа в ночное время (ст. 76 п. 2-4). «Допускается только с согласия» (п. 3) — необходимое условие, а не разрешение. -/
namespace NightWork
abbrev age := 0
abbrev pregnant := 1
abbrev disabled := 2
abbrev consent := 3
abbrev medBan := 4
abbrev childUnder7 := 5
abbrev disabledChild := 6
def q : Question := { about := "привлечь к работе в ночное время", measures := ["возраст, лет", "беременная со справкой", "лицо с инвалидностью", "письменное согласие", "медицинское заключение запрещает", "женщина с ребёнком до 7 лет или воспитывающий его без матери", "воспитывает ребёнка с инвалидностью до 18 лет"], provs := [
  rd «a76» "2" (lt age 18) mustNot "К работе в ночное время не допускаются: работники, не достигшие восемнадцатилетнего возраста",
  rd «a76» "2" (yes pregnant) mustNot "беременные женщины, предоставившие работодателю справку о беременности",
  rd «a76» "3" (allOf [yes disabled, anyOf [no consent, yes medBan]]) mustNot "работников с инвалидностью допускается только с их письменного согласия при условии, что такая работа не запрещена",
  rd «a76» "4/1" (allOf [yes childUnder7, no consent]) mustNot "не вправе привлекать ... без письменного согласия: женщин, имеющих детей в возрасте до семи лет",
  rd «a76» "4/2" (allOf [yes disabledChild, no consent]) mustNot "работников, воспитывающих детей с инвалидностью до восемнадцати лет"] }
theorem sound : q.Sound := Question.sound_of_check (by decide +kernel)
end NightWork

/-! Сверхурочная работа без согласия (ст. 77). П. 3 запрещает её беременным, несовершеннолетним и лицам с инвалидностью
вовсе; случаи п. 2 снимают только требование согласия. -/
namespace Overtime
abbrev consent := 0
abbrev case77 := 1
abbrev pregnant := 2
abbrev age := 3
abbrev disabled := 4
def q : Question := { about := "привлечь к сверхурочной работе без согласия работника", measures := ["письменное согласие", "случай ст. 77 п. 2: оборона, ЧС, авария, жизнеобеспечение, неявка сменщика, экстренная помощь", "беременная со справкой", "возраст, лет", "лицо с инвалидностью"], provs := [
  rd «a77» "1" (allOf [no consent, no case77]) mustNot "Привлечение к сверхурочным работам допускается только с письменного согласия работника",
  rd «a77» "2" (allOf [yes case77, no pregnant, ge age 18, no disabled]) may "Сверхурочные работы без согласия работника допускаются в следующих случаях",
  rd «a77» "3/1" (yes pregnant) mustNot "К сверхурочной работе не допускаются: беременные женщины",
  rd «a77» "3/2" (lt age 18) mustNot "не достигшие восемнадцатилетнего возраста",
  rd «a77» "3/3" (yes disabled) mustNot "лица с инвалидностью"] }
theorem sound : q.Sound := Question.sound_of_check (by decide +kernel)
end Overtime

/-! Предельные сверхурочные (ст. 78). Ограничения не действуют в случаях ст. 77 п. 2 подп. 1 и 4. -/
namespace OvertimeDay
abbrev harmful := 0
abbrev exempt := 1
def q : Question := { about := "сверхурочных часов в сутки", measures := ["тяжёлые, вредные или опасные работы", "случай ст. 77 п. 2 подп. 1) или 4)"], provs := [
  rd «a78» "1" (no exempt) (.atMost 2) "не должны превышать для каждого работника в течение суток два часа",
  rd «a78» "1" (allOf [yes harmful, no exempt]) (.atMost 1) "а на тяжелых работах, работах с вредными и (или) опасными условиями труда – один час"] }
theorem sound : q.Sound := Question.sound_of_check (by decide +kernel)
end OvertimeDay

namespace OvertimeTotal
abbrev summarized := 0
abbrev exempt := 1
abbrev period := 2
def q : Question := { about := "сверхурочных часов за период (period: 1 месяц, 2 год)", measures := ["суммированный учёт", "случай ст. 77 п. 2 подп. 1) или 4)", "период"], provs := [
  rd «a78» "2" (allOf [no summarized, no exempt, eq period 1]) (.atMost 12) "двенадцать часов в месяц при четырехдневной, пятидневной и шестидневной рабочей неделе",
  rd «a78» "2" (allOf [yes summarized, no exempt, eq period 2]) (.atMost 120) "и сто двадцать часов в год – при установлении суммированного учета"] }
theorem sound : q.Sound := Question.sound_of_check (by decide +kernel)
end OvertimeTotal

def questions : List Question := [Weekly.q, MinorHours.q, Daily.q, WithSecondJob.q, PartTime.q, JointEmployment.q, Split.q,
  ShiftSchedule.q, DoubleShift.q, Periods.q, Summarized.q, Night.q, NightWork.q, Overtime.q, OvertimeDay.q, OvertimeTotal.q]

def gaps : List Question := [MinorHours.q]

def skipped : List (String × String) := [("67", "виды рабочего времени: определения"), ("79", "учёт рабочего времени: обязанность без условий")]

end KzLaw.Labour.Ch06
end
