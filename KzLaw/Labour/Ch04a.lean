import KzLaw.Labour.Basic
import KzLaw.Acts.K1500000414

/-! # Глава 4. Трудовой договор, часть 1: заключение, испытание, переводы, отстранение (статьи 24-48) -/

noncomputable section
namespace KzLaw.Labour.Ch04a
open Logic KzLaw.Labour KzLaw.Acts.K1500000414

/-! Отказ в заключении договора из-за беременности, детей до трёх лет, несовершеннолетия, инвалидности (ст. 25 п. 2). -/
namespace Equality
abbrev ground := 0
abbrev codeCase := 1
def q : Question := { about := "отказать в заключении трудового договора из-за беременности, ребёнка до трёх лет, несовершеннолетия или инвалидности", measures := ["отказ по такому обстоятельству", "случай, предусмотренный Кодексом"], provs := [
  rd «a25» "2" (allOf [yes ground, no codeCase]) mustNot "не могут ограничивать право заключения трудового договора",
  rd «a25» "2" (allOf [yes ground, yes codeCase]) may "за исключением случаев, предусмотренных настоящим Кодексом"] }
theorem sound : q.Sound := Question.sound_of_check (by decide +kernel)
end Equality

namespace RefusalReason
abbrev ground := 0
abbrev asked := 1
def q : Question := { about := "работодатель письменно сообщает причину отказа в заключении договора", measures := ["лицо с обстоятельством ст. 25 п. 2", "лицо потребовало"], provs := [
  rd «a25» "2" (allOf [yes ground, yes asked]) must "По требованию лица ... работодатель обязан в письменном виде сообщить причину отказа"] }
theorem sound : q.Sound := Question.sound_of_check (by decide +kernel)
end RefusalReason

/-! Бывший государственный служащий в коммерческой организации (ст. 26 п. 1 подп. 1 и п. 2 подп. 1). `months` — месяцев
после прекращения службы. -/
namespace FormerOfficial
abbrev months := 0
abbrev controlled := 1
abbrev managerial := 2
abbrev quasi := 3
abbrev stateOver50 := 4
def q : Question := { about := "заключить договор или трудоустроить в коммерческую организацию бывшего государственного служащего", measures := ["месяцев после прекращения госслужбы", "за последний год контролировал организацию или решал о ней", "должность с управленческими функциями", "организация квазигосударственного сектора", "доля государства более 50%"], provs := [
  rd «a26» "1/1" (allOf [lt months 12, yes controlled, yes managerial, no quasi]) mustNot "в коммерческую организацию на должность, связанную с выполнением управленческих функций ... в течение одного года",
  rd «a26» "2/1" (allOf [lt months 12, yes controlled, no stateOver50]) mustNot "трудоустройство в коммерческую организацию, за исключением ... доля государства составляет более пятидесяти процентов ... в течение одного года"] }
theorem sound : q.Sound := Question.sound_of_check (by decide +kernel)
end FormerOfficial

/-! Коррупционные правонарушения (ст. 26 п. 1 подп. 2, 2-1, п. 2 подп. 2). -/
namespace Corruption
abbrev crime := 0
abbrev penalty := 1
abbrev years := 2
abbrev listed := 3
abbrev quasi := 4
def q : Question := { about := "заключить договор с лицом, совершившим коррупционное правонарушение", measures := ["совершил коррупционное преступление", "налагалось административное взыскание за коррупционное правонарушение", "лет с момента взыскания", "должность из ст. 26 п. 1 подп. 2", "субъект квазигосударственного сектора"], provs := [
  rd «a26» "1/2" (allOf [yes crime, yes listed]) mustNot "лица, совершившего коррупционное преступление: на должность служащего Национального Банка ...",
  rd «a26» "1/2-1" (allOf [yes penalty, lt years 3, yes listed]) mustNot "в течение трех лет до трудоустройства за совершение административного коррупционного правонарушения налагалось административное взыскание",
  rd «a26» "2/2" (allOf [yes crime, yes quasi]) mustNot "в субъекты квазигосударственного сектора лица, совершившего коррупционное преступление"] }
