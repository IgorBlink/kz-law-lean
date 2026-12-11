import KzLaw.Labour.Basic
import KzLaw.Acts.K1500000414

/-! # Глава 4. Трудовой договор, часть 2: продление и прекращение (статьи 30, 49-62) -/

noncomputable section
namespace KzLaw.Labour.Ch04b
open Logic KzLaw.Labour KzLaw.Acts.K1500000414

/-! ## Продление срочного договора: ст. 30 и ст. 51 п. 2

Ст. 30 п. 1 подп. 2 разрешает продлевать срочный договор на срок не менее года и не более двух раз. Ст. 51 п. 2 обязывает
продлить договор беременной (12 недель и более) и работнику с ребёнком до трёх лет, пожелавшему уйти в отпуск по уходу,
по день окончания этого отпуска. Ст. 30 ссылается на ст. 51 п. 2 только в части автоматического продления (ч. 3), а не
в частях о сроке и числе продлений. Буквально нормы сталкиваются дважды: третье продление и продление короче года.
Ст. 51 п. 2 говорит о части тех, о ком ст. 30, поэтому столкновение снимает частное правило; текст этого порядка не
задаёт, он добавлен чтением (теорема `resolved`). -/
namespace Extend
abbrev done := 0
abbrev short := 1
abbrev pregnant := 2
abbrev child := 3
abbrev yearLong := 4
abbrev special := 5
abbrev pensioner := 6
abbrev small := 7
/-- Круг лиц ст. 51 п. 2: беременная или родитель ребёнка до трёх лет, договор на год и более, не замещение и не сезон. -/
def c51 : GCond := allOf [anyOf [yes pregnant, yes child], yes yearLong, no special]
def q : Question := { about := "продлить срочный трудовой договор по истечении срока", measures := ["продлений уже было", "продление короче одного года", "беременная со справкой о сроке 12 недель и более", "ребёнок до трёх лет, заявление о продлении для отпуска по уходу", "договор заключён на срок не менее одного года", "договор на время замещения или сезонной работы", "пенсионный возраст, высокий уровень, ежегодное продление", "субъект малого предпринимательства"], provs := [
  rd «a30» "1/2" (allOf [lt done 2, no short]) may "При истечении срока трудового договора стороны вправе продлить его на неопределенный или определенный срок не менее одного года",
  rd «a30» "1/2" (allOf [yes short, no special, no small]) mustNot "продлить его ... на определенный срок не менее одного года",
  rd «a30» "1/2" (allOf [ge done 2, no pensioner]) mustNot "Заключенный на определенный срок трудовой договор может продлеваться не более двух раз",
  rd «a30» "5" (allOf [yes pensioner, no short]) may "может продлеваться ежегодно без ограничения, предусмотренного частью пятой подпункта 2)",
  rd «a51» "2" c51 must "работодатель обязан продлить срок трудового договора по день окончания отпуска по уходу за ребенком"] }
/-- Поиск находит столкновения ст. 51 п. 2 со ст. 30. -/
theorem inconsistent : ¬ q.law.toLaw.Consistent := Question.inconsistent_of_check (by decide +kernel)
/-- Третье продление: договор на два года уже продлевали дважды, работница беременна (16 недель). -/
example : q.answers [2, 0, 1, 0, 1, 0, 0, 0] = [mustNot, must] := by decide +kernel
/-- Продление короче года: ребёнку 2 года 6 месяцев, отпуск по уходу кончится через полгода. -/
example : q.answers [0, 1, 0, 1, 1, 0, 0, 0] = [mustNot, must] := by decide +kernel
/-- Ст. 51 п. 2 — частное правило для своего круга лиц. Если по этому чтению снять для него пределы ст. 30 (правила 1 и 2),
столкновений не остаётся: другого противоречия в вопросе нет. -/
theorem resolved : ((q.except 1 c51).except 2 c51).Sound := Question.sound_of_check (by decide +kernel)
end Extend

