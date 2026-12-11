import KzLaw.Labour.Basic
import KzLaw.Acts.K1500000414

/-! # Глава 7. Время отдыха (статьи 80-100) -/

noncomputable section
namespace KzLaw.Labour.Ch07
open Logic KzLaw.Labour KzLaw.Acts.K1500000414

namespace Meal
def q : Question := { about := "перерыв для отдыха и приёма пищи, минут", measures := [], provs := [
  rd «a81» "1" .always (.atLeast 30) "один перерыв для отдыха и приема пищи продолжительностью не менее получаса"] }
theorem sound : q.Sound := Question.sound_of_check (by decide +kernel)
end Meal

/-! Перерывы для кормления (ст. 82 п. 3): ребёнок до полутора лет, не реже чем через три часа. -/
namespace Feeding
abbrev months := 0
abbrev kids := 1
def q : Question := { about := "каждый перерыв для кормления, минут", measures := ["возраст младшего ребёнка, полных месяцев", "детей до полутора лет"], provs := [
  rd «a82» "3/1" (allOf [lt months 18, eq kids 1]) (.atLeast 30) "имеющим одного ребенка, – каждый перерыв не менее тридцати минут",
  rd «a82» "3/2" (allOf [lt months 18, ge kids 2]) (.atLeast 60) "имеющим двух или более детей, – каждый перерыв не менее одного часа"] }
theorem sound : q.Sound := Question.sound_of_check (by decide +kernel)
end Feeding

namespace FeedingEvery
abbrev months := 0
def q : Question := { about := "часов работы между перерывами для кормления", measures := ["возраст ребёнка, полных месяцев"], provs := [
  rd «a82» "3" (lt months 18) (.atMost 3) "не реже чем через каждые три часа работы"] }
theorem sound : q.Sound := Question.sound_of_check (by decide +kernel)
end FeedingEvery

/-! Междусменный отдых (ст. 83) и предельная работа в сутки: 12 часов отдыха оставляют на работу не более 12 часов, а это
и есть предел основной работы вместе с совместительством (ст. 68 п. 3: 8 + 4). -/
namespace DailyRest
def q : Question := { about := "часов междусменного отдыха", measures := [], provs := [
  rd «a83» "" .always (.atLeast 12) "не может быть менее двенадцати часов"] }
theorem sound : q.Sound := Question.sound_of_check (by decide +kernel)
end DailyRest

namespace DaysOff
abbrev days := 0
def q : Question := { about := "выходных дней в неделю", measures := ["рабочих дней в неделе"], provs := [
  rd «a84» "2" (eq days 5) (.value 2) "При пятидневной рабочей неделе работникам предоставляются два выходных дня в неделю",
  rd «a84» "2" (eq days 6) (.value 1) "а при шестидневной рабочей неделе – один выходной день"] }
theorem sound : q.Sound := Question.sound_of_check (by decide +kernel)
end DaysOff

/-! Работа в выходные и праздничные дни без согласия (ст. 85, 86). Ст. 86, как и ст. 77 п. 2, снимает требование согласия,
а не запрет для беременных (ст. 85 п. 4). -/
namespace Holiday
abbrev consent := 0
abbrev schedule := 1
abbrev special := 2
abbrev case86 := 3
abbrev pregnant := 4
def q : Question := { about := "привлечь к работе в выходной или праздничный день без согласия", measures := ["письменное согласие или просьба работника", "работа по графику сменности или вахт", "праздничный день или выходной ст. 84 п. 5", "случай ст. 86: авария, ЧС, несчастный случай, неотложные работы", "беременная со справкой"], provs := [
  rd «a85» "1" (allOf [yes schedule, yes special, no pregnant]) may "по графику сменности ... к работе в праздничные дни ... письменное согласие работников и издание акта работодателя не требуются",
  rd «a85» "1" (allOf [no consent, no case86, anyOf [no schedule, no special]]) mustNot "Работа в выходные и праздничные дни допускается с письменного согласия работника ..., за исключением случаев, предусмотренных статьей 86",
  rd «a86» "" (allOf [yes case86, no pregnant]) may "Привлечение к работе в выходные и праздничные дни без согласия работника допускается в следующих случаях",
  rd «a85» "4" (yes pregnant) mustNot "Запрещается привлечение беременных женщин ... к работе в выходные и праздничные дни"] }