theorem sound : q.Sound := Question.sound_of_check (by decide +kernel)
end Corruption

namespace Immigrants
def q : Question := { about := "число трудовых иммигрантов у одного работодателя — физического лица в домашнем хозяйстве одновременно", measures := [], provs := [
  rd «a26» "1/7" .always (.atMost 5) "одним работодателем – физическим лицом одновременно более чем с пятью трудовыми иммигрантами"] }
theorem sound : q.Sound := Question.sound_of_check (by decide +kernel)
end Immigrants

/-! Договор с физическим лицом с хотя бы одним признаком трудового (ст. 27) признаётся трудовым (ст. 26 п. 1-1). -/
namespace Disguised
abbrev function := 0
abbrev personal := 1
abbrev wage := 2
def q : Question := { about := "договор с физическим лицом признаётся трудовым (1)", measures := ["работа по квалификации, специальности, профессии или должности", "лично, с подчинением трудовому распорядку", "заработная плата за труд"], provs := [
  rd «a26» "1-1" (anyOf [yes function, yes personal, yes wage]) (.value 1) "Договор, содержащий один или несколько отличительных признаков трудового договора ... признается трудовым договором",
  rd «a27» "" (anyOf [yes function, yes personal, yes wage]) (.value 1) "Отличительными признаками трудового договора ... является наличие в нем одного из следующих условий"] }
theorem sound : q.Sound := Question.sound_of_check (by decide +kernel)
end Disguised

namespace CivilContract
abbrev sign := 0
def q : Question := { about := "заключить с физическим лицом гражданско-правовой договор", measures := ["есть признак трудового договора по ст. 27"], provs := [
  rd «a26» "1-1" (yes sign) mustNot "Не допускается заключение с физическим лицом гражданско-правового договора, если в нем присутствует хотя бы один из отличительных признаков"] }
theorem sound : q.Sound := Question.sound_of_check (by decide +kernel)
end CivilContract

namespace MinorsRecord
abbrev record := 0
abbrev minorsWork := 1
abbrev dropped := 2
def q : Question := { about := "допустить к работе с участием несовершеннолетних в образовании, спорте, медицине, культуре", measures := ["судимость или уголовное преследование за перечисленные преступления", "организация с участием несовершеннолетних", "преследование прекращено по подп. 1), 2) ч. 1 ст. 35 УПК"], provs := [
  rd «a26» "2/3" (allOf [yes record, yes minorsWork, no dropped]) mustNot "не допускаются лица, имеющие или имевшие судимость ... за уголовные правонарушения: убийство ..."] }
theorem sound : q.Sound := Question.sound_of_check (by decide +kernel)
end MinorsRecord

namespace RecordCertificate
abbrev minorsWork := 0
def q : Question := { about := "лицо представляет справку о судимости по перечисленным преступлениям", measures := ["работа с участием несовершеннолетних в образовании, спорте, медицине, культуре"], provs := [
  rd «a32» "2" (yes minorsWork) must "лицо представляет справку о наличии либо отсутствии сведений о совершении уголовного правонарушения"] }
theorem sound : q.Sound := Question.sound_of_check (by decide +kernel)
end RecordCertificate

/-! Совместительство: запрещено несовершеннолетним и занятым на тяжёлых, вредных, опасных работах, кроме медицинских
работников (ст. 26 п. 2 подп. 5). Исключение отнесено к занятым на вредных работах. -/
namespace PartTimeJob
abbrev age := 0
abbrev harmful := 1
abbrev medical := 2
def q : Question := { about := "трудоустроить по совместительству", measures := ["возраст, лет", "занят на тяжёлых, вредных или опасных работах", "медицинский работник"], provs := [
  rd «a26» "2/5" (lt age 18) mustNot "на работу по совместительству работников, не достигших восемнадцатилетнего возраста",
  rd «a26» "2/5" (allOf [yes harmful, no medical]) mustNot "и работников, занятых на тяжелых работах, работах с вредными и (или) опасными условиями труда, за исключением медицинских работников"] }
