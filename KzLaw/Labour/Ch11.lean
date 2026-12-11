import KzLaw.Labour.Basic
import KzLaw.Acts.K1500000414

/-! # Глава 11. Гарантии и компенсационные выплаты (статьи 124-133) -/

noncomputable section
namespace KzLaw.Labour.Ch11
open Logic KzLaw.Labour KzLaw.Acts.K1500000414

/-! За кем сохраняется место работы. Код причины выбирает статью. -/
namespace KeepJob
abbrev reason := 0
def q : Question := { about := "сохранить за работником место работы (должность)", measures := ["причина: 1 госдолжность, 2 призыв или сборы, 3 резерв, 4 добровольный пожарный, 5 медосмотр, 6 донор крови, 7 учёт по беременности до 12 недель, 8 донор органов, 9 командировка"], provs := [
  rd «a124» "1" (eq reason 1) must "освобождает ... на время привлечения их к государственным или общественным обязанностям ... с сохранением за ними места работы",
  rd «a124» "3" (eq reason 2) must "на период прохождения воинской службы по призыву ... или воинских сборов сохраняется место работы",
  rd «a124-1» "" (eq reason 3) must "За работниками, проходящими воинскую службу в резерве, ... сохраняется место работы",
  rd «a124-2» "" (eq reason 4) must "сохраняются место работы (должность) и средняя заработная плата",
  rd «a125» "" (eq reason 5) must "На время прохождения медицинских осмотров ... сохраняются место работы",
  rd «a126» "" (eq reason 6) must "За работником, являющимся донором, ... сохраняются место работы",
  rd «a126-1» "" (eq reason 7) must "За беременными женщинами на время обследования и постановки на медицинский учет ... сохраняются место работы",
  rd «a126-2» "" (eq reason 8) must "За работником, являющимся донором органов ..., сохраняются место работы",
  rd «a127» "1" (eq reason 9) must "На время командировки за работником сохраняются место работы (должность)"] }
theorem sound : q.Sound := Question.sound_of_check (by decide +kernel)
end KeepJob

namespace KeepPay
abbrev reason := 0
def q : Question := { about := "сохранить среднюю зарплату (те же коды причин)", measures := ["причина"], provs := [
  rd «a124-2» "" (eq reason 4) must "сохраняются место работы (должность) и средняя заработная плата",
  rd «a125» "" (eq reason 5) must "сохраняются место работы (должность) и средняя заработная плата",
  rd «a126» "" (eq reason 6) must "сохраняются место работы (должность) и средняя заработная плата",
  rd «a126-1» "" (eq reason 7) must "сохраняются место работы (должность) и средняя заработная плата",
  rd «a126-2» "" (eq reason 8) must "сохраняются место работы (должность) и средняя заработная плата"] }
theorem sound : q.Sound := Question.sound_of_check (by decide +kernel)
end KeepPay

namespace DutyPay
def q : Question := { about := "оплата за государственные и общественные обязанности, % средней зарплаты по месту работы", measures := [], provs := [
  rd «a124» "2" .always (.atLeast 100) "но не ниже средней заработной платы по месту работы"] }
theorem sound : q.Sound := Question.sound_of_check (by decide +kernel)
end DutyPay

namespace Return
def q : Question := { about := "месяцев после увольнения со службы по призыву, чтобы приступить к работе", measures := [], provs := [
  rd «a124» "3" .always (.atMost 1) "не позднее одного месяца со дня исключения из списков воинской части ... обязан приступить"] }
theorem sound : q.Sound := Question.sound_of_check (by decide +kernel)
end Return

namespace TripCosts
def q : Question := { about := "оплатить командированному суточные, проезд и жильё", measures := [], provs := [
  rd «a127» "2" .always must "Работникам, направляемым в командировки, оплачиваются: суточные ..., расходы по проезду ..., расходы по найму жилого помещения"] }