theorem sound : q.Sound := Question.sound_of_check (by decide +kernel)
end Holiday

/-! Оплачиваемый ежегодный отпуск: основной 24 дня (ст. 88), дополнительные не менее 6 дней (ст. 89), суммируются (ст. 90 п. 2). -/
namespace Annual
abbrev harmful := 0
abbrev disabled := 1
def q : Question := { about := "календарных дней оплачиваемого ежегодного отпуска всего", measures := ["тяжёлые, вредные или опасные работы", "инвалидность первой или второй группы"], provs := [
  rd «a88» "" .always (.atLeast 24) "продолжительностью двадцать четыре календарных дня",
  rd «a89» "1/1" (yes harmful) (.atLeast 30) "занятым на тяжелых работах ... не менее шести календарных дней (с основным, ст. 90 п. 2)",
  rd «a89» "1/2" (yes disabled) (.atLeast 30) "лицам с инвалидностью первой и второй групп ... не менее шести календарных дней",
  rd «a90» "2" (allOf [yes harmful, yes disabled]) (.atLeast 36) "дополнительные оплачиваемые ежегодные трудовые отпуска суммируются с основным"] }
theorem sound : q.Sound := Question.sound_of_check (by decide +kernel)
example : q.answers [1, 1] = [.atLeast 24, .atLeast 30, .atLeast 30, .atLeast 36] := by decide +kernel
end Annual

namespace LeavePart
def q : Question := { about := "календарных дней в одной из частей разделённого отпуска", measures := [], provs := [
  rd «a92» "3" .always (.atLeast 14) "одна из частей оплачиваемого ежегодного трудового отпуска должна быть не менее четырнадцати календарных дней"] }
theorem sound : q.Sound := Question.sound_of_check (by decide +kernel)
end LeavePart

namespace LeavePay
abbrev scheduled := 0
def q : Question := { about := "за сколько рабочих дней до начала отпуска он оплачивается", measures := ["отпуск по графику"], provs := [
  rd «a92» "4" (yes scheduled) (.atLeast 3) "не позднее чем за три рабочих дня до его начала"] }
theorem sound : q.Sound := Question.sound_of_check (by decide +kernel)
end LeavePay

namespace ScheduleChange
def q : Question := { about := "за сколько дней уведомить об изменении графика отпусков", measures := [], provs := [
  rd «a93» "2" .always (.atLeast 14) "не менее чем за две недели до начала трудового отпуска"] }
theorem sound : q.Sound := Question.sound_of_check (by decide +kernel)
end ScheduleChange

namespace Unused
def q : Question := { about := "лет подряд, в которые неиспользованный отпуск может не предоставляться", measures := [], provs := [
  rd «a94» "3" .always (.atMost 1) "Запрещается непредоставление неиспользованного оплачиваемого ежегодного трудового отпуска ... в течение двух лет подряд"] }
theorem sound : q.Sound := Question.sound_of_check (by decide +kernel)
end Unused

namespace Recall
abbrev necessity := 0
abbrev consent := 1
abbrev age := 2
abbrev pregnant := 3
abbrev harmful := 4
def q : Question := { about := "отозвать работника из ежегодного отпуска", measures := ["производственная необходимость", "письменное согласие", "возраст, лет", "беременная со справкой", "тяжёлые, вредные или опасные работы"], provs := [
  rd «a95» "1" (allOf [yes necessity, yes consent, ge age 18, no pregnant, no harmful]) may "может быть прерван работодателем в случае производственной необходимости только с письменного согласия",
  rd «a95» "1" (anyOf [no necessity, no consent]) mustNot "в случае производственной необходимости только с письменного согласия работника",
  rd «a95» "4" (anyOf [lt age 18, yes pregnant, yes harmful]) mustNot "Не допускается отзыв ... не достигшего восемнадцатилетнего возраста, беременных женщин ... и работников, занятых на тяжелых работах"] }
