import KzLaw.Labour.Basic
import KzLaw.Acts.K1500000414

/-! # Глава 12. Особенности труда отдельных категорий работников (статьи 134-146-2)

Правила, которые сталкиваются с общими нормами других глав (сезонные работы, вахта, дистанционная работа, руководители,
домашние работники), разобраны в `KzLaw.Labour.Cross`. -/

noncomputable section
namespace KzLaw.Labour.Ch12
open Logic KzLaw.Labour KzLaw.Acts.K1500000414

namespace SeasonTerm
def q : Question := { about := "срок сезонных работ, месяцев", measures := [], provs := [
  rd «a134» "1" .always (.atMost 12) "выполняются в течение определенного периода (сезона), но не более одного года"] }
theorem sound : q.Sound := Question.sound_of_check (by decide +kernel)
end SeasonTerm

namespace SeasonEnd
abbrev stopDays := 0
abbrev sickMonths := 1
def q : Question := { about := "расторгнуть сезонный договор по особому основанию ст. 134 п. 4", measures := ["дней приостановки работ по производственным причинам", "месяцев неявки подряд из-за нетрудоспособности"], provs := [
  rd «a134» "4/1" (gt stopDays 14) may "приостановки работ у работодателя на срок более двух недель",
  rd «a134» "4/2" (ge sickMonths 1) may "неявки работника на работу в течение одного месяца подряд вследствие временной нетрудоспособности"] }
theorem sound : q.Sound := Question.sound_of_check (by decide +kernel)
end SeasonEnd

namespace RotationAccess
abbrev age := 0
abbrev weeks := 1
abbrev certificate := 2
abbrev group1 := 3
abbrev contra := 4
def q : Question := { about := "привлечь к работе вахтовым методом", measures := ["возраст, лет", "недель беременности (0 — не беременна)", "справка о беременности", "инвалидность первой группы с медицинским заключением", "работа противопоказана по медицинскому заключению"], provs := [
  rd «a135» "3" (lt age 18) mustNot "не допускаются работники, не достигшие восемнадцатилетнего возраста",
  rd «a135» "3" (allOf [ge weeks 12, yes certificate]) mustNot "беременные женщины со сроком беременности двенадцать и более недель, предоставившие справку",
  rd «a135» "3" (yes group1) mustNot "лица с инвалидностью первой группы со дня предоставления медицинского заключения",
  rd «a135» "3" (yes contra) mustNot "если такие работы им не противопоказаны на основании медицинских заключений",
  rd «a135» "3" (allOf [ge age 18, anyOf [lt weeks 12, no certificate], no group1, no contra]) may "Иные работники могут привлекаться к работам, выполняемым вахтовым методом"] }
theorem sound : q.Sound := Question.sound_of_check (by decide +kernel)
end RotationAccess

/-! Продолжительность вахты (ст. 135 п. 4). Исключения сказаны в том же пункте, поэтому входят в условия. -/
namespace RotationLength
abbrev consent := 0
abbrev seaman := 1
abbrev emergency := 2
def q : Question := { about := "календарных дней вахты", measures := ["письменное согласие работника", "член экипажа морского судна", "ЧС, военное положение, авария, карантин, угроза жизни"], provs := [
  rd «a135» "4" (allOf [no consent, no emergency]) (.atMost 15) "Продолжительность вахты не может превышать пятнадцать календарных дней",
  rd «a135» "4" (allOf [yes consent, no seaman, no emergency]) (.atMost 30) "С письменного согласия работника ... может быть увеличена до тридцати календарных дней",
  rd «a135» "4" (allOf [yes consent, yes seaman, no emergency]) (.atMost 120) "Для членов экипажей морских судов ... до ста двадцати календарных дней"] }
theorem sound : q.Sound := Question.sound_of_check (by decide +kernel)
end RotationLength

namespace RotationPeriod
def q : Question := { about := "учётный период при вахте, месяцев", measures := [], provs := [
  rd «a135» "5" .always (.atMost 12) "за квартал или иной более длительный период, но не более одного календарного года",
  rd «a75» "3" .always (.atMost 12) "не более чем один год"] }
theorem sound : q.Sound := Question.sound_of_check (by decide +kernel)
end RotationPeriod

namespace RotationMeal
abbrev over8 := 0
def q : Question := { about := "перерыв для отдыха и питания на вахте, минут", measures := ["смена дольше 8 часов"], provs := [
  rd «a81» "1" .always (.atLeast 30) "продолжительностью не менее получаса",
  rd «a135» "6" (yes over8) (.atLeast 60) "При продолжительности рабочей смены более восьми часов перерыв ... не менее одного часа"] }
theorem sound : q.Sound := Question.sound_of_check (by decide +kernel)
end RotationMeal

