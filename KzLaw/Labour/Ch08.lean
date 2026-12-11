import KzLaw.Labour.Basic
import KzLaw.Acts.K1500000414

/-! # Глава 8. Нормирование и оплата труда (статьи 101-115). Проценты — целые числа: 150 есть «полуторный размер». -/

noncomputable section
namespace KzLaw.Labour.Ch08
open Logic KzLaw.Labour KzLaw.Acts.K1500000414

namespace NormsNotice
def q : Question := { about := "за сколько месяцев извещают о новых нормах труда", measures := [], provs := [
  rd «a101» "4" .always (.atLeast 1) "О введении работодателем новых норм труда работники извещаются не позднее чем за один месяц"] }
theorem sound : q.Sound := Question.sound_of_check (by decide +kernel)
end NormsNotice

/-! Минимальная зарплата (ст. 103 п. 2, ст. 104 п. 2, 3), % минимального размера месячной заработной платы (МЗП).
Ст. 103 п. 2 не распространяется на неполное время и совместное трудоустройство (ст. 75 п. 2 ч. 2). -/
namespace MinWage
abbrev fullNorm := 0
abbrev reduced := 1
abbrev kind := 2
def q : Question := { about := "оплата, % МЗП (kind: 1 месячная зарплата, 2 тариф первого разряда, 3 часовая ставка × часы месяца)", measures := ["отработана вся норма и выполнены обязанности", "неполное время или совместное трудоустройство", "что сравнивается"], provs := [
  rd «a103» "2" (allOf [eq kind 1, yes fullNorm, no reduced]) (.atLeast 100) "не может быть ниже минимального размера месячной заработной платы",
  rd «a104» "3" (eq kind 2) (.atLeast 100) "размер месячной тарифной ставки работника первого разряда ... не может быть ниже минимального размера",
  rd «a104» "2" (eq kind 3) (.atLeast 100) "Минимальный размер часовой заработной платы ... не может быть ниже минимального размера месячной заработной платы, деленной на среднемесячное количество рабочих часов"] }
theorem sound : q.Sound := Question.sound_of_check (by decide +kernel)
end MinWage

namespace Agency
def q : Question := { about := "основная зарплата работника направляющей стороны, % зарплаты аналогичного работника принимающей", measures := [], provs := [
  rd «a103» "1-1" .always (.atLeast 100) "должен быть не ниже размера основной заработной платы работников принимающей стороны по аналогичной должности"] }
theorem sound : q.Sound := Question.sound_of_check (by decide +kernel)
end Agency

namespace Harmful
abbrev harmful := 0
abbrev confirmed := 1
abbrev attested := 2
def q : Question := { about := "установить повышенную оплату за тяжёлые, вредные или опасные работы", measures := ["работа по Списку", "подтверждена аттестацией", "аттестация проводилась или место подлежит ей"], provs := [
  rd «a105» "3" (allOf [yes harmful, yes confirmed]) must "предоставляются работникам, труд которых ... подтвержден результатами аттестации",
  rd «a105» "3" (allOf [yes harmful, no attested]) must "В случае непроведения работодателем аттестации ... производится согласно Списку"] }
theorem sound : q.Sound := Question.sound_of_check (by decide +kernel)
end Harmful

namespace Hourly
abbrev reduced := 0
abbrev part := 1
def q : Question := { about := "установить почасовую оплату", measures := ["сокращённое время отдельных категорий (ст. 69)", "неполный день, совместное трудоустройство, временная или разовая работа"], provs := [
  rd «a106» "1" (yes reduced) must "При сокращенной продолжительности рабочего времени для отдельных категорий работников ... устанавливается почасовая оплата",
  rd «a106» "1" (yes part) may "может устанавливаться почасовая оплата труда ... при неполном рабочем дне ..., применении совместного трудоустройства"] }
theorem sound : q.Sound := Question.sound_of_check (by decide +kernel)
end Hourly

namespace BaseShare
def q : Question := { about := "доля основной зарплаты без единовременных стимулирующих выплат, %", measures := [], provs := [
  rd «a107» "4" .always (.atLeast 75) "должна обеспечить долю основной заработной платы не менее 75 процентов"] }
theorem sound : q.Sound := Question.sound_of_check (by decide +kernel)
end BaseShare

namespace PayWorse
abbrev worse := 0
def q : Question := { about := "установить условия оплаты договором или актом работодателя", measures := ["условия хуже Кодекса или нормативных актов"], provs := [
  rd «a107» "5" (yes worse) mustNot "не могут быть ухудшены по сравнению с условиями, установленными настоящим Кодексом"] }
theorem sound : q.Sound := Question.sound_of_check (by decide +kernel)
end PayWorse

/-! Повышенная оплата (ст. 108-110), % дневной (часовой) ставки. При сдельной оплате ст. 108 называет доплату, а не весь размер. -/
namespace Premium
abbrev kind := 0
abbrev piece := 1
def q : Question := { about := "оплата часа, % ставки (kind: 1 сверхурочный, 2 выходной или праздничный, 3 ночной); при сдельной сверхурочной — доплата", measures := ["вид работы", "сдельная оплата"], provs := [
  rd «a108» "" (allOf [eq kind 1, no piece]) (.atLeast 150) "При повременной оплате ... не ниже чем в полуторном размере",
  rd «a108» "" (allOf [eq kind 1, yes piece]) (.atLeast 50) "При сдельной оплате труда доплата ... в размере не ниже пятидесяти процентов",
  rd «a109» "" (eq kind 2) (.atLeast 150) "Оплата работы в праздничные и выходные дни ... не ниже чем в полуторном размере",
  rd «a110» "" (eq kind 3) (.atLeast 150) "Каждый час работы в ночное время ... не ниже чем в полуторном размере"] }
