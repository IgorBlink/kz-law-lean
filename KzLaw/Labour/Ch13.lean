import KzLaw.Labour.Basic
import KzLaw.Acts.K1500000414

/-! # Глава 13. Социальное партнёрство: соглашения (статьи 147-155) -/

noncomputable section
namespace KzLaw.Labour.Ch13
open Logic KzLaw.Labour KzLaw.Acts.K1500000414

namespace Answer
def q : Question := { about := "календарных дней, чтобы рассмотреть предложение о переговорах и начать их", measures := [], provs := [
  rd «a150» "1" .always (.atMost 10) "обязаны в течение десяти календарных дней рассмотреть их и приступить к переговорам"] }
theorem sound : q.Sound := Question.sound_of_check (by decide +kernel)
end Answer

namespace SignWithin
def q : Question := { about := "месяцев с начала переговоров до подписания соглашения с протоколом разногласий", measures := [], provs := [
  rd «a150» "1" .always (.atMost 3) "в течение трех месяцев со дня начала переговоров"] }
theorem sound : q.Sound := Question.sound_of_check (by decide +kernel)
end SignWithin

namespace AgreementTerm
def q : Question := { about := "срок действия соглашения, лет", measures := [], provs := [
  rd «a150» "4" .always (.atMost 3) "но не может превышать три года"] }
theorem sound : q.Sound := Question.sound_of_check (by decide +kernel)
end AgreementTerm

namespace MostFavourable
abbrev several := 0
abbrev applied := 1
def q : Question := { about := "применить наиболее благоприятные условия из нескольких соглашений", measures := ["на работника распространяются несколько соглашений", "письменное заявление работника"], provs := [
  rd «a150» "5" (allOf [yes several, yes applied]) must "применяются наиболее благоприятные для работников условия соглашений при наличии письменных заявлений"] }
theorem sound : q.Sound := Question.sound_of_check (by decide +kernel)
end MostFavourable

namespace Consensus
abbrev all := 0
def q : Question := { about := "комиссия принимает решение", measures := ["согласие всех сторон"], provs := [
  rd «a150» "6" (no all) mustNot "Решения комиссий принимаются только на основе достижения согласия всех сторон"] }
theorem sound : q.Sound := Question.sound_of_check (by decide +kernel)
end Consensus

namespace Register
def q : Question := { about := "дней на отправку отраслевого или регионального соглашения на регистрацию", measures := [], provs := [
  rd «a151» "1" .always (.atMost 10) "в десятидневный срок направляются для уведомительной регистрации"] }
theorem sound : q.Sound := Question.sound_of_check (by decide +kernel)
end Register

namespace Publish
def q : Question := { about := "календарных дней на официальную публикацию соглашения", measures := [], provs := [
  rd «a154» "5" .always (.atMost 30) "обязаны официально опубликовать соглашения в течение тридцати календарных дней"] }
theorem sound : q.Sound := Question.sound_of_check (by decide +kernel)
end Publish

namespace Content
abbrev items := 0
def q : Question := { about := "заключить соглашение", measures := ["сколько из четырёх обязательных положений ст. 153 п. 1 в нём есть"], provs := [
  rd «a153» "1" (lt items 4) mustNot "Соглашения должны включать в себя положения: о сроке действия; о порядке контроля ...; о порядке внесения изменений ...; об ответственности сторон"] }
theorem sound : q.Sound := Question.sound_of_check (by decide +kernel)
end Content

namespace Worse
abbrev worse := 0
def q : Question := { about := "применить положение соглашения", measures := ["ухудшает положение работника по сравнению с трудовым законодательством"], provs := [
  rd «a153» "7" (yes worse) mustNot "признаются недействительными и не подлежат применению"] }
theorem sound : q.Sound := Question.sound_of_check (by decide +kernel)
end Worse

def questions : List Question := [Answer.q, SignWithin.q, AgreementTerm.q, MostFavourable.q, Consensus.q, Register.q, Publish.q, Content.q, Worse.q]

def skipped : List (String × String) := [("147", "органы и принципы партнёрства: определения"), ("148", "организация партнёрства: компетенция"),
  ("149", "право на переговоры: без чисел и условий"), ("152", "стороны и виды соглашений: перечень"), ("155", "общественный контроль: без условий")]

end KzLaw.Labour.Ch13
end
