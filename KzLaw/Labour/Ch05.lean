import KzLaw.Labour.Basic
import KzLaw.Acts.K1500000414

/-! # Глава 5. Трудовой распорядок и дисциплинарная ответственность (статьи 63-66) -/

noncomputable section
namespace KzLaw.Labour.Ch05
open Logic KzLaw.Labour KzLaw.Acts.K1500000414

namespace Kinds
abbrev listed := 0
def q : Question := { about := "применить дисциплинарное взыскание данного вида", measures := ["вид есть в Кодексе или законе (замечание, выговор, строгий выговор, увольнение)"], provs := [
  rd «a64» "1" (yes listed) may "вправе применить следующие виды дисциплинарных взысканий",
  rd «a64» "2" (no listed) mustNot "Применение дисциплинарных взысканий, не предусмотренных настоящим Кодексом и иными законами ..., не допускается"] }
theorem sound : q.Sound := Question.sound_of_check (by decide +kernel)
end Kinds

/-! Увольнение как дисциплинарное взыскание: ст. 64 п. 1 подп. 4 и ст. 53 п. 6 перечисляют одни и те же подпункты ст. 52
п. 1. Теорема `same` доказывает, что перечни совпадают для любого номера. -/
namespace Dismissal
abbrev ground := 0
def list64 : GCond := anyOf [eq ground 8, eq ground 9, eq ground 10, eq ground 11, eq ground 12, eq ground 14, eq ground 15, eq ground 16, eq ground 17, eq ground 18]
def list53 : GCond := anyOf [eq ground 8, eq ground 9, eq ground 10, eq ground 11, eq ground 12, eq ground 14, eq ground 15, eq ground 16, eq ground 17, eq ground 18]
def q : Question := { about := "увольнение по подпункту ground ст. 52 п. 1 есть дисциплинарное взыскание (1)", measures := ["номер подпункта ст. 52 п. 1"], provs := [
  rd «a64» "1/4" list64 (.value 1) "расторжение трудового договора ... по основаниям, предусмотренным подпунктами 8), 9), 10), 11), 12), 14), 15), 16), 17) и 18)",
  rd «a53» "6" list53 (.value 1) "по основаниям ... 8), 9), 10), 11), 12), 14), 15), 16), 17) и 18) ... с соблюдением порядка применения дисциплинарного взыскания"] }
theorem sound : q.Sound := Question.sound_of_check (by decide +kernel)
theorem same : ∀ x, list64.eval x = list53.eval x :=
  (GCond.agree_iff list64 list53 1 (by decide)).2 (by decide +kernel)
end Dismissal

namespace Explanation
abbrev asked := 0
def q : Question := { about := "наложить дисциплинарное взыскание", measures := ["у работника затребовано письменное объяснение"], provs := [
  rd «a65» "2" (no asked) mustNot "До применения дисциплинарного взыскания работодатель обязан затребовать от работника объяснение"] }
theorem sound : q.Sound := Question.sound_of_check (by decide +kernel)
end Explanation

namespace OnePerOffence
def q : Question := { about := "число взысканий за один проступок", measures := [], provs := [
  rd «a65» "3" .always (.atMost 1) "За каждый дисциплинарный проступок к работнику может быть применено только одно дисциплинарное взыскание"] }
theorem sound : q.Sound := Question.sound_of_check (by decide +kernel)
end OnePerOffence

