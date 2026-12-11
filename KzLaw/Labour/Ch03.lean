import KzLaw.Labour.Basic
import KzLaw.Acts.K1500000414

/-! # Глава 3. Субъекты трудовых отношений, их права и обязанности (статьи 19-23) -/

noncomputable section
namespace KzLaw.Labour.Ch03
open Logic KzLaw.Labour KzLaw.Acts.K1500000414

/-! Выборные представители избраны действительно (1) или нет (0): собрание при присутствии не менее двух третей работников,
большинством голосов. Одно и то же условие стоит в определении (ст. 1 подп. 44) и в ст. 20 п. 1: проверяется, что они
совпадают. Присутствие задано в третях: `thirds` = ⌊3 · присутствующие / численность⌋, так что «не менее двух третей»
есть `thirds ≥ 2` точно. -/
namespace Election
abbrev thirds := 0
abbrev majority := 1
def q : Question := { about := "выборные представители работников избраны (1) или нет (0)", measures := ["⌊3 · присутствующие / численность работников⌋", "за проголосовало большинство участников"], provs := [
  rd «a1» "1/44" (allOf [ge thirds 2, yes majority]) (.value 1) "избранные ... большинством голосов участников при присутствии ... не менее двух третей работников",
  rd «a20» "1" (allOf [ge thirds 2, yes majority]) (.value 1) "избираются ... большинством голосов участников при присутствии на нем (ней) не менее двух третей",
  rd «a20» "1" (anyOf [lt thirds 2, no majority]) (.value 0) "иначе представители не избраны"] }
theorem sound : q.Sound := Question.sound_of_check (by decide +kernel)
example : q.answers [1, 1] = [.value 0] := by decide +kernel
end Election

/-! Кто представляет работников: профсоюз, а при его отсутствии выборные представители; если в профсоюзе меньше половины
работников, могут представлять и те и другие (ст. 20 п. 1). `halves` = ⌊2 · члены профсоюза / штатная численность⌋. -/
namespace Elected
abbrev union := 0
abbrev halves := 1
def q : Question := { about := "интересы работников представляют выборные представители", measures := ["в организации есть профсоюз", "⌊2 · члены профсоюза / штатная численность⌋"], provs := [
  rd «a20» "1" (no union) may "органы профессиональных союзов ..., а при их отсутствии – выборные представители",
  rd «a20» "1" (allOf [yes union, lt halves 1]) may "если членство ... составляет менее половины штатной численности ..., то интересы работников могут представлять профессиональные союзы и выборные представители",
  rd «a20» "1" (allOf [yes union, ge halves 1]) mustNot "интересы работников ... представляют органы профессиональных союзов (выборные представители лишь при их отсутствии)"] }
theorem sound : q.Sound := Question.sound_of_check (by decide +kernel)
end Elected

namespace Negotiations
abbrev union := 0
def q : Question := { about := "вести коллективные переговоры без участия профессионального союза", measures := ["в организации создан профсоюз"], provs := [
  rd «a20» "1" (yes union) mustNot "Не допускается ведение коллективных переговоров ... без участия профессионального союза, если в данной организации создан профессиональный союз"] }
theorem sound : q.Sound := Question.sound_of_check (by decide +kernel)
end Negotiations

namespace Reserve
def q : Question := { about := "срок письменного уведомления работодателя о контракте о воинской службе в резерве, рабочих дней", measures := [], provs := [
  rd «a22» "2/8" .always (.atMost 3) "в течение трех рабочих дней письменно уведомить работодателя о заключении контракта о прохождении воинской службы в резерве"] }
theorem sound : q.Sound := Question.sound_of_check (by decide +kernel)
end Reserve

/-! Работник обязан выполнять трудовые обязанности (ст. 22 п. 2 подп. 1) и вправе отказаться от работы при угрозе жизни
или здоровью (п. 1 подп. 19); работодатель при такой угрозе обязан приостановить работу (ст. 23 п. 2 подп. 13). -/
namespace Threat
abbrev threat := 0
def q : Question := { about := "работник выполняет порученную работу", measures := ["ситуация создаёт угрозу его жизни или здоровью"], provs := [
  rd «a22» "2/1" (no threat) must "выполнять трудовые обязанности в соответствии с ... трудовым, коллективным договорами, актами работодателя",
  rd «a22» "1/19" (yes threat) mayNot "отказ от выполнения работы при возникновении ситуации, создающей угрозу его здоровью или жизни"] }
theorem sound : q.Sound := Question.sound_of_check (by decide +kernel)
end Threat

namespace Suspend
abbrev threat := 0
def q : Question := { about := "работодатель приостанавливает работу", measures := ["продолжение работы создаёт угрозу жизни, здоровью работника и иных лиц"], provs := [
  rd «a23» "2/13" (yes threat) must "приостанавливать работу, если ее продолжение создает угрозу жизни, здоровью работника и иных лиц"] }
theorem sound : q.Sound := Question.sound_of_check (by decide +kernel)
end Suspend

def questions : List Question := [Election.q, Elected.q, Negotiations.q, Reserve.q, Threat.q, Suspend.q]

def skipped : List (String × String) := [
  ("19", "субъекты отношений: декларация"), ("20-1", "права объединений работодателей без условий"),
  ("21", "основания возникновения отношений и перечень предшествующих процедур")]

end KzLaw.Labour.Ch03
end
