import KzLaw.Labour.Basic
import KzLaw.Acts.K1500000414

/-! # Глава 16. Коллективные трудовые споры и забастовки (статьи 162-178) -/

noncomputable section
namespace KzLaw.Labour.Ch16
open Logic KzLaw.Labour KzLaw.Acts.K1500000414

/-! Требования работников (ст. 164 п. 2) и решение о забастовке (ст. 171 п. 2): разные кворумы. Доли — в шестых долях
участников, чтобы «две трети» и «половина» были целыми. -/
namespace Demands
abbrev present := 0
abbrev votes := 1
def q : Question := { about := "собрание утвердило требования работников (1) или нет (0)", measures := ["присутствует, шестых долей работников", "голосов за, шестых долей участников (3 — ровно половина)"], provs := [
  rd «a164» "2" (allOf [ge present 4, gt votes 3]) (.value 1) "правомочным, если на нем присутствует не менее двух третей ... проголосовало более половины участников",
  rd «a164» "2" (anyOf [lt present 4, le votes 3]) (.value 0) "правомочным, если на нем присутствует не менее двух третей ... более половины"] }
theorem sound : q.Sound := Question.sound_of_check (by decide +kernel)
end Demands

namespace StrikeVote
abbrev present := 0
abbrev votes := 1
def q : Question := { about := "собрание приняло решение о забастовке (1) или нет (0)", measures := ["присутствует, шестых долей работников", "голосов за, шестых долей участников"], provs := [
  rd «a171» "2" (allOf [gt present 3, gt votes 3]) (.value 1) "правомочным, если на нем присутствует более половины ... принятыми большинством голосов участников",
  rd «a171» "2" (anyOf [le present 3, le votes 3]) (.value 0) "более половины ... большинством голосов"] }
theorem sound : q.Sound := Question.sound_of_check (by decide +kernel)
end StrikeVote

/-! Сроки примирительных процедур, рабочих дней. -/
namespace Steps
abbrev step := 0
def q : Question := { about := "рабочих дней на шаг (1 ответ работодателя, 2 ответ объединения работодателей, 3 создание примирительной комиссии, 4 рассмотрение в ней, 5 создание арбитража, 6 решение арбитража)", measures := ["шаг"], provs := [
  rd «a163» "2" (eq step 1) (.atMost 3) "Работодатель обязан рассмотреть выдвинутые работниками требования не позднее трех рабочих дней",
  rd «a163» "2" (eq step 2) (.atMost 5) "объединения (ассоциации, союзы) работодателей – не позднее пяти рабочих дней",
  rd «a165» "1" (eq step 3) (.atMost 3) "Решение о создании примирительной комиссии принимается в течение трех рабочих дней",
  rd «a165» "3" (eq step 4) (.atMost 7) "в срок не позднее семи рабочих дней со дня их поступления",
  rd «a166» "1" (eq step 5) (.atMost 2) "создается ... в течение двух рабочих дней со дня прекращения работы примирительной комиссии",
  rd «a166» "6" (eq step 6) (.atMost 5) "Решение трудового арбитража принимается не позднее пяти рабочих дней со дня его создания"] }
theorem sound : q.Sound := Question.sound_of_check (by decide +kernel)
end Steps

namespace SendDemands
def q : Question := { about := "календарных дней от собрания до отправки требований", measures := [], provs := [
  rd «a164» "3" .always (.atMost 3) "в трехдневный календарный срок со дня проведения собрания"] }
theorem sound : q.Sound := Question.sound_of_check (by decide +kernel)
end SendDemands

namespace Arbitration
abbrev conciliator := 0
def q : Question := { about := "членов трудового арбитража", measures := [], provs := [
  rd «a166» "2" .always (.atLeast 5) "Трудовой арбитраж должен состоять не менее чем из пяти человек"] }
theorem sound : q.Sound := Question.sound_of_check (by decide +kernel)
end Arbitration

namespace ArbitrationSeat
abbrev conciliator := 0
def q : Question := { about := "включить лицо в трудовой арбитраж", measures := ["был членом примирительной комиссии по тем же требованиям"], provs := [
  rd «a166» "2" (yes conciliator) mustNot "члены примирительной комиссии не могут входить в состав трудового арбитража"] }
