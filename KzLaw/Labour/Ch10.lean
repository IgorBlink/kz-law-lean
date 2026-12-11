import KzLaw.Labour.Basic
import KzLaw.Acts.K1500000414

/-! # Глава 10. Материальная ответственность сторон (статьи 120-123) -/

noncomputable section
namespace KzLaw.Labour.Ch10
open Logic KzLaw.Labour KzLaw.Acts.K1500000414

/-! Ответственность работника (ст. 120 п. 1, ст. 123 п. 2, 3, 5). Исключения п. 2 и п. 5 сказаны текстом, поэтому входят в условие. -/
namespace Worker
abbrev fault := 0
abbrev causal := 1
abbrev excused := 2
abbrev normalRisk := 3
def q : Question := { about := "работник возмещает прямой действительный ущерб работодателю", measures := ["виновное противоправное поведение", "причинная связь с ущербом", "непреодолимая сила, крайняя необходимость, оборона или работодатель не обеспечил сохранность", "нормальный производственно-хозяйственный риск"], provs := [
  rd «a123» "3" (allOf [yes fault, yes causal, no excused, no normalRisk]) must "обязаны возместить прямой действительный ущерб",
  rd «a120» "1" (anyOf [no fault, no causal]) mayNot "наступает за ущерб ..., причиненный в результате виновного противоправного поведения ... и причинной связи",
  rd «a123» "2" (yes excused) mayNot "исключается, если ущерб возник в связи с обстоятельствами непреодолимой силы ...",
  rd «a123» "5" (yes normalRisk) mayNot "Недопустимо возложение ... ответственности за такой ущерб, который может быть отнесен к категории нормального производственно-хозяйственного риска"] }
theorem sound : q.Sound := Question.sound_of_check (by decide +kernel)
end Worker

namespace Full
abbrev ground := 0
def q : Question := { about := "работник отвечает в полном размере ущерба", measures := ["основание ст. 123 п. 8: 1 договор о полной ответственности, 2 разовый документ, 3 опьянение, 4 недостача или умышленная порча, 5 нарушение неконкуренции, 6 иное по договору"], provs := [
  rd «a123» "8" (allOf [ge ground 1, le ground 6]) must "Материальная ответственность в полном размере ущерба ... возлагается ... в случаях"] }
theorem sound : q.Sound := Question.sound_of_check (by decide +kernel)
end Full

namespace Survives
abbrev ended := 0
def q : Question := { about := "сторона отвечает за ущерб, причинённый до прекращения договора", measures := ["договор прекращён после ущерба"], provs := [
  rd «a120» "4" (yes ended) must "Прекращение трудового договора после причинения ущерба (вреда) не влечет за собой освобождения стороны"] }
theorem sound : q.Sound := Question.sound_of_check (by decide +kernel)
end Survives

namespace LostPay
abbrev unlawful := 0
def q : Question := { about := "работодатель возмещает неполученную зарплату", measures := ["незаконные перевод, недопуск, одностороннее изменение условий, отстранение или расторжение"], provs := [
  rd «a121» "1" (yes unlawful) must "Работодатель обязан возместить работнику не полученную им заработную плату"] }
theorem sound : q.Sound := Question.sound_of_check (by decide +kernel)
end LostPay

/-! Вред здоровью (ст. 122). Соотношение п. 2 ч. 2 (при страховой выплате — разница) и п. 3 (утрата 5-29% — заработок и
расходы) при наличии страховой выплаты зависит от закона о страховании и здесь не решается: записан только предел п. 3. -/
namespace Health
abbrev loss := 0
def q : Question := { about := "возмещаемые расходы на здоровье в период установления утраты трудоспособности, МРП", measures := ["степень утраты профессиональной трудоспособности, %"], provs := [
  rd «a122» "3" (allOf [ge loss 5, le loss 29]) (.atMost 250) "не может превышать двести пятьдесят месячных расчетных показателей"] }
theorem sound : q.Sound := Question.sound_of_check (by decide +kernel)
end Health

namespace HealthDuty
abbrev workRelated := 0
def q : Question := { about := "работодатель возмещает вред жизни и здоровью работника", measures := ["вред связан с исполнением трудовых обязанностей"], provs := [
  rd «a122» "1" (yes workRelated) must "работодатель обязан возместить вред в объеме и порядке, которые предусмотрены законодательством"] }
theorem sound : q.Sound := Question.sound_of_check (by decide +kernel)
end HealthDuty

def questions : List Question := [Worker.q, Full.q, Survives.q, LostPay.q, Health.q, HealthDuty.q]

def skipped : List (String × String) := []

end KzLaw.Labour.Ch10
end