theorem sound : q.Sound := Question.sound_of_check (by decide +kernel)
end Recall

namespace Unpaid
abbrev event := 0
abbrev violence := 1
abbrev agreed := 2
def q : Question := { about := "предоставить отпуск без сохранения заработной платы", measures := ["брак, рождение ребёнка, смерть близких (уведомление)", "пребывание в организации помощи пострадавшим от бытового насилия", "соглашение сторон по заявлению"], provs := [
  rd «a97» "3" (yes event) must "обязан предоставить отпуск без сохранения заработной платы до пяти календарных дней",
  rd «a97» "4" (yes violence) must "обязан ... предоставить отпуск без сохранения заработной платы, но не более тридцати календарных дней",
  rd «a97» "1" (yes agreed) may "По соглашению сторон ... может быть предоставлен отпуск без сохранения заработной платы"] }
theorem sound : q.Sound := Question.sound_of_check (by decide +kernel)
end Unpaid

namespace UnpaidDays
abbrev kind := 0
def q : Question := { about := "календарных дней обязательного отпуска без содержания (kind: 1 событие, 2 бытовое насилие)", measures := ["основание"], provs := [
  rd «a97» "3" (eq kind 1) (.atMost 5) "до пяти календарных дней",
  rd «a97» "4" (eq kind 2) (.atMost 30) "не более тридцати календарных дней"] }
theorem sound : q.Sound := Question.sound_of_check (by decide +kernel)
end UnpaidDays

namespace Screening
abbrev kind := 0
def q : Question := { about := "рабочих дней социального отпуска (kind: 1 скрининг в год, 2 постановка на учёт по беременности)", measures := ["вид"], provs := [
  rd «a87» "5/5" (eq kind 1) (.atMost 3) "отпуск для прохождения скрининговых исследований в количестве не более трех рабочих дней в течение года",
  rd «a87» "5/6" (eq kind 2) (.atLeast 3) "отпуск на постановку на медицинский учет по беременности до двенадцати недель в количестве не менее трех рабочих дней"] }
theorem sound : q.Sound := Question.sound_of_check (by decide +kernel)
end Screening

/-! Отпуск по беременности и родам (ст. 99 п. 2), дней после родов. Предложения о родах на сроке 22-29 недель читаются как
отдельная категория рядом с нормальными и осложнёнными родами. При строгом чтении «до семи» как <7,
а «более семи» как >7, на самой границе ответа нет. Инклюзивное прочтение «до» меняет результат.
Точность времени и включение границы требуют проверки. Здесь взят случай с массой от 500 г. -/
namespace Maternity
abbrev complicated := 0
abbrev nuclear := 1
abbrev premature := 2
abbrev timing := 3
def q : Question := { about := "календарных дней отпуска после родов", measures := ["осложнённые роды или двое и более детей", "проживает на территории ядерных испытаний", "роды на сроке 22-29 недель, масса 500 г и более", "0 мертворождение или смерть до 7 суток, 1 ровно 7 суток, 2 прожил дольше"], provs := [
  rd «a99» "2" (allOf [no complicated, no nuclear, no premature]) (.value 56) "при нормальных родах – семьдесят ... до родов и пятьдесят шесть календарных дней после родов",
  rd «a99» "2" (allOf [yes complicated, no nuclear, no premature]) (.value 70) "при осложненных родах или рождении двух и более детей – ... семьдесят календарных дней после родов",
  rd «a99» "2" (allOf [no complicated, yes nuclear, no premature]) (.value 79) "проживающим на территориях ... ядерных испытаний, при нормальных родах – ... семьдесят девять",
  rd «a99» "2" (allOf [yes complicated, yes nuclear, no premature]) (.value 93) "(в случае осложненных родов или рождения двух и более детей – девяносто три календарных дня)",
  rd «a99» "2" (allOf [yes premature, ge timing 2, no nuclear]) (.value 70) "при сроке от двадцати двух до двадцати девяти недель ... прожившего более семи суток, – семьдесят",
  rd «a99» "2" (allOf [yes premature, eq timing 0, no nuclear]) (.value 56) "мертвого плода или ребенка ..., умершего до семи суток жизни, – пятьдесят шесть",
  rd «a99» "2" (allOf [yes premature, ge timing 2, yes nuclear]) (.value 93) "ядерных испытаний ... прожившего более семи суток, – девяносто три",
  rd «a99» "2" (allOf [yes premature, eq timing 0, yes nuclear]) (.value 79) "ядерных испытаний ... умершего до семи суток жизни, – семьдесят девять"] }