theorem sound : q.Sound := Question.sound_of_check (by decide +kernel)
end ArbitrationSeat

namespace ArbitrationRequired
abbrev failed := 0
abbrev strikeBanned := 1
def q : Question := { about := "создать трудовой арбитраж", measures := ["примирительная комиссия не достигла соглашения", "забастовки запрещены или ограничены"], provs := [
  rd «a165» "6" (yes failed) must "При недостижении соглашения в примирительной комиссии ... для разрешения спора создается трудовой арбитраж",
  rd «a166» "7" (allOf [yes failed, yes strikeBanned]) must "в организациях, в которых ... запрещено или ограничено проведение забастовок, создание трудового арбитража обязательно"] }
theorem sound : q.Sound := Question.sound_of_check (by decide +kernel)
end ArbitrationRequired

/-! Часовая предупредительная забастовка (ст. 166 п. 5-1). -/
namespace Warning
abbrev arbitration := 0
abbrev count := 1
abbrev minutes := 2
abbrev people := 3
abbrev noticeDays := 4
abbrev banned := 5
def q : Question := { about := "провести предупредительную забастовку", measures := ["спор рассматривает трудовой арбитраж", "уже проведено предупредительных забастовок", "длительность, минут", "участников", "рабочих дней с письменного предупреждения работодателя", "случай ст. 176 п. 1"], provs := [
  rd «a166» "5-1" (allOf [yes arbitration, eq count 0, le minutes 60, le people 50, ge noticeDays 3, no banned]) may "может быть однократно проведена часовая предупредительная забастовка ..., в которой могут принять участие не более пятидесяти работников",
  rd «a166» "5-1" (anyOf [ge count 1, gt minutes 60, gt people 50, lt noticeDays 3, yes banned]) mustNot "однократно ... часовая ... не более пятидесяти ... не позднее чем за три рабочих дня, за исключением случаев ... статьи 176"] }
theorem sound : q.Sound := Question.sound_of_check (by decide +kernel)
end Warning

/-! Право на забастовку (ст. 171 п. 1, ст. 172 п. 1, ст. 176 п. 1). -/
namespace Strike
abbrev ground := 0
abbrev noticeDays := 1
abbrev illegal := 2
def q : Question := { about := "провести забастовку", measures := ["примирительные процедуры не дали результата, работодатель уклоняется или не исполняет соглашение", "рабочих дней с письменного предупреждения", "случай ст. 176 п. 1: военное или чрезвычайное положение, оборона, жизнеобеспечение без минимума, опасные объекты без минимума, угроза жизни"], provs := [
  rd «a171» "1" (allOf [yes ground, ge noticeDays 5, no illegal]) may "Работники могут принять решение о проведении забастовки, если посредством примирительных процедур не удалось",
  rd «a172» "1" (lt noticeDays 5) mustNot "должны быть письменно предупреждены ... не позднее чем за пять рабочих дней до ее объявления",
  rd «a176» "1" (yes illegal) mustNot "Забастовки признаются незаконными",
  rd «a176» "1/3" (no ground) mustNot "в случае объявления или проведения с нарушением сроков, процедур и требований, предусмотренных настоящим Кодексом"] }
theorem sound : q.Sound := Question.sound_of_check (by decide +kernel)
end Strike

namespace Resume
def q : Question := { about := "рабочих дней предупреждения о возобновлении забастовки", measures := [], provs := [
  rd «a173» "3" .always (.atLeast 3) "должны быть предупреждены о возобновлении забастовки не позднее чем за три рабочих дня"] }
theorem sound : q.Sound := Question.sound_of_check (by decide +kernel)
end Resume

namespace BackToWork
def q : Question := { about := "дней после решения о приостановке, чтобы вернуться к работе", measures := [], provs := [
  rd «a174» "" .always (.atMost 1) "обязаны вернуться к работе не позднее следующего дня"] }
theorem sound : q.Sound := Question.sound_of_check (by decide +kernel)
end BackToWork