theorem sound : q.Sound := Question.sound_of_check (by decide +kernel)
end Premium

namespace OvertimeRest
def q : Question := { about := "часов отдыха за час сверхурочной работы по соглашению", measures := [], provs := [
  rd «a108» "" .always (.atLeast 1) "не менее одного часа отдыха за один час сверхурочной работы"] }
theorem sound : q.Sound := Question.sound_of_check (by decide +kernel)
end OvertimeRest

namespace ExtraWork
def q : Question := { about := "за сколько рабочих дней предупредить об отказе или отмене дополнительной работы", measures := [], provs := [
  rd «a111» "4" .always (.atLeast 3) "не позднее чем за три рабочих дня до прекращения дополнительной работы"] }
theorem sound : q.Sound := Question.sound_of_check (by decide +kernel)
end ExtraWork

/-! Простой (ст. 112 п. 1). Единицы разные по смыслу и не пересекаются: МЗП при причине вне сторон, средняя зарплата при вине работодателя. -/
namespace Idle
abbrev cause := 0
def q : Question := { about := "оплата простоя, % (cause: 1 не зависит от сторон — % МЗП, 2 вина работодателя — % средней зарплаты, 3 вина работника)", measures := ["причина простоя"], provs := [
  rd «a112» "1" (eq cause 1) (.atLeast 100) "по причине, не зависящей от работодателя и работника, ... не ниже минимального размера заработной платы",
  rd «a112» "1" (eq cause 2) (.atLeast 50) "по вине работодателя – в размере не менее пятидесяти процентов от средней заработной платы",
  rd «a112» "1" (eq cause 3) (.value 0) "Время простоя, допущенного по вине работника, оплате не подлежит"] }
theorem sound : q.Sound := Question.sound_of_check (by decide +kernel)
end Idle

namespace PayDay
def q : Question := { about := "последний день следующего месяца для выплаты зарплаты", measures := [], provs := [
  rd «a113» "1" .always (.atMost 10) "не реже одного раза в месяц не позже первой декады следующего месяца"] }
theorem sound : q.Sound := Question.sound_of_check (by decide +kernel)
end PayDay

namespace FinalPay
def q : Question := { about := "рабочих дней после прекращения договора на расчёт", measures := [], provs := [
  rd «a113» "4" .always (.atMost 3) "не позднее трех рабочих дней после его прекращения"] }
theorem sound : q.Sound := Question.sound_of_check (by decide +kernel)
end FinalPay

namespace Average
abbrev worked := 0
abbrev collective := 1
def q : Question := { about := "расчётный период средней зарплаты, месяцев", measures := ["отработано месяцев", "коллективный договор задаёт иной период, не ухудшающий положения"], provs := [
  rd «a114» "2" (allOf [ge worked 12, no collective]) (.value 12) "расчетным периодом являются двенадцать календарных месяцев, предшествующих событию",
  rd «a114» "2" (allOf [lt worked 12, no collective]) (.atMost 11) "Для работников, проработавших менее двенадцати календарных месяцев, ... за фактически отработанное время"] }
theorem sound : q.Sound := Question.sound_of_check (by decide +kernel)
end Average

/-! Удержания из зарплаты (ст. 115). Основания п. 2 подп. 1-4 работают по акту работодателя, подп. 5 — только с согласием.
Подп. 4 не действует, если вместо отпуска выплачена компенсация (ст. 95 п. 3). -/
namespace Deduction
abbrev court := 0
abbrev law := 1
abbrev ground := 2
abbrev consent := 3
abbrev compensated := 4
def q : Question := { about := "удержать из зарплаты", measures := ["решение суда", "случай закона", "основание п. 2 (1 командировка, 2 обучение, 3 аванс, 4 перенос или отзыв из отпуска, 5 иное)", "письменное согласие работника", "при отзыве выплачена компенсация по ст. 95 п. 3"], provs := [
  rd «a115» "1" (anyOf [yes court, yes law]) may "производятся по решению суда, а также в случаях, предусмотренных законами",
  rd «a115» "2" (anyOf [eq ground 1, eq ground 2, eq ground 3]) may "могут производиться на основании акта работодателя с уведомлением работника",
  rd «a115» "2/4" (allOf [eq ground 4, no compensated]) may "в случаях перенесения или отзыва работника из ежегодного оплачиваемого трудового отпуска, за исключением пункта 3 статьи 95",
  rd «a115» "2/5" (allOf [eq ground 5, yes consent]) may "в иных случаях при наличии письменного согласия работника",
  rd «a115» "1" (allOf [no court, no law, anyOf [eq ground 0, gt ground 5, allOf [eq ground 4, yes compensated], allOf [eq ground 5, no consent]]]) mustNot "производятся по решению суда, а также в случаях, предусмотренных законами ... и настоящей статьей"] }
theorem sound : q.Sound := Question.sound_of_check (by decide +kernel)
end Deduction

namespace DeductionCap
def q : Question := { about := "ежемесячное удержание, % причитающейся зарплаты", measures := [], provs := [
  rd «a115» "3" .always (.atMost 50) "размер ежемесячного удержания не может превышать пятьдесят процентов"] }
theorem sound : q.Sound := Question.sound_of_check (by decide +kernel)
end DeductionCap

def questions : List Question := [NormsNotice.q, MinWage.q, Agency.q, Harmful.q, Hourly.q, BaseShare.q, PayWorse.q, Premium.q,
  OvertimeRest.q, ExtraWork.q, Idle.q, PayDay.q, FinalPay.q, Average.q, Deduction.q, DeductionCap.q]

def skipped : List (String × String) := [("102", "государственные гарантии: перечень")]

end KzLaw.Labour.Ch08
end