/-! Автоматическое продление (ст. 30 п. 1 подп. 2 ч. 3, 6): без уведомления в последний рабочий день договор продлён на тот
же срок; после двух продлений при продолжении отношений договор бессрочный. Части одного подпункта читаются вместе. -/
namespace AutoExtend
abbrev done := 0
abbrev notified := 1
abbrev art51 := 2
def q : Question := { about := "договор после истечения срока без уведомления: продлён на тот же срок (1) или бессрочный (2)", measures := ["продлений уже было", "сторона уведомила о прекращении", "случай ст. 51 п. 2"], provs := [
  rd «a30» "1/2" (allOf [no notified, no art51, lt done 2]) (.value 1) "если ни одна из сторон ... не уведомила о прекращении трудовых отношений, он считается продленным на тот же срок",
  rd «a30» "1/2" (allOf [no notified, ge done 2]) (.value 2) "При продолжении трудовых отношений трудовой договор считается заключенным на неопределенный срок"] }
theorem sound : q.Sound := Question.sound_of_check (by decide +kernel)
end AutoExtend

namespace AgreementAnswer
def q : Question := { about := "срок ответа на уведомление о расторжении по соглашению сторон, рабочих дней", measures := [], provs := [
  rd «a50» "2" .always (.atMost 3) "обязана в течение трех рабочих дней в письменной форме сообщить другой стороне о принятом решении"] }
theorem sound : q.Sound := Question.sound_of_check (by decide +kernel)
end AgreementAnswer

/-! ## Расторжение по инициативе работодателя -/

/-! Сокращение численности или штата (ст. 52 п. 1 подп. 2, ст. 53 п. 1, ст. 54). -/
namespace Reduction
abbrev protected_ := 0
abbrev preRetire := 1
abbrev commission := 2
abbrev sickOrLeave := 3
abbrev notice := 4
abbrev consent := 5
def q : Question := { about := "расторгнуть договор при сокращении численности или штата", measures := ["беременная, мать ребёнка до трёх лет, одинокий родитель ребёнка до 14 (с инвалидностью до 18)", "до пенсионного возраста меньше двух лет", "положительное решение паритетной комиссии", "временная нетрудоспособность или отпуск", "уведомление не менее чем за месяц", "письменное согласие работника на досрочное расторжение"], provs := [
  rd «a52» "1/2" (allOf [no protected_, anyOf [no preRetire, yes commission], no sickOrLeave, anyOf [yes notice, yes consent]]) may "может быть расторгнут в случаях: ... сокращения численности или штата работников",
  rd «a54» "2" (yes protected_) mustNot "по основаниям, предусмотренным подпунктами 2) и 3) пункта 1 статьи 52 ..., не допускается с беременными женщинами ...",
  rd «a53» "1" (allOf [yes preRetire, no commission]) mustNot "Не допускается расторжение ... которым осталось менее двух лет, по основаниям ... 2) и 4) ... без наличия положительного решения комиссии",
  rd «a54» "1" (yes sickOrLeave) mustNot "Не допускается расторжение ... в период временной нетрудоспособности и пребывания работника в отпуске",
  rd «a53» "1" (allOf [no notice, no consent]) mustNot "обязан уведомить работника ... не менее чем за один месяц ... С письменного согласия работника ... до истечения срока уведомления"] }
theorem sound : q.Sound := Question.sound_of_check (by decide +kernel)
end Reduction