/-! Когда нельзя издать акт о взыскании (ст. 65 п. 4) и когда приостанавливается срок его наложения (ст. 66 п. 3).
Ст. 66 п. 1 исключает из месячного срока случаи ст. 65 п. 4. Теорема `blocked_suspends` доказывает: каждый период, в
который акт издать нельзя, приостанавливает и срок, так что запрет не съедает срок. -/
namespace Blocked
abbrev sick := 0
abbrev duties := 1
abbrev leave := 2
abbrev trip := 3
abbrev investigation := 4
abbrev reserve := 5
abbrev firefighter := 6
abbrev criminal := 7
abbrev training := 8
abbrev appeal := 9
abbrev qualification := 10
def blocked65 : GCond := anyOf [yes sick, yes duties, yes leave, yes trip, yes investigation, yes reserve, yes firefighter]
def suspends66 : GCond := anyOf [yes sick, yes duties, yes leave, yes trip, yes criminal, yes training, yes appeal, yes investigation, yes qualification, yes reserve, yes firefighter]
def q : Question := { about := "издать акт о дисциплинарном взыскании", measures := ["временная нетрудоспособность", "государственные или общественные обязанности", "отпуск или межвахтовый отдых", "командировка", "расследование несчастного случая", "сборы резерва", "тушение пожаров добровольцем", "уголовное или административное производство", "подготовка, курсы, стажировка", "обжалование в суде", "признание квалификации"], provs := [
  rd «a65» "4/1" (yes sick) mustNot "не может быть издан в период: временной нетрудоспособности работника",
  rd «a65» "4/2" (yes duties) mustNot "освобождения работника от работы на время выполнения государственных или общественных обязанностей",
  rd «a65» "4/3" (yes leave) mustNot "нахождения работника в отпуске или межвахтовом отдыхе",
  rd «a65» "4/4" (yes trip) mustNot "нахождения работника в командировке",
  rd «a65» "4/5" (yes investigation) mustNot "проведения расследования несчастного случая",
  rd «a65» "4/6" (yes reserve) mustNot "нахождения работника, проходящего воинскую службу в резерве, на занятиях или сборах",
  rd «a65» "4/7" (yes firefighter) mustNot "нахождения работника в качестве добровольного пожарного"] }
theorem sound : q.Sound := Question.sound_of_check (by decide +kernel)
theorem blocked_suspends : ∀ x, (GCond.both blocked65 (.neg suspends66)).eval x = false := by
  intro x
  have h := (GCond.agree_iff (GCond.both blocked65 (.neg suspends66)) (.neg .always) 11 (by decide)).2 (by decide +kernel) x
  simpa [GCond.eval] using h
end Blocked

/-! Сроки наложения (ст. 66 п. 1, 2). Месяцы считаются с округлением вверх: «не позднее шести месяцев» есть «не больше 6». -/
namespace Deadline
abbrev fromDiscovery := 0
abbrev fromOffence := 1
abbrev audit := 2
def q : Question := { about := "наложить дисциплинарное взыскание по прошествии времени", measures := ["месяцев с обнаружения, без приостановленных периодов, с округлением вверх", "месяцев с совершения проступка, с округлением вверх", "проступок установлен ревизией или проверкой, либо случай закона"], provs := [
  rd «a66» "1" (gt fromDiscovery 1) mustNot "не позднее одного месяца со дня его обнаружения",
  rd «a66» "2" (allOf [gt fromOffence 6, no audit]) mustNot "не может быть применено позднее шести месяцев со дня совершения",
  rd «a66» "2" (gt fromOffence 12) mustNot "по результатам ревизии или проверки ... – позднее одного года",
  rd «a64» "1" (allOf [le fromDiscovery 1, anyOf [le fromOffence 6, allOf [yes audit, le fromOffence 12]]]) may "вправе применить следующие виды дисциплинарных взысканий"] }
theorem sound : q.Sound := Question.sound_of_check (by decide +kernel)
end Deadline

namespace Announce
def q : Question := { about := "срок объявления акта о взыскании под роспись или отправки копии, рабочих дней", measures := [], provs := [
  rd «a65» "5" .always (.atMost 3) "объявляется работнику ... под роспись в течение трех рабочих дней со дня его издания"] }
theorem sound : q.Sound := Question.sound_of_check (by decide +kernel)
end Announce

namespace Validity
abbrev dismissal := 0
def q : Question := { about := "срок действия дисциплинарного взыскания, месяцев", measures := ["взыскание — расторжение договора"], provs := [
  rd «a66» "4" (no dismissal) (.atMost 6) "Срок действия дисциплинарного взыскания не может превышать шесть месяцев со дня его применения"] }
theorem sound : q.Sound := Question.sound_of_check (by decide +kernel)
end Validity

def questions : List Question := [Kinds.q, Dismissal.q, Explanation.q, OnePerOffence.q, Blocked.q, Deadline.q, Announce.q, Validity.q]

def skipped : List (String × String) := [("63", "правила трудового распорядка утверждает работодатель: содержание без условий")]

end KzLaw.Labour.Ch05
end