theorem sound : q.Sound := Question.sound_of_check (by decide +kernel)
end PartTimeJob

/-! Место работы в договоре (ст. 28 п. 1 подп. 3): при дистанционной работе не указывается, кроме комбинированной. -/
namespace Place
abbrev remote := 0
abbrev combined := 1
def q : Question := { about := "указать в трудовом договоре место выполнения работы", measures := ["дистанционная работа", "комбинированная дистанционная работа"], provs := [
  rd «a28» "1/3" (anyOf [no remote, yes combined]) must "Трудовой договор должен содержать: ... место выполнения работы",
  rd «a28» "1/3" (allOf [yes remote, no combined]) mayNot "При дистанционной работе место выполнения работы не указывается, за исключением комбинированной"] }
theorem sound : q.Sound := Question.sound_of_check (by decide +kernel)
end Place

namespace Disabled
abbrev disabled := 0
def q : Question := { about := "включить в договор условия по оборудованию рабочего места", measures := ["работник — лицо с инвалидностью"], provs := [
  rd «a28» "2" (yes disabled) must "Заключаемый с лицом с инвалидностью трудовой договор должен содержать условия по оборудованию рабочего места"] }
theorem sound : q.Sound := Question.sound_of_check (by decide +kernel)
end Disabled

/-! Срок срочного договора и его продления (ст. 30 п. 1 подп. 2, п. 2): не менее года, кроме договоров на время работы,
замещения, сезонной работы, в пределах разрешения иностранцу (подп. 3-6) и у субъектов малого предпринимательства. -/
namespace Term
abbrev months := 0
abbrev special := 1
abbrev small := 2
def q : Question := { about := "заключить или продлить договор на определённый срок months месяцев", measures := ["срок, месяцев", "договор по подп. 3)-6): на время работы, замещения, сезонный, по разрешению иностранцу", "работодатель — субъект малого предпринимательства"], provs := [
  rd «a30» "1/2" (allOf [ge months 12]) may "на определенный срок не менее одного года ... стороны вправе продлить его на неопределенный или определенный срок не менее одного года",
  rd «a30» "1/2" (allOf [lt months 12, no special, no small]) mustNot "на определенный срок не менее одного года, кроме случаев, установленных подпунктами 3), 4), 5) и 6)",
  rd «a30» "1/3" (allOf [lt months 12, yes special]) may "на время выполнения определенной работы; ... замещения ...; сезонной работы; в пределах сроков разрешения",
  rd «a30» "2" (allOf [lt months 12, yes small]) may "Субъекты малого предпринимательства могут заключать трудовые договоры ... на определенный срок без ограничения, предусмотренного подпунктом 2)"] }
theorem sound : q.Sound := Question.sound_of_check (by decide +kernel)
example : q.answers [6, 0, 0] = [mustNot] := by decide +kernel
end Term

/-! Сколько раз можно продлить срочный договор (ст. 30 п. 1 подп. 2 ч. 5, 7; п. 5). -/
namespace Extensions
abbrev done := 0
abbrev pensioner := 1
abbrev foreignAEO := 2
def q : Question := { about := "продлить срочный трудовой договор ещё раз", measures := ["продлений уже было", "достиг пенсионного возраста, высокий профессиональный уровень", "иностранный работник автономной организации образования"], provs := [
  rd «a30» "1/2" (lt done 2) may "стороны вправе продлить его",
  rd «a30» "1/2" (allOf [ge done 2, no pensioner, no foreignAEO]) mustNot "Заключенный на определенный срок трудовой договор может продлеваться не более двух раз",
  rd «a30» "1/2" (allOf [ge done 2, yes foreignAEO]) may "Положения частей пятой и шестой настоящего подпункта не распространяются на иностранных работников автономных организаций образования",
  rd «a30» "5" (yes pensioner) may "трудовой договор может продлеваться ежегодно без ограничения, предусмотренного частью пятой подпункта 2)"] }
theorem sound : q.Sound := Question.sound_of_check (by decide +kernel)
end Extensions

