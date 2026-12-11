import KzLaw.Labour.Basic
import KzLaw.Acts.K1500000414

/-! # Глава 20. Расследование и учёт несчастных случаев (статьи 186-190) -/

noncomputable section
namespace KzLaw.Labour.Ch20
open Logic KzLaw.Labour KzLaw.Acts.K1500000414

namespace Special
abbrev severe := 0
abbrev victims := 1
abbrev poisoning := 2
def q : Question := { about := "провести специальное расследование", measures := ["тяжёлый или смертельный исход", "пострадавших одновременно", "групповое острое отравление"], provs := [
  rd «a188» "3/1" (yes severe) must "Специальному расследованию подлежат: несчастные случаи ... с тяжелым или со смертельным исходом",
  rd «a188» "3/2" (ge victims 2) must "групповые несчастные случаи ..., происшедшие одновременно с двумя и более работниками",
  rd «a188» "3/3" (yes poisoning) must "групповые случаи острого отравления",
  rd «a190» "1" (anyOf [yes severe, ge victims 2]) must "с тяжелым, со смертельным исходом и групповые несчастные случаи подлежат специальному расследованию"] }
theorem sound : q.Sound := Question.sound_of_check (by decide +kernel)
end Special

namespace Member
abbrev responsible := 0
def q : Question := { about := "включить лицо в комиссию по расследованию", measures := ["непосредственно отвечает за безопасность на участке, где произошёл случай"], provs := [
  rd «a188» "2" (yes responsible) mustNot "при проведении расследования в состав комиссии не включается"] }
theorem sound : q.Sound := Question.sound_of_check (by decide +kernel)
end Member

/-! Сроки (каждый вид в своей единице, она названа в вопросе). -/
namespace Deadlines
abbrev kind := 0
def q : Question := { about := "срок (kind: 1 создание комиссии, часов; 2 сообщение работодателя, часов; 3 уведомление страховщика, рабочих дней; 4 сообщение медорганизации, рабочих дней; 5 расследование, рабочих дней без продлений; 6 расследование по заявлению, рабочих дней; 7 материалы ДТП, дней; 8 акт о несчастном случае, рабочих дней; 9 ответ на несогласие, рабочих дней; 10 материалы в полицию, рабочих дней)", measures := ["вид срока"], provs := [
  rd «a188» "1" (eq kind 1) (.atMost 24) "создаваемой актом работодателя в течение двадцати четырех часов",
  rd «a188» "4" (eq kind 1) (.atMost 24) "Специальное расследование ... комиссией, создаваемой в течение двадцати четырех часов",
  rd «a188-1» "3" (eq kind 1) (.atMost 24) "создаваемой в течение двадцати четырех часов территориальным подразделением",
  rd «a187» "2" (eq kind 2) (.atMost 24) "Работодатель немедленно в течение суток сообщает о несчастном случае",
  rd «a187» "2-1" (eq kind 3) (.atMost 3) "незамедлительно, но не позднее трех рабочих дней ... уведомляет страховую организацию",
  rd «a186» "5" (eq kind 4) (.atMost 2) "не позднее двух рабочих дней должны информировать работодателей",
  rd «a189» "1" (eq kind 5) (.atMost 10) "не должен превышать десять рабочих дней со дня создания комиссии",
  rd «a189» "2" (eq kind 6) (.atMost 10) "в течение десяти рабочих дней со дня регистрации заявления",
  rd «a189» "8" (eq kind 7) (.atMost 5) "в пятидневный срок со дня транспортного происшествия",
  rd «a190» "6" (eq kind 8) (.atMost 3) "не позднее трех рабочих дней обязан оформить акт о несчастном случае",
  rd «a190» "3" (eq kind 9) (.atMost 10) "обязан в течение десяти рабочих дней рассмотреть их заявление",
  rd «a190» "10" (eq kind 10) (.atMost 7) "направляются в течение семи рабочих дней в территориальный орган полиции"] }
theorem sound : q.Sound := Question.sound_of_check (by decide +kernel)
end Deadlines

namespace Extensions
def q : Question := { about := "продлений срока расследования на 10 рабочих дней", measures := [], provs := [
  rd «a189» "1" .always (.atMost 2) "могут быть продлены ... на десять рабочих дней не более двух раз"] }
theorem sound : q.Sound := Question.sound_of_check (by decide +kernel)
end Extensions

namespace VictimFault
abbrev gross := 0
def q : Question := { about := "степень вины пострадавшего, %", measures := ["грубая неосторожность пострадавшего вызвала или увеличила вред"], provs := [
  rd «a190» "2" (yes gross) (.atMost 25) "устанавливает степень вины пострадавшего в процентах, но не более двадцати пяти процентов",
  rd «a190» "2" (no gross) (.value 0) "Если ... установлено, что грубая неосторожность пострадавшего явилась причиной"] }
theorem sound : q.Sound := Question.sound_of_check (by decide +kernel)
end VictimFault

namespace Parallel
abbrev chairAgreed := 0
def q : Question := { about := "опрашивать свидетелей или вести параллельное расследование", measures := ["согласие председателя комиссии по специальному расследованию"], provs := [
  rd «a189» "4" (no chairAgreed) mustNot "Категорически запрещается без согласия председателя комиссии"] }
theorem sound : q.Sound := Question.sound_of_check (by decide +kernel)
end Parallel

namespace Keep
def q : Question := { about := "лет хранения материалов расследования", measures := [], provs := [
  rd «a190» "13" .always (.atLeast 45) "подлежат хранению ... в течение сорока пяти лет"] }
theorem sound : q.Sound := Question.sound_of_check (by decide +kernel)
end Keep

def questions : List Question := [Special.q, Member.q, Deadlines.q, Extensions.q, VictimFault.q, Parallel.q, Keep.q]

def skipped : List (String × String) := [("187-1", "обязанности принимающей стороны: перечень без чисел")]

end KzLaw.Labour.Ch20
end