namespace RotationCare
abbrev rotation := 0
def q : Question := { about := "обеспечить жильём, питанием и доставкой", measures := ["работа вахтовым методом"], provs := [
  rd «a135» "2" (yes rotation) must "обязан обеспечивать ... жильем и организовать их питание ..., доставку от пункта сбора до места работы и обратно"] }
theorem sound : q.Sound := Question.sound_of_check (by decide +kernel)
end RotationCare

namespace HomeWork
abbrev items := 0
def q : Question := { about := "заключить договор о работе на дому", measures := ["сколько из трёх обязательных условий п. 3 в нём есть"], provs := [
  rd «a137» "3" (lt items 3) mustNot "В трудовом договоре о выполнении работы на дому в обязательном порядке должны быть предусмотрены условия"] }
theorem sound : q.Sound := Question.sound_of_check (by decide +kernel)
end HomeWork

/-! Предоставление персонала (ст. 137-1). Перечень п. 3 закрыт («допускается в следующих случаях»), запреты п. 2 и п. 5
сказаны в той же статье. -/
namespace Staffing
abbrev case_ := 0
abbrev strike := 1
abbrev refusers := 2
abbrev idle := 3
abbrev insured := 4
abbrev harmfulNoAtt := 5
def q : Question := { about := "направить работника к принимающей стороне", measures := ["случай: 1 домашнее хозяйство, 2 определённая работа, 3 замещение отсутствующего, 4 сезонная работа, иное", "замена бастующих", "замена отказавшихся от работы (не по здоровью)", "простой, банкротство или неполное время ради сохранения мест", "застрахован от несчастных случаев", "вредная работа без результатов аттестации или без ознакомления"], provs := [
  rd «a137-1» "3" (allOf [ge case_ 1, le case_ 4, no strike, no refusers, no idle, yes insured, no harmfulNoAtt]) may "Допускается направление ... в следующих случаях",
  rd «a137-1» "3" (anyOf [eq case_ 0, gt case_ 4]) mustNot "Допускается направление ... в следующих случаях (иных — нет)",
  rd «a137-1» "5/1" (yes strike) mustNot "замены работников, участвующих в забастовке",
  rd «a137-1» "5/2" (yes refusers) mustNot "замены работников, отказавшихся от выполнения работы ..., за исключением ухудшения состояния здоровья",
  rd «a137-1» "5/3" (yes idle) mustNot "простоя, осуществления процедуры банкротства, введения режима неполного рабочего времени",
  rd «a137-1» "2" (no insured) mustNot "Направляющая сторона не вправе направлять ... работника ..., незастрахованного",
  rd «a137-1» "2" (yes harmfulNoAtt) mustNot "для выполнения тяжелых работ ... допускается при условии наличия результатов аттестации ... а также ознакомления"] }
theorem sound : q.Sound := Question.sound_of_check (by decide +kernel)
end Staffing

namespace StaffingDiscipline
def q : Question := { about := "рабочих дней на уведомление направляющей стороны о нарушении дисциплины", measures := [], provs := [
  rd «a137-1» "12" .always (.atMost 5) "в течение пяти рабочих дней со дня обнаружения данного факта уведомляет направляющую сторону"] }
theorem sound : q.Sound := Question.sound_of_check (by decide +kernel)
end StaffingDiscipline

namespace RemoteSet
abbrev agreed := 0
abbrev emergency := 1
def q : Question := { about := "установить дистанционную работу", measures := ["соглашение сторон", "ЧС, военное положение, карантин или угроза жизни и здоровью (временно, актом работодателя)"], provs := [
  rd «a138» "2" (yes agreed) may "по соглашению сторон может устанавливаться дистанционная работа",
  rd «a138» "3" (yes emergency) may "работодатель вправе актом работодателя временно устанавливать ... дистанционную работу"] }
theorem sound : q.Sound := Question.sound_of_check (by decide +kernel)
end RemoteSet

namespace RemoteReach
abbrev outside := 0
abbrev emergency := 1
def q : Question := { about := "требовать от дистанционного работника быть на связи", measures := ["вне рабочего времени", "случай ст. 77 п. 2 или ст. 86"], provs := [
  rd «a138» "5" (no outside) may "в пределах рабочего времени должен находиться в режиме доступности",
  rd «a138» "5" (allOf [yes outside, no emergency]) mustNot "не вправе требовать нахождения работника в режиме доступности вне рабочего времени, за исключением случаев ... 77 ... 86"] }
theorem sound : q.Sound := Question.sound_of_check (by decide +kernel)
end RemoteReach

namespace RemoteEquipment
abbrev own := 0
def q : Question := { about := "компенсировать дистанционному работнику его оборудование и связь", measures := ["работник использует своё оборудование или платит за связь"], provs := [
  rd «a138» "4" (yes own) must "работодателем выплачивается компенсация"] }
theorem sound : q.Sound := Question.sound_of_check (by decide +kernel)
end RemoteEquipment