/-! Снижение объёма производства (ст. 52 п. 1 подп. 3, ст. 53 п. 2, ст. 54). -/
namespace Decline
abbrev protected_ := 0
abbrev sickOrLeave := 1
abbrev closure := 2
abbrev noTransfer := 3
abbrev reps := 4
abbrev notice := 5
abbrev pay := 6
def q : Question := { about := "расторгнуть договор при снижении объёма производства", measures := ["беременная, мать ребёнка до трёх лет, одинокий родитель", "временная нетрудоспособность или отпуск", "закрытие структурного подразделения", "нет возможности перевода", "представители работников уведомлены не менее чем за месяц", "работник уведомлён за 15 рабочих дней", "по соглашению уведомление заменено выплатой"], provs := [
  rd «a53» "2" (allOf [no protected_, no sickOrLeave, yes closure, yes noTransfer, yes reps, anyOf [yes notice, yes pay]]) may "Расторжение трудового договора по данному основанию возможно при одновременном соблюдении следующих условий",
  rd «a53» "2" (anyOf [no closure, no noTransfer, no reps]) mustNot "возможно при одновременном соблюдении следующих условий: закрытие ..., отсутствие возможности перевода ..., уведомление ... представителей",
  rd «a53» "2" (allOf [no notice, no pay]) mustNot "обязан уведомить работников ... за пятнадцать рабочих дней ... По соглашению сторон срок уведомления может быть заменен выплатой",
  rd «a54» "2" (yes protected_) mustNot "по основаниям ... 2) и 3) ... не допускается с беременными женщинами",
  rd «a54» "1" (yes sickOrLeave) mustNot "в период временной нетрудоспособности и пребывания работника в отпуске"] }
theorem sound : q.Sound := Question.sound_of_check (by decide +kernel)
end Decline

/-! Расторжение на время болезни или отпуска (ст. 54 п. 1) и по основанию подп. 20 — неявка более двух месяцев из-за
временной нетрудоспособности (ст. 52 п. 1 подп. 20, ст. 53 п. 8). -/
namespace Sick
abbrev sickOrLeave := 0
abbrev ground20 := 1
abbrev listed := 2
abbrev longAbsent := 3
abbrev maternity := 4
abbrev longerList := 5
abbrev injury := 6
abbrev sickList := 7
def q : Question := { about := "расторгнуть договор по инициативе работодателя во время болезни или отпуска", measures := ["временная нетрудоспособность или отпуск", "основание подп. 20) ст. 52 п. 1", "основание подп. 1), 18), 23) п. 1 или п. 1-1 ст. 52", "неявка более двух месяцев подряд из-за нетрудоспособности", "отпуск по беременности и родам", "болезнь из перечня с более длительным сроком", "производственная травма или профзаболевание", "работник предъявил лист нетрудоспособности"], provs := [
  rd «a54» "1" (allOf [yes sickOrLeave, no ground20, no listed]) mustNot "Не допускается расторжение ... в период временной нетрудоспособности и пребывания работника в отпуске, за исключением случаев ... 1), 18), 20) и 23) пункта 1, пунктом 1-1",
  rd «a52» "1/20" (allOf [yes ground20, yes longAbsent, no maternity, no longerList, no injury, yes sickList]) may "неявки работника на работу более двух месяцев подряд вследствие временной нетрудоспособности, за исключением ...",
  rd «a52» "1" (allOf [yes ground20, yes injury]) mustNot "За работником, утратившим трудоспособность в связи с производственной травмой ..., место работы (должность) сохраняется",
  rd «a53» "8" (allOf [yes ground20, no sickList]) mustNot "допускается после предъявления работником листа о временной нетрудоспособности"] }
theorem sound : q.Sound := Question.sound_of_check (by decide +kernel)
end Sick

/-! Отсутствие более месяца по неизвестным причинам (ст. 52 п. 1 подп. 25, ст. 53 п. 10). -/
namespace Unknown
abbrev absent := 0
abbrev days := 1
abbrev info := 2
def q : Question := { about := "расторгнуть договор из-за отсутствия более месяца по неизвестным причинам", measures := ["отсутствует более одного месяца по неизвестным причинам", "календарных дней с отправки акта об отсутствии заказным письмом", "работник сообщил причины"], provs := [
  rd «a53» "10" (allOf [yes absent, ge days 10, no info]) may "допускается при непредоставлении работником информации о причинах отсутствия в течение десяти календарных дней",
  rd «a53» "10" (anyOf [lt days 10, yes info]) mustNot "допускается при непредоставлении ... в течение десяти календарных дней со дня направления ... акта"] }
theorem sound : q.Sound := Question.sound_of_check (by decide +kernel)
end Unknown