/-! Возраст заключения договора (ст. 31). Ст. 31 п. 1 читается как закрытое разрешение: моложе 16 лет только в случаях п. 2. -/
namespace Age
abbrev age := 0
abbrev school := 1
abbrev pupil := 2
abbrev arts := 3
def q : Question := { about := "заключить трудовой договор с лицом возраста age", measures := ["возраст, лет", "получает основное среднее, общее среднее образование в школе", "учащийся, работа в свободное от учёбы время без вреда здоровью и учёбе", "кино, театр, концерт, цирк, без ущерба здоровью и нравственному развитию"], provs := [
  rd «a31» "1" (ge age 16) may "Заключение трудового договора допускается с гражданами, достигшими шестнадцатилетнего возраста",
  rd «a31» "2/1" (allOf [ge age 15, yes school]) may "гражданами, достигшими пятнадцати лет, в случаях получения ими основного среднего, общего среднего образования",
  rd «a31» "2/2" (allOf [ge age 14, yes pupil]) may "учащимися, достигшими четырнадцатилетнего возраста, для выполнения в свободное от учебы время работы, не причиняющей вреда здоровью",
  rd «a31» "2/3" (allOf [lt age 14, yes arts, yes pupil]) may "с лицами, не достигшими четырнадцатилетнего возраста, в организациях кинематографии, театрах ... с соблюдением условий, определенных подпунктом 2)",
  rd «a31» "1" (allOf [lt age 16, anyOf [lt age 15, no school], anyOf [lt age 14, no pupil], anyOf [ge age 14, no arts, no pupil]]) mustNot "допускается с гражданами, достигшими шестнадцатилетнего возраста (моложе — только в случаях п. 2)"] }
theorem sound : q.Sound := Question.sound_of_check (by decide +kernel)
/-- 14-летний школьник может работать летом, 13-летний — только в театре или кино. -/
example : q.answers [14, 0, 1, 0] = [may] := by decide +kernel
example : q.answers [13, 0, 1, 0] = [mustNot] := by decide +kernel
end Age

namespace Guardian
abbrev age := 0
def q : Question := { about := "договор подписывает и законный представитель", measures := ["возраст, лет"], provs := [
  rd «a31» "3" (lt age 16) must "В случаях, определенных пунктом 2 настоящей статьи, наряду с несовершеннолетним трудовой договор должен подписываться одним из его законных представителей"] }
theorem sound : q.Sound := Question.sound_of_check (by decide +kernel)
end Guardian

namespace Documents
abbrev listed := 0
abbrev otherAct := 1
abbrev partTime := 2
def q : Question := { about := "требовать документ при заключении договора", measures := ["документ есть в ст. 32", "документ предусмотрен иным нормативным правовым актом", "договор о работе по совместительству (справка с основного места)"], provs := [
  rd «a32» "6" (allOf [no listed, no otherAct, no partTime]) mustNot "Работодатель не вправе требовать документы, не предусмотренные настоящей статьей",
  rd «a32» "6" (allOf [no listed, yes otherAct]) may "за исключением случаев, предусмотренных нормативными правовыми актами",
  rd «a32» "1" (yes listed) may "Для заключения трудового договора необходимы следующие документы",
  rd «a32» "4" (yes partTime) may "Для заключения трудового договора о работе по совместительству ... работник представляет справку о характере и условиях труда по основному месту работы"] }
theorem sound : q.Sound := Question.sound_of_check (by decide +kernel)
end Documents

namespace Form
def q : Question := { about := "экземпляров письменного трудового договора", measures := [], provs := [
  rd «a33» "1" .always (.atLeast 2) "заключается в письменной форме не менее чем в двух экземплярах"] }
theorem sound : q.Sound := Question.sound_of_check (by decide +kernel)
end Form

namespace ChangeNotice
def q : Question := { about := "срок рассмотрения уведомления об изменении условий договора, рабочих дней", measures := [], provs := [
  rd «a33» "2" .always (.atMost 5) "рассматривается другой стороной в течение пяти рабочих дней со дня его подачи"] }
