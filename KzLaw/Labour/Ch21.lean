import KzLaw.Labour.Basic
import KzLaw.Acts.K1500000414

/-! # Глава 21. Государственный контроль за соблюдением трудового законодательства (статьи 191-200) -/

noncomputable section
namespace KzLaw.Labour.Ch21
open Logic KzLaw.Labour KzLaw.Acts.K1500000414

/-! Приостановка деятельности инспектором (ст. 193 подп. 6). Остановить организацию целиком может только главный инспектор. -/
namespace Suspend
abbrev scope := 0
abbrev chief := 1
abbrev danger := 2
def q : Question := { about := "инспектор приостанавливает деятельность (scope: 1 участок или оборудование, 2 организация целиком)", measures := ["что приостанавливается", "главный государственный инспектор (республики, области, города)", "нарушение требований безопасности; для организации — угроза жизни, не устранимая частичной остановкой"], provs := [
  rd «a193» "0/6" (allOf [eq scope 1, yes danger]) may "приостанавливать (запрещать) деятельность отдельных производств, цехов, участков, рабочих мест",
  rd «a193» "0/6" (allOf [eq scope 2, yes chief, yes danger]) may "главный государственный инспектор ... вправе приостанавливать (запрещать) деятельность организации",
  rd «a193» "0/6" (allOf [eq scope 2, no chief]) mustNot "главный государственный инспектор труда ... вправе (другой инспектор — нет)"] }
theorem sound : q.Sound := Question.sound_of_check (by decide +kernel)
end Suspend

namespace SuspendDays
def q : Question := { about := "рабочих дней приостановки без иска в суд", measures := [], provs := [
  rd «a193» "0/6" .always (.atMost 5) "на срок не более пяти рабочих дней с обязательным предъявлением в указанный срок иска в суд"] }
theorem sound : q.Sound := Question.sound_of_check (by decide +kernel)
end SuspendDays

namespace Copies
def q : Question := { about := "экземпляров акта инспектора", measures := [], provs := [
  rd «a195» "2" .always (.value 2) "Акты составляются в двух экземплярах"] }
theorem sound : q.Sound := Question.sound_of_check (by decide +kernel)
end Copies

namespace Binding
def q : Question := { about := "исполнить акт государственного инспектора труда", measures := [], provs := [
  rd «a195» "3" .always must "Акты государственного инспектора труда обязательны для исполнения"] }
theorem sound : q.Sound := Question.sound_of_check (by decide +kernel)
end Binding

namespace Secrets
def q : Question := { about := "инспектор разглашает охраняемую законом тайну", measures := [], provs := [
  rd «a194» "0/8" .always mustNot "не разглашать сведения, составляющие государственные секреты"] }
theorem sound : q.Sound := Question.sound_of_check (by decide +kernel)
end Secrets

namespace PayOrder
abbrev step := 0
def q : Question := { about := "рабочих дней (step: 1 обжалование предписания о зарплате, 2 решение по жалобе, 3 направление на принудительное исполнение)", measures := ["шаг"], provs := [
  rd «a198» "3" (eq step 1) (.atMost 10) "может быть обжаловано ... в течение десяти рабочих дней со дня получения предписания",
  rd «a198» "3" (eq step 2) (.atMost 10) "принимает соответствующее решение по жалобе в течение десяти рабочих дней",
  rd «a198» "3" (eq step 3) (.atMost 3) "не позднее трех рабочих дней ... направляется на принудительное исполнение"] }
theorem sound : q.Sound := Question.sound_of_check (by decide +kernel)
end PayOrder

def questions : List Question := [Suspend.q, SuspendDays.q, Copies.q, Binding.q, Secrets.q, PayOrder.q]

def skipped : List (String × String) := [("191", "инспекторы труда: перечень и компетенция"), ("192", "принципы и задачи: перечень"),
  ("196", "взаимодействие органов: без условий"), ("200", "декларирование: порядок определяет орган")]

end KzLaw.Labour.Ch21
end