namespace Truancy
abbrev hours := 0
abbrev good := 1
def q : Question := { about := "расторгнуть договор за отсутствие на работе", measures := ["часов отсутствия подряд за рабочий день", "уважительная причина"], provs := [
  rd «a52» "1/8" (allOf [ge hours 3, no good]) may "отсутствия работника на работе без уважительной причины в течение трех и более часов подряд за один рабочий день"] }
theorem sound : q.Sound := Question.sound_of_check (by decide +kernel)
end Truancy

namespace Pension
abbrev reached := 0
abbrev notice := 1
def q : Question := { about := "расторгнуть договор в связи с достижением пенсионного возраста", measures := ["достиг пенсионного возраста", "уведомлён после достижения не менее чем за месяц"], provs := [
  rd «a53» "9" (allOf [yes reached, yes notice]) may "допускается по достижении работником пенсионного возраста ... с уведомлением ... не менее чем за один месяц",
  rd «a53» "9" (anyOf [no reached, no notice]) mustNot "допускается по достижении работником пенсионного возраста ... с уведомлением"] }
theorem sound : q.Sound := Question.sound_of_check (by decide +kernel)
end Pension

/-! Основания, требующие документа (ст. 53 п. 3-7-2): номер подпункта ст. 52 п. 1 как категория. -/
namespace Proof
abbrev ground := 0
abbrev doc := 1
def q : Question := { about := "расторгнуть договор по основанию ст. 52 п. 1 подп. ground", measures := ["номер подпункта ст. 52 п. 1", "есть требуемый документ: решение комиссии, медзаключение, акт"], provs := [
  rd «a53» "3" (allOf [eq ground 4, no doc]) mustNot "по основанию ... 4) ... должно основываться на решении аттестационной комиссии",
  rd «a53» "4" (allOf [eq ground 5, no doc]) mustNot "по основанию ... 5) ... должно основываться на решении экзаменационной комиссии",
  rd «a53» "5" (allOf [eq ground 6, no doc]) mustNot "по основанию ... 6) ... должно быть подтверждено медицинским заключением",
  rd «a53» "7" (allOf [eq ground 9, no doc]) mustNot "по основанию ... 9) ... должно быть подтверждено медицинским заключением",
  rd «a53» "7-1" (allOf [eq ground 10, no doc]) mustNot "по основанию ... 10) ... должно быть подтверждено актом об отказе",
  rd «a53» "7-2" (allOf [eq ground 13, no doc]) mustNot "по основанию ... 13) ... должно подтверждаться актом внутреннего расследования",
  rd «a52» "1/4" (allOf [eq ground 4, yes doc]) may "несоответствия работника занимаемой должности ... подтвержденной результатами аттестации",
  rd «a52» "1/5" (allOf [eq ground 5, yes doc]) may "повторного непрохождения проверки знаний по вопросам безопасности",
  rd «a52» "1/6" (allOf [eq ground 6, yes doc]) may "несоответствия ... вследствие состояния здоровья",
  rd «a52» "1/9" (allOf [eq ground 9, yes doc]) may "нахождения работника на работе в состоянии ... опьянения",
  rd «a52» "1/10" (allOf [eq ground 10, yes doc]) may "отказа от прохождения медицинского освидетельствования",
  rd «a52» "1/13" (allOf [eq ground 13, yes doc]) may "совершения виновных действий ... работника, обслуживающего денежные или товарные ценности"] }
theorem sound : q.Sound := Question.sound_of_check (by decide +kernel)
end Proof

namespace Mandatory
abbrev foreign := 0
abbrev corrupt := 1
def q : Question := { about := "работодатель расторгает договор (ст. 52 п. 1-1)", measures := ["руководитель или член органа квазигоссектора имеет иностранное гражданство", "работник на должности ст. 26 п. 2 подп. 2 совершил коррупционное правонарушение"], provs := [
  rd «a52» "1-1/1" (yes foreign) must "подлежит расторжению в случаях: наличия гражданства иностранного государства у руководителя ...",
  rd «a52» "1-1/2" (yes corrupt) must "совершения работником, занимающим должность ... коррупционного преступления или административного коррупционного правонарушения"] }