theorem sound : q.Sound := Question.sound_of_check (by decide +kernel)
end ChangeNotice

namespace Admission
abbrev signed := 0
def q : Question := { about := "допустить лицо к работе", measures := ["трудовой договор заключён"], provs := [
  rd «a33» "3" (no signed) mustNot "Допуск к работе лица осуществляется только после заключения трудового договора"] }
theorem sound : q.Sound := Question.sound_of_check (by decide +kernel)
end Admission

/-! Испытательный срок (ст. 23 п. 1 подп. 9, ст. 36 п. 2): до трёх месяцев, для руководителей, главных бухгалтеров,
руководителей филиалов и их заместителей до шести. -/
namespace Probation
abbrev months := 0
abbrev manager := 1
def q : Question := { about := "установить испытательный срок months месяцев", measures := ["испытательный срок, месяцев", "руководитель организации, филиала, представительства, главный бухгалтер или их заместитель"], provs := [
  rd «a23» "1/9" (le months 3) may "устанавливать работнику испытательный срок",
  rd «a36» "2" (allOf [gt months 3, no manager]) mustNot "не может превышать три месяца",
  rd «a36» "2" (allOf [gt months 3, le months 6, yes manager]) may "Для руководителей организаций и их заместителей, главных бухгалтеров ... может быть увеличен до шести месяцев",
  rd «a36» "2" (gt months 6) mustNot "может быть увеличен до шести месяцев"] }
theorem sound : q.Sound := Question.sound_of_check (by decide +kernel)
end Probation

namespace ProbationEnd
abbrev expired := 0
abbrev notified := 1
abbrev negative := 2
def q : Question := { about := "работник считается прошедшим испытание (1)", measures := ["срок испытания истёк", "работодатель уведомил о расторжении", "отрицательный результат"], provs := [
  rd «a37» "2" (allOf [yes expired, no notified]) (.value 1) "Если срок испытания истек и работодатель не уведомил о расторжении ..., то работник считается прошедшим испытательный срок"] }
theorem sound : q.Sound := Question.sound_of_check (by decide +kernel)
end ProbationEnd

/-! Перевод и перемещение без согласия работника (ст. 38, 41, 42, 45). Переводом ст. 38 п. 1 называет смену трудовой
функции, изменение условий труда, перевод в обособленное подразделение, перевод в другую местность с работодателем;
перемещение ст. 45 п. 1 согласия не требует. Обособленное подразделение в той же местности при той же должности и оплате
подпадает под оба определения. Буквально (`literal`) правила сталкиваются, но ст. 38 п. 2 сама оговаривает «за исключением
случаев, предусмотренных настоящим Кодексом», и ст. 45 п. 1 — такой случай. Поэтому в `q` перевод в обособленное
подразделение требует согласия, кроме случая ст. 45 п. 1: противоречия в тексте нет.

Запрет перевода при медицинских противопоказаниях (ст. 38 п. 3) касается не согласия, а перевода вообще: он записан
отдельным вопросом `HealthBan`. Ст. 41 и 42 сами ограничивают перевод работой, «не противопоказанной по состоянию
здоровья»; ст. 45 п. 1 об этом молчит. -/
namespace Transfer
abbrev separate := 0
abbrev sameLoc := 1
abbrev samePos := 2
abbrev samePay := 3
abbrev necessity := 4
abbrev months := 5
abbrev downtime := 6
abbrev contra := 7
/-- Случай ст. 45 п. 1: та же местность, та же должность, та же оплата. -/
def c45 : GCond := allOf [yes sameLoc, yes samePos, yes samePay]
def measures : List String := ["в обособленное структурное подразделение", "в той же местности", "в пределах той же должности, специальности, профессии, квалификации", "с сохранением размера и условий оплаты", "производственная необходимость", "месяцев таких переводов в календарном году", "простой", "работа противопоказана по медицинскому заключению"]
def rest : List Prov := [
  rd «a38» "2" (allOf [no samePos, no necessity, no downtime]) mustNot "Перевод ... допускается с согласия работника (изменение трудовой функции, п. 1 подп. 1)",
  rd «a38» "2" (allOf [no samePay, no necessity, no downtime]) mustNot "Перевод ... допускается с согласия работника (изменение условий оплаты, п. 1 подп. 2)",
  rd «a41» "" (allOf [yes necessity, no samePos, le months 3, no contra]) may "в случае производственной необходимости ... переводить работника без его согласия на срок до трех месяцев ... на другую ... не противопоказанную ему по состоянию здоровья работу",
  rd «a41» "" (allOf [yes necessity, no samePos, gt months 3, no downtime]) mustNot "на срок до трех месяцев в течение календарного года",
  rd «a42» "1" (allOf [yes downtime, no samePos, no contra]) may "в случае простоя имеет право переводить работника без его согласия на весь период простоя на другую, не противопоказанную по состоянию здоровья работу",
  rd «a45» "1" c45 may "Не требует согласия работника перемещение его на другое рабочее место либо в другое структурное подразделение в той же местности ... в пределах должности ... и с сохранением размера и условий оплаты"]
