import KzLaw.Labour.Basic
import KzLaw.Acts.K1500000414

/-! # Глава 1. Общие положения (статьи 1-14) -/

noncomputable section
namespace KzLaw.Labour.Ch01
open Logic KzLaw.Labour KzLaw.Acts.K1500000414

/-! Тяжёлые работы (ст. 1 подп. 5): переноска вручную 10 кг и более и расход энергии более 250 ккал/ч. -/
namespace Heavy
abbrev kg := 0
abbrev kcal := 1
def q : Question := { about := "работа относится к тяжёлым (1) или нет (0)", measures := ["груз, переносимый вручную, кг", "расход энергии, ккал/ч"], provs := [
  rd «a1» "1/5" (allOf [ge kg 10, gt kcal 250]) (.value 1) "переноской вручную (десяти килограммов и более) тяжестей ... (расход энергии более 250 ккал/час)",
  rd «a1» "1/5" (anyOf [lt kg 10, le kcal 250]) (.value 0) "определение: иная работа тяжёлой не является"] }
theorem sound : q.Sound := Question.sound_of_check (by decide +kernel)
/-- Грузчик, переносящий 20 кг при 300 ккал/ч, занят на тяжёлой работе. -/
example : q.answers [20, 300] = [.value 1] := by decide +kernel
end Heavy

/-! Сменная работа (ст. 1 подп. 6): две, три или четыре смены в сутки. -/
namespace Shift
abbrev shifts := 0
def q : Question := { about := "работа сменная (1) или нет (0)", measures := ["смен в сутки"], provs := [
  rd «a1» "1/6" (allOf [ge shifts 2, le shifts 4]) (.value 1) "работа в две либо в три или четыре рабочие смены в течение суток",
  rd «a1» "1/6" (anyOf [lt shifts 2, gt shifts 4]) (.value 0) "определение: иная работа сменной не является"] }
theorem sound : q.Sound := Question.sound_of_check (by decide +kernel)
end Shift

/-! Различия в правах по признакам ст. 6 п. 2: дискриминация запрещена, кроме различий, установленных законом для вида
работы или особой заботой государства (п. 3). -/
namespace Discrimination
abbrev ground := 0
abbrev lawful := 1
def q : Question := { about := "ограничить работника в правах по признаку пола, возраста, национальности и иным", measures := ["различие по признаку п. 2", "различие установлено законом для вида работы или особой заботой государства"], provs := [
  rd «a6» "2" (allOf [yes ground, no lawful]) mustNot "Никто не может подвергаться какой-либо дискриминации ... по мотивам ... пола, расы, национальности ... возраста",
  rd «a6» "3" (allOf [yes ground, yes lawful]) may "Не являются дискриминацией различия ... которые в соответствии с законами ... устанавливаются для соответствующих видов трудовой деятельности"] }
theorem sound : q.Sound := Question.sound_of_check (by decide +kernel)
end Discrimination

/-! Принудительный труд (ст. 7): запрещён, кроме работы по приговору под надзором государства и чрезвычайного или
военного положения. -/
namespace Forced
abbrev court := 0
abbrev emergency := 1
def q : Question := { about := "требовать от лица принудительного труда", measures := ["вступивший в силу судебный акт о виновности, работа под надзором государства и не передана частным лицам", "чрезвычайное или военное положение"], provs := [
  rd «a7» "" (allOf [no court, no emergency]) mustNot "Принудительный труд запрещен.",
  rd «a7» "" (yes court) may "допускается: на основании судебного акта о признании виновным ... при условии, что работа будет производиться под надзором",
  rd «a7» "" (yes emergency) may "допускается: ... в условиях чрезвычайного или военного положения"] }
theorem sound : q.Sound := Question.sound_of_check (by decide +kernel)
end Forced