namespace Minimum
abbrev doing := 0
def q : Question := { about := "работник участвует в забастовке", measures := ["выполняет минимум необходимых работ"], provs := [
  rd «a174» "" (yes doing) mustNot "не вправе участвовать в забастовке на период выполнения ... указанных работ"] }
theorem sound : q.Sound := Question.sound_of_check (by decide +kernel)
end Minimum

/-! Дисциплина за забастовку (ст. 175 п. 1, ст. 177). Исключение п. 1 ч. 2 сказано в той же статье. -/
namespace Discipline
abbrev status := 0
def q : Question := { about := "наложить взыскание за организацию или участие в забастовке (status: 0 законная, 1 незаконная по ст. 176 п. 1 без решения суда, 2 признана судом незаконной)", measures := ["статус забастовки"], provs := [
  rd «a175» "1" (eq status 0) mustNot "не может рассматриваться как нарушение работником трудовой дисциплины",
  rd «a177» "" (eq status 2) may "При признании судом забастовки незаконной работодатель может привлечь к дисциплинарной ответственности"] }
theorem sound : q.Sound := Question.sound_of_check (by decide +kernel)
end Discipline

namespace StrikePay
abbrev unpaid := 0
def q : Question := { about := "сохранить зарплату участнику забастовки", measures := ["забастовка из-за невыплаты или задержки зарплаты"], provs := [
  rd «a175» "2" (no unpaid) mayNot "Заработная плата за время забастовки участвующим в ней работникам не сохраняется",
  rd «a175» "2" (yes unpaid) must "кроме случаев, когда забастовка проводится в связи с невыплатой или несвоевременной выплатой"] }
theorem sound : q.Sound := Question.sound_of_check (by decide +kernel)
end StrikePay

namespace Replace
def q : Question := { about := "заменить участников законной забастовки", measures := [], provs := [
  rd «a175» "3" .always mustNot "Не допускается замена работников, участвующих в забастовке",
  rd «a137-1» "5/1" .always mustNot "Не допускается направление работников направляющей стороны ... для замены работников, участвующих в забастовке"] }
theorem sound : q.Sound := Question.sound_of_check (by decide +kernel)
end Replace

namespace Representative
abbrev consent := 0
def q : Question := { about := "взыскание, перевод или увольнение представителя работников во время спора", measures := ["согласие органа, уполномочившего его"], provs := [
  rd «a169» "" (no consent) mustNot "не могут быть ... подвергнуты дисциплинарному взысканию, переведены ... или с ними не могут быть расторгнуты трудовые договоры ... без предварительного согласия"] }
theorem sound : q.Sound := Question.sound_of_check (by decide +kernel)
end Representative

namespace Lockout
abbrev ground22 := 0
def q : Question := { about := "уволить работника в связи с участием в споре или забастовке", measures := ["основание подп. 22) ст. 52 п. 1"], provs := [
  rd «a178» "" (no ground22) mustNot "запрещается локаут ..., за исключением случая, предусмотренного подпунктом 22) пункта 1 статьи 52"] }
theorem sound : q.Sound := Question.sound_of_check (by decide +kernel)
end Lockout

namespace Evade
def q : Question := { about := "сторона уклоняется от примирительных процедур", measures := [], provs := [
  rd «a170» "1" .always mustNot "Ни одна из сторон не вправе уклоняться от участия в примирительных процедурах"] }
theorem sound : q.Sound := Question.sound_of_check (by decide +kernel)
end Evade

def questions : List Question := [Demands.q, StrikeVote.q, Steps.q, SendDemands.q, Arbitration.q, ArbitrationSeat.q,
  ArbitrationRequired.q, Warning.q, Strike.q, Resume.q, BackToWork.q, Minimum.q, Discipline.q, StrikePay.q, Replace.q,
  Representative.q, Lockout.q, Evade.q]

def skipped : List (String × String) := [("162", "понятия главы: определения"), ("167", "посредник: порядок по соглашению сторон"),
  ("168", "последствия соглашения: без условий для проверки")]

end KzLaw.Labour.Ch16
end