/-- Буквальное чтение, без оговорки ст. 38 п. 2. -/
def sep38 : Prov := rd «a38» "2" (allOf [yes separate, no necessity, no downtime]) mustNot "Перевод работника на другую работу допускается с согласия работника (перевод в обособленное структурное подразделение, п. 1 подп. 3)"
def literal : Question := { about := "перевести или переместить работника без его согласия", measures := measures, provs := sep38 :: rest }
theorem literal_inconsistent : ¬ literal.law.toLaw.Consistent := Question.inconsistent_of_check (by decide +kernel)
/-- Без оговорки: перевод в обособленное подразделение в том же городе, та же должность и оплата, без необходимости и простоя. -/
example : literal.answers [1, 1, 1, 1, 0, 0, 0, 0] = [mustNot, may] := by decide +kernel
/-- Чтение с оговоркой ст. 38 п. 2: случай ст. 45 п. 1 исключён из требования согласия. -/
def sep38read : Prov := rd «a38» "2" (allOf [yes separate, no necessity, no downtime, .neg c45]) mustNot "Перевод работника на другую работу допускается с согласия работника ..., за исключением случаев, предусмотренных настоящим Кодексом (здесь: ст. 45 п. 1)"
def q : Question := { about := "перевести или переместить работника без его согласия", measures := measures, provs := sep38read :: rest }
theorem sound : q.Sound := Question.sound_of_check (by decide +kernel)
example : q.answers [1, 1, 1, 1, 0, 0, 0, 0] = [may] := by decide +kernel
end Transfer

namespace HealthBan
abbrev contra := 0
def q : Question := { about := "перевести работника на другую работу", measures := ["противопоказания по состоянию здоровья, подтверждённые медицинским заключением"], provs := [
  rd «a38» "3" (yes contra) mustNot "Не допускается перевод работника на другую работу при противопоказаниях для работника по состоянию здоровья"] }
theorem sound : q.Sound := Question.sound_of_check (by decide +kernel)
end HealthBan

namespace Relocation
def q : Question := { about := "срок уведомления о переезде работодателя в другую местность, месяцев", measures := [], provs := [
  rd «a39» "1" .always (.atLeast 1) "уведомить работника о предстоящем переезде работодателя в другую местность не позднее чем за один месяц"] }
theorem sound : q.Sound := Question.sound_of_check (by decide +kernel)
end Relocation

