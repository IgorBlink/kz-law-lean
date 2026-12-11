import KzLaw.Labour.Basic
import KzLaw.Acts.K1500000414

/-! # Глава 15. Индивидуальные трудовые споры (статьи 159-161) -/

noncomputable section
namespace KzLaw.Labour.Ch15
open Logic KzLaw.Labour KzLaw.Acts.K1500000414

namespace Commission
abbrev exempt := 0
def q : Question := { about := "спор сначала рассматривает согласительная комиссия", measures := ["микропредприятие, НКО, филиал иностранного лица до 15 человек, домашний работник, руководитель или член исполнительного органа, особые категории (военные, госслужащие)"], provs := [
  rd «a159» "1" (no exempt) must "Индивидуальные трудовые споры рассматриваются согласительными комиссиями, за исключением споров",
  rd «a159» "1" (yes exempt) mayNot "за исключением споров, возникающих между работодателем и работником субъекта микропредпринимательства"] }
theorem sound : q.Sound := Question.sound_of_check (by decide +kernel)
end Commission

namespace Mediator
def q : Question := { about := "рабочих дней на ответ о посреднике", measures := [], provs := [
  rd «a159» "3" .always (.atMost 2) "должно быть рассмотрено другой стороной в течение двух рабочих дней"] }
theorem sound : q.Sound := Question.sound_of_check (by decide +kernel)
end Mediator

namespace Registration
def q : Question := { about := "дней от подачи заявления в комиссию до регистрации", measures := [], provs := [
  rd «a159» "4" .always (.value 0) "подлежит обязательной регистрации указанной комиссией в день подачи"] }
theorem sound : q.Sound := Question.sound_of_check (by decide +kernel)
end Registration

namespace Review
abbrev step := 0
def q : Question := { about := "рабочих дней (step: 1 рассмотрение спора, 2 выдача копий решения)", measures := ["шаг"], provs := [
  rd «a159» "5" (eq step 1) (.atMost 15) "обязана рассмотреть спор в течение пятнадцати рабочих дней",
  rd «a159» "5" (eq step 2) (.atMost 3) "выдать сторонам спора копии решения в течение трех рабочих дней"] }
theorem sound : q.Sound := Question.sound_of_check (by decide +kernel)
end Review

namespace Quorum
abbrev equal := 0
def q : Question := { about := "комиссия принимает решение на заседании", measures := ["присутствует равное число членов от обеих сторон"], provs := [
  rd «a159» "5" (yes equal) may "являются правомочными, если ... присутствовало равное количество членов",
  rd «a159» "5" (no equal) mustNot "являются правомочными, если ... присутствовало равное количество членов"] }
theorem sound : q.Sound := Question.sound_of_check (by decide +kernel)
end Quorum

namespace Chair
def q : Question := { about := "лет между сменами председателя комиссии", measures := [], provs := [
  rd «a159» "5" .always (.atMost 2) "на ротационной основе с периодичностью не реже чем один раз в два года"] }
theorem sound : q.Sound := Question.sound_of_check (by decide +kernel)
end Chair

namespace Execute
abbrev reinstate := 0
def q : Question := { about := "дней на исполнение решения", measures := ["спор о восстановлении на работе"], provs := [
  rd «a159» "6" (no reinstate) (.atMost 30) "в установленный ею срок, который не может превышать один месяц, за исключением спора о восстановлении на работе",
  rd «a161» "2" (yes reinstate) (.value 0) "о восстановлении работника на прежней работе подлежит немедленному исполнению"] }
theorem sound : q.Sound := Question.sound_of_check (by decide +kernel)
end Execute

namespace Whistleblower
def q : Question := { about := "рабочих дней до рассмотрения спора на приглашение антикоррупционного органа", measures := [], provs := [
  rd «a159» "4-1" .always (.atLeast 3) "не позднее трех рабочих дней до его рассмотрения"] }
theorem sound : q.Sound := Question.sound_of_check (by decide +kernel)
end Whistleblower

/-! Сроки обращения (ст. 160), месяцев. -/
namespace Deadline
abbrev reinstate := 0
abbrev direct := 1
abbrev stage := 2
def q : Question := { about := "срок обращения, месяцев", measures := ["спор о восстановлении на работе", "вправе идти в суд без комиссии", "1 в комиссию, 2 в суд после комиссии"], provs := [
  rd «a160» "0/1" (allOf [yes reinstate, no direct, eq stage 1]) (.atMost 1) "по спорам о восстановлении на работе – один месяц ... в согласительную комиссию",
  rd «a160» "0/1" (allOf [yes reinstate, no direct, eq stage 2]) (.atMost 2) "а для обращения в суд – два месяца со дня вручения ... копии решения согласительной комиссии",
  rd «a160» "" (allOf [yes reinstate, yes direct]) (.atMost 3) "по спорам о восстановлении на работе – три месяца",
  rd «a160» "0/2" (no reinstate) (.atMost 12) "по другим трудовым спорам – один год"] }
theorem sound : q.Sound := Question.sound_of_check (by decide +kernel)
end Deadline

namespace BackPay
def q : Question := { about := "месяцев оплаты вынужденного прогула при восстановлении", measures := [], provs := [
  rd «a161» "1" .always (.atMost 6) "но не более чем за шесть месяцев"] }
theorem sound : q.Sound := Question.sound_of_check (by decide +kernel)
end BackPay

def questions : List Question := [Commission.q, Mediator.q, Registration.q, Review.q, Quorum.q, Chair.q, Execute.q, Whistleblower.q, Deadline.q, BackPay.q]

def skipped : List (String × String) := []

end KzLaw.Labour.Ch15
end