theorem sound : q.Sound := Question.sound_of_check (by decide +kernel)
end Mandatory

namespace SecondJob
abbrev main := 0
def q : Question := { about := "расторгнуть договор о работе по совместительству", measures := ["принят работник, для которого эта работа основная"], provs := [
  rd «a52» "2" (yes main) may "может быть расторгнут ... в случае заключения трудового договора с работником, для которого эта работа будет являться основной"] }
theorem sound : q.Sound := Question.sound_of_check (by decide +kernel)
end SecondJob

/-! ## Расторжение по инициативе работника (ст. 56) -/
namespace Resign
abbrev month := 0
abbrev consent := 1
abbrev breach := 2
abbrev three := 3
def q : Question := { about := "работник расторгает договор по своей инициативе", measures := ["уведомил не менее чем за месяц", "письменное согласие работодателя на досрочное расторжение", "неисполнение условий договора продолжается 7 рабочих дней после уведомления работника", "уведомил не позднее чем за три рабочих дня"], provs := [
  rd «a56» "1" (yes month) may "Работник вправе ... расторгнуть трудовой договор, уведомив об этом работодателя не менее чем за один месяц",
  rd «a56» "2" (yes consent) may "может быть расторгнут до истечения срока уведомления ... с письменного согласия работодателя",
  rd «a56» "3" (allOf [yes breach, yes three]) may "Если по истечении семи рабочих дней ... неисполнение ... продолжается, работник вправе расторгнуть ..., уведомив ... не позднее чем за три рабочих дня",
  rd «a56» "1" (allOf [no month, no consent, anyOf [no breach, no three]]) mustNot "уведомив ... не менее чем за один месяц, за исключением случаев, предусмотренных пунктом 3"] }
theorem sound : q.Sound := Question.sound_of_check (by decide +kernel)
end Resign

namespace Withdraw
abbrev within := 0
def q : Question := { about := "работник отзывает уведомление о расторжении", measures := ["срок уведомления не истёк"], provs := [
  rd «a56» "4" (yes within) may "В течение срока уведомления ... уведомление может быть отозвано работником"] }
theorem sound : q.Sound := Question.sound_of_check (by decide +kernel)
end Withdraw

/-! ## Прекращение помимо воли сторон, при отказе работника, при избрании, при нарушении условий заключения -/
namespace Circumstances
abbrev any := 0
def q : Question := { about := "договор прекращается по обстоятельствам, не зависящим от воли сторон", measures := ["наступило обстоятельство ст. 57 п. 1"], provs := [
  rd «a57» "1" (yes any) must "Трудовой договор подлежит прекращению по следующим обстоятельствам, не зависящим от воли сторон"] }
theorem sound : q.Sound := Question.sound_of_check (by decide +kernel)
end Circumstances

namespace Service
def q : Question := { about := "за сколько рабочих дней до поступления на воинскую службу работник предъявляет документ", measures := [], provs := [
  rd «a57» "1/6" .always (.atLeast 3) "со дня предъявления работником соответствующего документа не позднее чем за три рабочих дня"] }
theorem sound : q.Sound := Question.sound_of_check (by decide +kernel)
end Service