/-! Прикомандирование (ст. 40). -/
namespace Secondment
abbrev consent := 0
abbrev related := 1
abbrev badPurpose := 2
abbrev over10 := 3
abbrev approved := 4
def q : Question := { about := "прикомандировать работника", measures := ["письменное согласие сторон договора", "принимающая сторона связана с работодателем по ст. 40 п. 1", "цель: замена отказавшихся работников, простой, банкротство, неполное время у принимающей стороны", "одновременно более 10% среднесписочной численности принимающей стороны", "согласовано с представителями работников принимающей стороны"], provs := [
  rd «a40» "4" (no consent) mustNot "Прикомандирование допускается только с письменного согласия сторон трудового договора",
  rd «a40» "1" (no related) mustNot "допускается прикомандирование работников в следующие принимающие стороны",
  rd «a40» "8" (yes badPurpose) mustNot "Прикомандирование не допускается в целях: замены работников ..., простоя ..., банкротства ...",
  rd «a40» "2" (allOf [yes over10, no approved]) mustNot "более десяти процентов ... необходимо согласование прикомандирования с представителями работников принимающей стороны",
  rd «a40» "1" (allOf [yes consent, yes related, no badPurpose, anyOf [no over10, yes approved]]) may "В целях обеспечения выполнения определенных задач допускается прикомандирование"] }
theorem sound : q.Sound := Question.sound_of_check (by decide +kernel)
end Secondment

namespace SecondmentBreach
def q : Question := { about := "срок уведомления работодателя о нарушении дисциплины прикомандированным, рабочих дней", measures := [], provs := [
  rd «a40» "6" .always (.atMost 3) "в течение трех рабочих дней со дня обнаружения данного факта уведомляет работодателя"] }
theorem sound : q.Sound := Question.sound_of_check (by decide +kernel)
end SecondmentBreach

/-! Оплата при временном переводе: не ниже прежнего среднего заработка (1) или только по выполняемой работе (0). -/
namespace TransferPay
abbrev necessity := 0
abbrev downtime := 1
abbrev pregnant := 2
def q : Question := { about := "при временном переводе сохраняется не ниже среднего заработка по прежней работе (1) или оплата только по выполняемой работе (0)", measures := ["перевод по производственной необходимости", "перевод при простое", "перевод беременной по ст. 44"], provs := [
  rd «a41» "" (allOf [yes necessity, no downtime]) (.value 1) "с оплатой труда по выполняемой работе, но не ниже средней заработной платы по прежней работе",
  rd «a42» "2" (allOf [yes downtime, no pregnant]) (.value 0) "При временном переводе на другую работу в случае простоя оплата труда работнику производится по выполняемой работе",
  rd «a44» "" (yes pregnant) (.value 1) "с оплатой по выполняемой работе, но не ниже средней заработной платы по прежней работе"] }
theorem sound : q.Sound := Question.sound_of_check (by decide +kernel)
end TransferPay

namespace HealthTransfer
abbrev injured := 0
abbrev conclusion := 1
def q : Question := { about := "работодатель временно переводит работника на непротивопоказанную работу или освобождает от работы", measures := ["повреждение здоровья, производственное или нет", "медицинское заключение"], provs := [
  rd «a43» "1" (allOf [yes injured, yes conclusion]) must "на основании медицинского заключения работодатель обязан ... временно перевести ... либо освободить его от работы"] }
theorem sound : q.Sound := Question.sound_of_check (by decide +kernel)
end HealthTransfer

/-! Беременные (ст. 44). -/
namespace Pregnant
abbrev conclusion := 0
abbrev rotation := 1
abbrev weeks := 2
def q : Question := { about := "работодатель переводит беременную на другую работу", measures := ["медицинское заключение о вредных факторах", "работает вахтовым методом", "срок беременности, недель"], provs := [
  rd «a44» "" (yes conclusion) must "на основе медицинского заключения обязан перевести беременную женщину на другую работу, исключающую воздействие вредных ... факторов",
  rd «a44» "" (allOf [yes rotation, ge weeks 12]) must "обязан временно перевести беременную женщину, работающую вахтовым методом, ... сроком двенадцать и более недель на пятидневную или шестидневную рабочую неделю"] }
theorem sound : q.Sound := Question.sound_of_check (by decide +kernel)
end Pregnant

namespace PregnantPay
abbrev refused := 0
def q : Question := { about := "оплата беременной, освобождённой от противопоказанной работы: средняя (1) или без сохранения (0)", measures := ["отказалась от предложенного перевода"], provs := [
  rd «a44» "" (no refused) (.value 1) "До предоставления беременной женщине другой работы она подлежит освобождению ... с сохранением средней заработной платы",
  rd «a44» "" (yes refused) (.value 0) "В случае отказа ... освобождению от выполнения противопоказанной работы без сохранения заработной платы"] }
