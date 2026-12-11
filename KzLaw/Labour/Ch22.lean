import KzLaw.Labour.Basic
import KzLaw.Acts.K1500000414

/-! # Глава 22. Внутренний контроль по безопасности и охране труда (статьи 201-203-1) -/

noncomputable section
namespace KzLaw.Labour.Ch22
open Logic KzLaw.Labour KzLaw.Acts.K1500000414

/-! Служба или специалист по охране труда (ст. 202 п. 1, 3). Пункт 1 говорит «более пятидесяти», пункт 3 — «до пятидесяти».
Кодекс везде читает «до N» как «меньше N» («ребенка до трех лет», «до полутора лет»). При таком чтении работодатель
с ровно 50 работниками не получает ни одного правила: пробел, теорема `gap`. -/
namespace Service
abbrev production := 0
abbrev workers := 1
def q : Question := { about := "как организована охрана труда (1 служба, 2 специалист или другой специалист)", measures := ["организация ведёт производственную деятельность", "численность работников"], provs := [
  rd «a202» "1" (allOf [yes production, gt workers 50]) (.value 1) "с численностью более пятидесяти работников работодатель создает службу безопасности и охраны труда",
  rd «a202» "3" (lt workers 50) (.value 2) "Работодатель с численностью работников до пятидесяти человек вводит должность специалиста"] }
theorem sound : q.Sound := Question.sound_of_check (by decide +kernel)
/-- Среди производственных организаций есть численность, для которой статья молчит. -/
theorem gap : ¬ q.law.toLaw.Complete (fun x => (yes Service.production).eval x = true) :=
  Question.incomplete_of_check (by decide +kernel)
/-- Это ровно 50 работников. -/
example : q.answers [1, 50] = [] := by decide +kernel
example : q.answers [1, 49] = [.value 2] := by decide +kernel
example : q.answers [1, 51] = [.value 1] := by decide +kernel
end Service

namespace Outsource
abbrev small := 0
def q : Question := { about := "поручить охрану труда сторонней организации по договору", measures := ["субъект малого предпринимательства"], provs := [
  rd «a202» "6" (yes small) may "может осуществляться на договорной основе с физическими или юридическими лицами"] }
theorem sound : q.Sound := Question.sound_of_check (by decide +kernel)
end Outsource

namespace Analysis
def q : Question := { about := "месяцев между анализами травматизма службой охраны труда", measures := [], provs := [
  rd «a202» "5/1" .always (.atMost 1) "ежемесячно проводить анализ состояния и причин производственного травматизма"] }
theorem sound : q.Sound := Question.sound_of_check (by decide +kernel)
end Analysis

namespace Council
abbrev step := 0
def q : Question := { about := "срок (step: 1 создание производственного совета, рабочих дней; 2 смена председателя, лет)", measures := ["шаг"], provs := [
  rd «a203» "1" (eq step 1) (.atMost 15) "в срок не более пятнадцати рабочих дней создается производственный совет",
  rd «a203» "3" (eq step 2) (.value 2) "на ротационной основе с периодичностью в два года"] }
theorem sound : q.Sound := Question.sound_of_check (by decide +kernel)
end Council

namespace CouncilBinding
def q : Question := { about := "работодатель и работники исполняют решения производственного совета", measures := [], provs := [
  rd «a203» "3" .always must "Решения производственного совета ... являются обязательными для работодателя и работников"] }
theorem sound : q.Sound := Question.sound_of_check (by decide +kernel)
end CouncilBinding

def questions : List Question := [Service.q, Outsource.q, Analysis.q, Council.q, CouncilBinding.q]

def gaps : List Question := [Service.q]

def skipped : List (String × String) := [("201", "внутренний контроль: определение"), ("203-1", "технический инспектор: права без условий")]

end KzLaw.Labour.Ch22
end