theorem sound : q.Sound := Question.sound_of_check (by decide +kernel)
end TripCosts

namespace TripSend
abbrev protected_ := 0
abbrev medBan := 1
def q : Question := { about := "направить в командировку", measures := ["моложе 18 лет, беременная или с инвалидностью", "запрещено по медицинским показаниям"], provs := [
  rd «a127» "4" (allOf [yes protected_, yes medBan]) mustNot "допускается, если такая работа не запрещена им по медицинским показаниям"] }
theorem sound : q.Sound := Question.sound_of_check (by decide +kernel)
end TripSend

namespace TripRefuse
abbrev protected_ := 0
abbrev carer := 1
def q : Question := { about := "работник отказывается от командировки", measures := ["моложе 18 лет, беременная или с инвалидностью", "ребёнок до 3 лет или постоянный уход за больным или ребёнком с инвалидностью"], provs := [
  rd «a127» "4" (yes protected_) may "указанные работники вправе отказаться от направления в командировку",
  rd «a127» "5" (yes carer) may "От направления в командировку вправе отказаться работники, имеющие детей в возрасте до трех лет"] }
theorem sound : q.Sound := Question.sound_of_check (by decide +kernel)
end TripRefuse

/-! Профессиональная выплата за вредные условия (ст. 127-3). -/
namespace ProfPay
abbrev age := 0
abbrev months := 1
abbrev left := 2
abbrev pension := 3
def q : Question := { about := "работодатель осуществляет профессиональную выплату", measures := ["возраст, лет", "месяцев уплаты профессиональных пенсионных взносов", "ушёл с вредной работы или переведён", "достиг пенсионного возраста"], provs := [
  rd «a127-3» "1" (allOf [ge age 55, ge months 84, yes left, no pension]) must "при достижении пятидесятипятилетнего возраста и уплате ... не менее восьмидесяти четырех месяцев ... осуществляется профессиональная выплата",
  rd «a127-3» "3" (yes pension) mayNot "осуществляется до достижения получателем такой выплаты пенсионного возраста"] }
theorem sound : q.Sound := Question.sound_of_check (by decide +kernel)
end ProfPay

namespace ProfPaySize
def q : Question := { about := "ежемесячная профессиональная выплата, прожиточных минимумов", measures := [], provs := [
  rd «a127-3» "4" .always (.value 1) "ежемесячно составляет одну величину прожиточного минимума"] }
theorem sound : q.Sound := Question.sound_of_check (by decide +kernel)
end ProfPaySize

namespace Moving
abbrev withEmployer := 0
def q : Question := { about := "возместить расходы на переезд и провоз имущества", measures := ["перевод в другую местность вместе с работодателем"], provs := [
  rd «a128» "1" (yes withEmployer) must "работодатель обязан возместить работнику расходы по: переезду ...; провозу имущества"] }
theorem sound : q.Sound := Question.sound_of_check (by decide +kernel)
end Moving

namespace OwnProperty
abbrev agreed := 0
def q : Question := { about := "выплатить компенсацию за использование личного имущества", measures := ["соглашение сторон и согласие работодателя"], provs := [
  rd «a129» "" (yes agreed) must "По соглашению сторон ... производится компенсационная выплата за использование, износ"] }
theorem sound : q.Sound := Question.sound_of_check (by decide +kernel)
end OwnProperty

namespace Travel
abbrev travelling := 0
def q : Question := { about := "компенсация за дни вне постоянного места жительства", measures := ["работа в пути или разъездная"], provs := [
  rd «a130» "1" (yes travelling) must "производятся компенсационные выплаты за каждый день нахождения вне постоянного места жительства"] }
theorem sound : q.Sound := Question.sound_of_check (by decide +kernel)
end Travel

namespace Field
abbrev field := 0
def q : Question := { about := "выплатить полевое довольствие", measures := ["геологоразведка, топография, изыскания в полевых условиях вне места жительства"], provs := [
  rd «a132» "1" (yes field) must "Полевое довольствие выплачивается работникам геолого-разведочных, топографо-геодезических, изыскательских организаций"] }