theorem sound : q.Sound := Question.sound_of_check (by decide +kernel)
end PregnantPay

namespace ConditionsChange
def q : Question := { about := "срок письменного уведомления об изменении условий труда, календарных дней", measures := [], provs := [
  rd «a46» "2" .always (.atLeast 15) "уведомить работника об изменении условий труда ... не позднее чем за пятнадцать календарных дней"] }
theorem sound : q.Sound := Question.sound_of_check (by decide +kernel)
end ConditionsChange

/-! Отстранение от работы (ст. 48). -/
namespace Suspension
abbrev authority := 0
abbrev drunk := 1
abbrev exam := 2
abbrev ppe := 3
abbrev medical := 4
abbrev license := 5
abbrev grave := 6
abbrev property := 7
def q : Question := { about := "отстранить работника от работы", measures := ["акт уполномоченного органа в случаях закона", "опьянение на работе", "не сдал экзамен по безопасности", "не использует средства защиты", "не прошёл обязательный медосмотр", "лишён права управления или иного разрешения", "действия повлекли или могли повлечь тяжкие последствия", "не обеспечил сохранность имущества при полной материальной ответственности"], provs := [
  rd «a48» "1" (yes authority) must "обязаны отстранить ... на основании актов соответствующих уполномоченных государственных органов",
  rd «a48» "2/1" (yes drunk) must "находящегося на работе в состоянии алкогольного, наркотического, токсикоманического опьянения",
  rd «a48» "2/2" (yes exam) must "не сдавшего экзамены по проверке знаний по вопросам безопасности и охраны труда",
  rd «a48» "2/3" (yes ppe) must "не использующего средства индивидуальной и (или) коллективной защиты",
  rd «a48» "2/4" (yes medical) must "не прошедшего медицинский осмотр ..., если они являются обязательными",
  rd «a48» "2/5" (yes license) must "в случае лишения права ... на управление транспортным средством или других разрешений",
  rd «a48» "2/6" (yes grave) must "если его действия или бездействие повлекли или могли повлечь за собой тяжкие последствия",
  rd «a48» "3" (yes property) may "имеет право отстранить от работы работника ..., не обеспечившего сохранность имущества"] }
theorem sound : q.Sound := Question.sound_of_check (by decide +kernel)
end Suspension

namespace SuspensionPay
abbrev unlawful := 0
def q : Question := { about := "заработная плата за период отстранения сохраняется (1) или нет (0)", measures := ["отстранение незаконно"], provs := [
  rd «a48» "4" (no unlawful) (.value 0) "На период отстранения от работы ... не сохраняется заработная плата",
  rd «a48» "6" (yes unlawful) (.value 1) "сохраняются ... в случае их незаконного отстранения"] }
theorem sound : q.Sound := Question.sound_of_check (by decide +kernel)
end SuspensionPay

def questions : List Question := [Equality.q, RefusalReason.q, FormerOfficial.q, Corruption.q, Immigrants.q, Disguised.q,
  CivilContract.q, MinorsRecord.q, RecordCertificate.q, PartTimeJob.q, Place.q, Disabled.q, Term.q, Extensions.q, Age.q, Guardian.q, Documents.q,
  Form.q, ChangeNotice.q, Admission.q, Probation.q, ProbationEnd.q, Transfer.q, HealthBan.q, Relocation.q, Secondment.q,
  SecondmentBreach.q, TransferPay.q, HealthTransfer.q, Pregnant.q, PregnantPay.q, ConditionsChange.q, Suspension.q, SuspensionPay.q]


def skipped : List (String × String) := [
  ("24", "предмет договора: определение"), ("29", "договор о неконкуренции по соглашению сторон, без условий"),
  ("35", "перечень документов о трудовой деятельности"),
  ("47", "отношения продолжаются при реорганизации: декларация")]

end KzLaw.Labour.Ch04a
end