/-! Условия договоров и актов, ухудшающие положение работника, недействительны (ст. 10 п. 2); одностороннее изменение
условий запрещено, кроме случаев Кодекса (ст. 10 п. 3). -/
namespace Worse
abbrev worse := 0
def q : Question := { about := "применять условие соглашения, коллективного или трудового договора, акта работодателя", measures := ["условие ухудшает положение работника по сравнению с трудовым законодательством"], provs := [
  rd «a10» "2" (yes worse) mustNot "ухудшающие положения работников по сравнению с трудовым законодательством ... признаются недействительными и не подлежат применению"] }
theorem sound : q.Sound := Question.sound_of_check (by decide +kernel)
end Worse

namespace Unilateral
abbrev allowed := 0
def q : Question := { about := "изменить условия соглашения, коллективного или трудового договора в одностороннем порядке", measures := ["случай, предусмотренный Кодексом"], provs := [
  rd «a10» "3" (no allowed) mustNot "не могут быть изменены в одностороннем порядке",
  rd «a10» "3" (yes allowed) may "за исключением случаев, предусмотренных настоящим Кодексом"] }
theorem sound : q.Sound := Question.sound_of_check (by decide +kernel)
end Unilateral

/-! Учёт мнения представителей работников (ст. 12). -/
namespace Opinion
abbrev required := 0
abbrev days := 1
abbrev answered := 2
def q : Question := { about := "издать акт работодателя без учёта мнения представителей работников", measures := ["учёт мнения предусмотрен соглашением или коллективным договором", "рабочих дней со дня представления проекта", "представители дали решение"], provs := [
  rd «a12» "1" (allOf [yes required, anyOf [le days 5, yes answered]]) mustNot "в случаях, предусмотренных соглашениями, коллективным договором, издает акты с учетом мнения представителей работников",
  rd «a12» "3" (allOf [yes required, gt days 5, no answered]) may "В случае непредоставления представителями работников решения в сроки ... работодатель вправе принять акт без учета мнения"] }
theorem sound : q.Sound := Question.sound_of_check (by decide +kernel)
end Opinion

namespace Discussion
def q : Question := { about := "срок обсуждения проекта акта представителями работников, рабочих дней", measures := [], provs := [
  rd «a12» "3" .always (.atMost 5) "обсуждается представителями работников не более пяти рабочих дней со дня его представления"] }
theorem sound : q.Sound := Question.sound_of_check (by decide +kernel)
end Discussion

/-! Законы не могут снижать уровень гарантий Кодекса (ст. 8 п. 4); нормы о труде нельзя включать в другие законы,
кроме случаев Кодекса (ст. 2 п. 2). -/
namespace OtherLaws
abbrev lower := 0
abbrev allowedByCode := 1
def q : Question := { about := "включить в другой закон норму, регулирующую трудовые отношения", measures := ["норма снижает уровень прав и гарантий Кодекса", "случай предусмотрен Кодексом"], provs := [
  rd «a2» "2" (no allowedByCode) mustNot "Запрещается включение в другие законы ... норм, регулирующих трудовые отношения ... кроме случаев, предусмотренных настоящим Кодексом",
  rd «a2» "2" (allOf [yes allowedByCode, no lower]) may "кроме случаев, предусмотренных настоящим Кодексом",
  rd «a8» "4" (yes lower) mustNot "Законы ... не должны снижать уровень прав, свобод и гарантий, установленных настоящим Кодексом"] }
theorem sound : q.Sound := Question.sound_of_check (by decide +kernel)
end OtherLaws

def questions : List Question := [Heavy.q, Shift.q, Discrimination.q, Forced.q, Worse.q, Unilateral.q, Opinion.q, Discussion.q, OtherLaws.q]

/-- Статьи главы без проверяемых правил и почему. -/
def skipped : List (String × String) := [
  ("3", "цель и задачи законодательства"), ("4", "принципы"), ("5", "декларация свободы труда"),
  ("9", "перечень минимальных стандартов, отсылка к закону"), ("11", "форма актов работодателя"),
  ("13", "исчисление сроков по календарю: функция дат, а не правило с порогами"), ("14", "отсылочная норма об ответственности")]

end KzLaw.Labour.Ch01
end