theorem sound : q.Sound := Question.sound_of_check (by decide +kernel)
end Field

/-! Выплата при потере работы (ст. 131), месяцев средней зарплаты. Основания по ст. 52 п. 1: подп. 1 ликвидация, подп. 2
сокращение, подп. 3 снижение объёма; ст. 58: работник уходит из-за неисполнения договора работодателем. -/
namespace Severance
abbrev ground := 0
def q : Question := { about := "выплата при потере работы, месяцев средней зарплаты (ground: 1 ликвидация, 2 сокращение, 3 снижение объёма, 4 неисполнение договора работодателем)", measures := ["основание"], provs := [
  rd «a131» "1/1" (eq ground 1) (.atLeast 1) "в случае ликвидации работодателя – юридического лица",
  rd «a131» "1/2" (eq ground 2) (.atLeast 1) "в случае сокращения численности или штата работников",
  rd «a131» "2" (eq ground 3) (.atLeast 2) "в случае снижения объема производства ... в размере средней заработной платы за два месяца",
  rd «a131» "1/3" (eq ground 4) (.atLeast 1) "по инициативе работника в случае неисполнения работодателем условий трудового договора"] }
theorem sound : q.Sound := Question.sound_of_check (by decide +kernel)
end Severance

/-! Пособие по временной нетрудоспособности за счёт работодателя (ст. 133). -/
namespace Sick
abbrev sheet := 0
abbrev except := 1
def q : Question := { about := "выплатить пособие по временной нетрудоспособности", measures := ["лист о временной нетрудоспособности", "случай п. 4: преступление, принудительное лечение, арест, алкоголь или наркотики, отпуск"], provs := [
  rd «a133» "1" (allOf [yes sheet, no except]) must "Работодатель обязан за счет своих средств выплачивать работникам социальное пособие",
  rd «a133» "4" (yes except) mayNot "Социальное пособие по временной нетрудоспособности не выплачивается"] }
theorem sound : q.Sound := Question.sound_of_check (by decide +kernel)
end Sick

namespace SickCap
abbrev special := 0
def q : Question := { about := "пособие за месяц, МРП", measures := ["трудовое увечье, профзаболевание, ветеран, дипломат за границей"], provs := [
  rd «a133» "4-1" (no special) (.atMost 25) "не может превышать двадцатипятикратную величину месячного расчетного показателя"] }
theorem sound : q.Sound := Question.sound_of_check (by decide +kernel)
end SickCap

namespace SickFull
abbrev kind := 0
def q : Question := { about := "пособие, % зарплаты (kind: 1 ветеран, 2 трудовое увечье или профзаболевание, 3 дипломат за границей)", measures := ["категория"], provs := [
  rd «a133» "4-1" (eq kind 1) (.value 100) "работающим ветеранам ... составляет сто процентов заработной платы",
  rd «a133» "4-1" (eq kind 2) (.value 100) "в связи с трудовым увечьем или профессиональным заболеванием работника, составляет сто процентов",
  rd «a133» "4-1" (eq kind 3) (.value 100) "персоналу дипломатической службы ... составляет сто процентов"] }
theorem sound : q.Sound := Question.sound_of_check (by decide +kernel)
end SickFull

def questions : List Question := [KeepJob.q, KeepPay.q, DutyPay.q, Return.q, TripCosts.q, TripSend.q, TripRefuse.q, ProfPay.q,
  ProfPaySize.q, Moving.q, OwnProperty.q, Travel.q, Field.q, Severance.q, Sick.q, SickCap.q, SickFull.q]

def skipped : List (String × String) := [("127-1", "гарантии в зонах бедствия: отсылка к законам"), ("127-2", "гарантии миротворцам: отсылка к законам")]

end KzLaw.Labour.Ch11
end