namespace RemotePay
abbrev volume := 0
def q : Question := { about := "выплатить зарплату при дистанционной работе в полном размере", measures := ["выполнен объём работ по договору"], provs := [
  rd «a138» "6" (yes volume) must "выплачивается в полном размере при выполнении объема работ"] }
theorem sound : q.Sound := Question.sound_of_check (by decide +kernel)
end RemotePay

namespace CivilBans
abbrev act := 0
def q : Question := { about := "гражданский служащий совершает действие (act: 1 госимущество не для службы, 2 помеха службе, 3 положение не для службы, 4 разглашение тайны)", measures := ["действие"], provs := [
  rd «a139» "6/1" (eq act 1) mustNot "использовать в неслужебных целях средства ..., государственное имущество и служебную информацию",
  rd «a139» "6/2" (eq act 2) mustNot "участвовать в действиях, препятствующих нормальному функционированию гражданской службы",
  rd «a139» "6/3" (eq act 3) mustNot "использовать служебное положение в целях, не связанных с гражданской службой",
  rd «a139» "6/4" (eq act 4) mustNot "разглашать сведения, ... составляющие государственные секреты, служебную и иную охраняемую законом тайну"] }
theorem sound : q.Sound := Question.sound_of_check (by decide +kernel)
end CivilBans

namespace CivilRural
abbrev rural := 0
abbrev otherLaw := 1
def q : Question := { about := "оклад гражданского служащего в селе, % городского", measures := ["специалист здравоохранения, образования, культуры и др. в сельской местности", "закон устанавливает иное"], provs := [
  rd «a139» "9" (allOf [yes rural, no otherLaw]) (.atLeast 125) "повышенные не менее чем на двадцать пять процентов должностные оклады"] }
theorem sound : q.Sound := Question.sound_of_check (by decide +kernel)
end CivilRural

namespace CivilLeave
abbrev civil := 0
def q : Question := { about := "календарных дней основного отпуска", measures := ["гражданский служащий за счёт бюджета"], provs := [
  rd «a88» "" .always (.atLeast 24) "продолжительностью двадцать четыре календарных дня",
  rd «a139» "10" (yes civil) (.atLeast 30) "не менее тридцати календарных дней"] }
theorem sound : q.Sound := Question.sound_of_check (by decide +kernel)
end CivilLeave

namespace CivilTransfer
abbrev applied := 0
abbrev heads := 1
def q : Question := { about := "перевести гражданского служащего в другое госучреждение", measures := ["письменное заявление", "согласование руководителей"], provs := [
  rd «a139» "8" (allOf [yes applied, yes heads]) may "может быть переведен ... по согласованию между руководителями"] }
theorem sound : q.Sound := Question.sound_of_check (by decide +kernel)
end CivilTransfer

namespace SoleFounder
abbrev sole := 0
def q : Question := { about := "заключить трудовой договор с руководителем", measures := ["единственный учредитель сам является единоличным исполнительным органом"], provs := [
  rd «a140» "2" (yes sole) mayNot "то трудовой договор не заключается. Трудовые отношения оформляются актом работодателя"] }
theorem sound : q.Sound := Question.sound_of_check (by decide +kernel)
end SoleFounder

namespace Platform
abbrev platform := 0
def q : Question := { about := "заключить с работником срочный договор без ограничения ст. 30 п. 1 подп. 2", measures := ["работодатель работает через интернет-платформу или приложение платформенной занятости"], provs := [
  rd «a146-1» "2" (yes platform) may "заключается на определенный срок без ограничения, предусмотренного подпунктом 2) пункта 1 статьи 30"] }
theorem sound : q.Sound := Question.sound_of_check (by decide +kernel)
end Platform

def questions : List Question := [SeasonTerm.q, SeasonEnd.q, RotationAccess.q, RotationLength.q, RotationPeriod.q,
  RotationMeal.q, RotationCare.q, HomeWork.q, Staffing.q, StaffingDiscipline.q, RemoteSet.q, RemoteReach.q,
  RemoteEquipment.q, RemotePay.q, CivilBans.q, CivilRural.q, CivilLeave.q, CivilTransfer.q, SoleFounder.q, Platform.q]

def skipped : List (String × String) := [
  ("141", "авиация: отсылка к закону"), ("142", "моряки: отсылка к закону"), ("143", "госслужащие, судьи, депутаты: отсылка к законам"),
  ("143-1", "антикоррупционные требования: отсылка к закону"), ("143-2", "работники госорганов по договору: отсылка к закону"),
  ("144", "военные, правоохранители: отсылка к законам"), ("145", "Нацбанк: отсылка к закону"), ("145-1", "финансовый регулятор: отсылка к закону"),
  ("146", "профсоюзные органы: отсылка к закону"), ("146-2", "научные работники: отсылка к закону")]

end KzLaw.Labour.Ch12
end