theorem sound : q.Sound := Question.sound_of_check (by decide +kernel)
theorem gap : ¬ q.law.toLaw.Complete (fun x => (yes premature).eval x = true) :=
  Question.incomplete_of_check (by decide +kernel)
example : q.answers [0,0,1,0] = [.value 56] := by decide +kernel
example : q.answers [0,0,1,1] = [] := by decide +kernel
example : q.answers [0,0,1,2] = [.value 70] := by decide +kernel
end Maternity

namespace Prenatal
abbrev nuclear := 0
def q : Question := { about := "календарных дней отпуска до родов", measures := ["проживает на территории ядерных испытаний"], provs := [
  rd «a99» "2" (no nuclear) (.value 70) "семьдесят календарных дней до родов",
  rd «a99» "2" (yes nuclear) (.value 91) "девяносто один календарный день до родов"] }
theorem sound : q.Sound := Question.sound_of_check (by decide +kernel)
end Prenatal

namespace Childcare
abbrev age := 0
abbrev applied := 1
def q : Question := { about := "работодатель предоставляет отпуск без содержания по уходу за ребёнком", measures := ["возраст ребёнка, лет", "письменное заявление"], provs := [
  rd «a100» "1" (allOf [lt age 3, yes applied]) must "Работодатель обязан предоставить отпуск ... по уходу за ребенком до достижения им возраста трех лет"] }
theorem sound : q.Sound := Question.sound_of_check (by decide +kernel)
end Childcare

namespace ReturnNotice
def q : Question := { about := "за сколько месяцев работник уведомляет о выходе из отпуска по уходу досрочно", measures := [], provs := [
  rd «a100» "4" .always (.atLeast 1) "обязан уведомить работодателя о своем намерении за месяц до начала работы"] }
theorem sound : q.Sound := Question.sound_of_check (by decide +kernel)
end ReturnNotice

namespace SecondJobLeave
abbrev shorter := 0
abbrev asked := 1
def q : Question := { about := "совместителю дают отпуск без содержания на разницу с отпуском по основной работе", measures := ["отпуск по совместительству короче", "просьба работника"], provs := [
  rd «a92» "5" (allOf [yes shorter, yes asked]) must "работодатель по просьбе работника – совместителя предоставляет ему отпуск без сохранения заработной платы на дни, составляющие разницу"] }
theorem sound : q.Sound := Question.sound_of_check (by decide +kernel)
end SecondJobLeave

def questions : List Question := [Meal.q, Feeding.q, FeedingEvery.q, DailyRest.q, DaysOff.q, Holiday.q, Annual.q, LeavePart.q,
  LeavePay.q, ScheduleChange.q, Unused.q, Recall.q, Unpaid.q, UnpaidDays.q, Screening.q, Maternity.q, Prenatal.q, Childcare.q,
  ReturnNotice.q, SecondJobLeave.q]

end KzLaw.Labour.Ch07
end