/-! Отказ от перевода в другую местность (ст. 39 п. 2), от продолжения работы при изменении условий (ст. 46 п. 3), от
временного перевода по здоровью (ст. 43 п. 2): договор прекращается по ст. 58, кроме времени болезни и отпуска. -/
namespace Refusal
abbrev refused := 0
abbrev written := 1
abbrev sickOrLeave := 2
def q : Question := { about := "прекратить договор при отказе работника от продолжения отношений", measures := ["отказ по ст. 58 п. 1 (от переезда, изменённых условий, перевода по здоровью)", "письменный отказ или акт об отказе его дать", "временная нетрудоспособность (в том числе по беременности и родам) или отпуск"], provs := [
  rd «a39» "2" (allOf [yes refused, yes written, no sickOrLeave]) must "трудовой договор с работником прекращается по основанию ... подпунктом 1) пункта 1 статьи 58",
  rd «a46» "3" (allOf [yes refused, yes written, no sickOrLeave]) must "трудовой договор с работником прекращается по основанию ... подпунктом 2) пункта 1 статьи 58",
  rd «a43» "2" (allOf [yes refused, yes written, no sickOrLeave]) must "трудовой договор с работником прекращается по основанию ... подпунктом 3) пункта 1 статьи 58",
  rd «a58» "1" (allOf [yes refused, yes written, no sickOrLeave]) must "Трудовой договор с работником подлежит прекращению при отказе работника",
  rd «a58» "2" (allOf [yes refused, no written]) mustNot "Прекращение трудового договора допускается при письменном отказе работника ... либо при наличии акта",
  rd «a58» "3" (allOf [yes refused, yes sickOrLeave]) mustNot "Не допускается прекращение ... в период временной нетрудоспособности работника (в том числе по беременности и родам) и отпуска"] }
theorem sound : q.Sound := Question.sound_of_check (by decide +kernel)
end Refusal

namespace Elected
abbrev ban := 0
def q : Question := { about := "договор расторгается при переходе на выборную или назначаемую должность", measures := ["закон запрещает такому лицу иные оплачиваемые должности"], provs := [
  rd «a59» "" (yes ban) must "расторгается ..., если законами ... установлен запрет на занятие иных оплачиваемых должностей"] }
theorem sound : q.Sound := Question.sound_of_check (by decide +kernel)
end Elected

namespace Violation
abbrev any := 0
def q : Question := { about := "договор прекращается вследствие нарушения условий заключения", measures := ["нарушение по ст. 60, исключающее продолжение отношений"], provs := [
  rd «a60» "" (yes any) must "Трудовой договор подлежит прекращению вследствие нарушения условий заключения"] }
theorem sound : q.Sound := Question.sound_of_check (by decide +kernel)
end Violation

namespace Transfer55
abbrev related := 0
abbrev papers := 1
def q : Question := { about := "договор прекращается в связи с переводом в другое юридическое лицо", measures := ["связь более 50% акций по ст. 55 п. 1", "заявление работника и согласие другого лица"], provs := [
  rd «a55» "1" (allOf [yes related, yes papers]) must "прекращается в связи с его переводом в другое юридическое лицо",
  rd «a55» "2" (allOf [yes related, no papers]) mustNot "Основаниями ... являются письменное заявление работника и письменное подтверждение о согласии приема"] }
theorem sound : q.Sound := Question.sound_of_check (by decide +kernel)
end Transfer55

namespace ActCopy
def q : Question := { about := "срок вручения или отправки копии акта о прекращении договора, рабочих дней", measures := [], provs := [
  rd «a61» "3" .always (.atMost 3) "в течение трех рабочих дней со дня издания акта работодателя"] }
theorem sound : q.Sound := Question.sound_of_check (by decide +kernel)
end ActCopy

namespace Certificate
def q : Question := { about := "срок выдачи справки о работе по требованию работника, рабочих дней", measures := [], provs := [
  rd «a62» "2" .always (.atMost 5) "обязан в течение пяти рабочих дней с момента обращения выдать справку"] }
theorem sound : q.Sound := Question.sound_of_check (by decide +kernel)
end Certificate

def questions : List Question := [Extend.q, AutoExtend.q, AgreementAnswer.q, Reduction.q, Decline.q, Sick.q, Unknown.q,
  Truancy.q, Pension.q, Proof.q, Mandatory.q, SecondJob.q, Resign.q, Withdraw.q, Circumstances.q, Service.q, Refusal.q,
  Elected.q, Violation.q, Transfer55.q, ActCopy.q, Certificate.q]

/-- Столкновения, которые снимает частное правило (lex specialis) по чтению: текст сам их не упорядочивает. -/
def specials : List Question := [Extend.q]

def skipped : List (String × String) := [("49", "перечень оснований прекращения: отсылки к ст. 50-60")]

end KzLaw.Labour.Ch04b
end
