import KzLaw.Labour.Basic
import KzLaw.Acts.K1500000414

/-! # Правила разных глав, которые встречаются в одном случае

Особые главы Кодекса (сезонные работы, вахта, дистанционная работа, домашние работники, руководители) пишут свои правила
рядом с общими и почти никогда не говорят, какое из них уступает. Здесь каждый такой случай записан одним вопросом, где
стоят правила обеих глав в их буквальном виде. Найдено три вида:

* `faulty` — противоречие, которое не снимает и частное правило: круг лиц одного правила не входит в круг лиц другого.
* `specials` — противоречие, которое снимает частное правило (lex specialis): особое правило говорит о части тех, о ком
  общее. Теорема `resolved` доказывает, что если общее правило для этого круга лиц снять, вопрос становится согласованным.
  Только для дистанционной работы порядок задаёт сам текст (ст. 138 п. 9); в остальных случаях исключение добавлено
  чтением, и оно названо.
* `dead` — частное правило, которое при буквальном чтении никогда не меняет ответа: общее правило покрывает тот же случай
  и требует строже. Противоречия нет, но частное правило без lex specialis ничего не делает.
-/

noncomputable section
namespace KzLaw.Labour.Cross
open Logic KzLaw.Labour KzLaw.Acts.K1500000414

/-! ## Противоречия, которые частное правило не снимает -/

/-! Сезонный работник в отпуске или на больничном, работы приостановлены больше чем на две недели. Ст. 54 п. 1 запрещает
увольнять в отпуске и на больничном и перечисляет исключения (подп. 1, 18, 20, 23 ст. 52 п. 1 и ст. 52 п. 1-1), но основания ст. 134 п. 4 («помимо оснований, предусмотренных статьей 52»)
в них нет. Круги лиц пересекаются, ни один не входит в другой: сезонные работники против всех, кто в отпуске. -/
namespace SeasonStoppage
abbrev seasonal := 0
abbrev stopDays := 1
abbrev sickOrLeave := 2
abbrev excepted := 3
def q : Question := { about := "расторгнуть договор по инициативе работодателя", measures := ["сезонные работы", "дней приостановки работ по производственным причинам", "временная нетрудоспособность или отпуск", "основание из исключений ст. 54 п. 1: ст. 52 п. 1 подп. 1, 18, 20, 23 или п. 1-1"], provs := [
  rd «a54» "1" (allOf [yes sickOrLeave, no excepted]) mustNot "Не допускается расторжение ... в период временной нетрудоспособности и пребывания работника в отпуске, за исключением случаев ... 1), 18), 20) и 23)",
  rd «a134» "4/1" (allOf [yes seasonal, gt stopDays 14]) may "может быть расторгнут по инициативе работодателя в случаях: приостановки работ ... на срок более двух недель"] }
theorem inconsistent : ¬ q.law.toLaw.Consistent := Question.inconsistent_of_check (by decide +kernel)
/-- Сезонный работник в ежегодном отпуске, работы стоят 15 дней. -/
example : q.answers [1, 15, 1, 0] = [mustNot, may] := by decide +kernel
/-- Круги лиц не вложены: каждое правило применяется там, где другое молчит. -/
example : q.answers [1, 15, 0, 0] = [may] ∧ q.answers [0, 0, 1, 0] = [mustNot] := by decide +kernel
end SeasonStoppage

/-! Беременная на вахте. Ст. 135 п. 3 допускает к вахте беременных до 12 недель (и без справки), ст. 135 п. 5 требует
при вахте суммированного учёта, ст. 75 п. 7 запрещает его беременным при смене дольше 8 часов. Правило ст. 135 п. 5
записано только для законной вахты (без несовершеннолетних, беременных с 12 недель со справкой, инвалидов I группы):
для них столкновений нет. Остаётся беременная до 12 недель со сменой дольше 8 часов. -/
namespace RotationPregnant
abbrev rotation := 0
abbrev age := 1
abbrev weeks := 2
abbrev certificate := 3
abbrev group1 := 4
abbrev over8 := 5
abbrev contraindicated := 6
def q : Question := { about := "применить суммированный учёт рабочего времени", measures := ["работа вахтовым методом", "возраст, лет", "недель беременности (0 — нет)", "справка о беременности", "инвалидность первой группы", "смена дольше 8 часов", "работа противопоказана по медицинскому заключению"], provs := [
  rd «a135» "5" (allOf [yes rotation, ge age 18, anyOf [lt weeks 12, no certificate], no group1, no contraindicated]) must "При вахтовом методе работы устанавливается суммированный учет рабочего времени",
  rd «a75» "6" (lt age 18) mustNot "Привлечение работников, не достигших возраста восемнадцати лет, к работе с применением суммированного учета ... не допускается",
  rd «a75» "7" (allOf [ge weeks 1, yes over8]) mustNot "для беременных женщин не допускается, если продолжительность рабочего дня (рабочей смены) будет превышать восемь часов",
  rd «a75» "8" (yes group1) mustNot "Не допускается применение суммированного учета рабочего времени для работников с инвалидностью первой группы"] }
theorem inconsistent : ¬ q.law.toLaw.Consistent := Question.inconsistent_of_check (by decide +kernel)
/-- Вахтовик 30 лет, 8 недель беременности, смена 12 часов. -/
example : q.answers [1, 30, 8, 0, 0, 1, 0] = [must, mustNot] := by decide +kernel
/-- Со сменой до 8 часов столкновения нет: работодатель может его избежать, но текст этого не требует. -/
example : q.answers [1, 30, 8, 0, 0, 0, 0] = [must] := by decide +kernel
end RotationPregnant


def faulty : List Question := [SeasonStoppage.q, RotationPregnant.q]

/-! ## Противоречия, которые снимает частное правило -/

/-! Испытательный срок: право работодателя (ст. 23 п. 1 подп. 9) против запрета для сезонных работ (ст. 134 п. 3). -/
namespace SeasonProbation
abbrev seasonal := 0
def q : Question := { about := "установить испытательный срок", measures := ["сезонные работы"], provs := [
  rd «a23» "1/9" .always may "Работодатель имеет право: устанавливать работнику испытательный срок",
  rd «a134» "3" (yes seasonal) mustNot "При заключении трудового договора на сезонные работы испытательный срок ... не устанавливается"] }
theorem inconsistent : ¬ q.law.toLaw.Consistent := Question.inconsistent_of_check (by decide +kernel)
theorem resolved : (q.except 0 (yes seasonal)).Sound := Question.sound_of_check (by decide +kernel)
end SeasonProbation

/-! Ст. 56 п. 1 требует месяц уведомления и исключает только случаи п. 3 той же статьи; ст. 134 п. 5 даёт сезонному
работнику семь дней. -/
namespace SeasonResign
abbrev seasonal := 0
abbrev month := 1
abbrev week := 2
abbrev consent := 3
abbrev breach := 4
def q : Question := { about := "работник расторгает договор по своей инициативе", measures := ["сезонные работы", "уведомил не менее чем за месяц", "уведомил не менее чем за 7 календарных дней", "письменное согласие работодателя", "случай ст. 56 п. 3: неисполнение договора работодателем"], provs := [
  rd «a56» "1" (allOf [no month, no consent, no breach]) mustNot "уведомив об этом работодателя не менее чем за один месяц, за исключением случаев, предусмотренных пунктом 3",
  rd «a56» "1" (yes month) may "Работник вправе по своей инициативе расторгнуть трудовой договор, уведомив ... не менее чем за один месяц",
  rd «a134» "5" (allOf [yes seasonal, yes week]) may "имеет право расторгнуть трудовой договор по своей инициативе, уведомив ... за семь календарных дней"] }
theorem inconsistent : ¬ q.law.toLaw.Consistent := Question.inconsistent_of_check (by decide +kernel)
example : q.answers [1, 0, 1, 0, 0] = [mustNot, may] := by decide +kernel
/-- The special reading displaces the general minimum only when seven days have been given.
Consent and breach can independently remove the prohibition. Silence does not imply permission. -/
def resolvedQ := q.except 0 (allOf [yes seasonal, yes week])
theorem resolved : resolvedQ.Sound := Question.sound_of_check (by decide +kernel)
example : resolvedQ.answers [1, 0, 0, 0, 0] = [mustNot] := by decide +kernel
example : resolvedQ.answers [1, 0, 1, 0, 0] = [may] := by decide +kernel
example : resolvedQ.answers [1, 0, 0, 1, 0] = [] := by decide +kernel
end SeasonResign

/-! Ст. 134 п. 4 подп. 2 разрешает уволить сезонного работника после месяца неявки по болезни, ст. 54 п. 1 запрещает
увольнять на больничном. Теорема `always_sick` показывает: каждый случай ст. 134 п. 4 подп. 2 приходится на болезнь,
поэтому без частного правила оно не применяется никогда. -/
namespace SeasonSick
abbrev seasonal := 0
abbrev sick := 1
abbrev leave := 2
abbrev excepted := 3
def c134 : GCond := allOf [yes seasonal, ge sick 2]
def c54 : GCond := anyOf [ge sick 1, yes leave]
def q : Question := { about := "расторгнуть договор по инициативе работодателя", measures := ["сезонные работы", "нетрудоспособность: 0 нет, 1 меньше месяца, 2 месяц и более подряд", "отпуск", "основание из исключений ст. 54 п. 1: ст. 52 п. 1 подп. 1, 18, 20, 23 или п. 1-1"], provs := [
  rd «a54» "1" (allOf [c54, no excepted]) mustNot "Не допускается расторжение ... в период временной нетрудоспособности",
  rd «a134» "4/2" c134 may "неявки работника на работу в течение одного месяца подряд вследствие временной нетрудоспособности"] }
theorem inconsistent : ¬ q.law.toLaw.Consistent := Question.inconsistent_of_check (by decide +kernel)
theorem always_sick : ∀ x, c134.eval x = true → c54.eval x = true :=
  GCond.within_of c134 c54 3 (by decide) (by decide +kernel)
theorem resolved : (q.except 0 c134).Sound := Question.sound_of_check (by decide +kernel)
end SeasonSick

/-! Акт о приёме: обязателен для всех (ст. 34), для домашнего работника не издаётся (ст. 136 п. 2). -/
namespace DomesticAct
abbrev domestic := 0
def q : Question := { about := "издать акт работодателя о приёме на работу", measures := ["домашний работник"], provs := [
  rd «a34» "" .always must "Прием на работу оформляется актом работодателя",
  rd «a136» "2" (yes domestic) mayNot "Издание акта о приеме на работу ... с домашним работником ... не производятся"] }
theorem inconsistent : ¬ q.law.toLaw.Consistent := Question.inconsistent_of_check (by decide +kernel)
theorem resolved : (q.except 0 (yes domestic)).Sound := Question.sound_of_check (by decide +kernel)
end DomesticAct

/-! Единственный учредитель — сам руководитель: договор не заключается (ст. 140 п. 2), но допуск к работе возможен только
после заключения договора (ст. 33 п. 3). -/
namespace SoleFounder
abbrev signed := 0
abbrev sole := 1
def q : Question := { about := "допустить лицо к работе", measures := ["трудовой договор заключён", "единственный учредитель — единоличный исполнительный орган"], provs := [
  rd «a33» "3" (no signed) mustNot "Допуск к работе лица осуществляется только после заключения трудового договора",
  rd «a140» "2" (allOf [yes sole, no signed]) may "трудовой договор не заключается. Трудовые отношения оформляются актом работодателя о приеме на работу"] }
theorem inconsistent : ¬ q.law.toLaw.Consistent := Question.inconsistent_of_check (by decide +kernel)
theorem resolved : (q.except 0 (yes sole)).Sound := Question.sound_of_check (by decide +kernel)
end SoleFounder

/-! Сверхурочная работа дистанционного работника в аварию. Ст. 77 п. 2 разрешает сверхурочные без согласия при аварии,
ЧС, неявке сменщика. Ст. 138 п. 5 ч. 4 разрешает работу дистанционного работника вне рабочего времени только с письменного
согласия. Часть 3 того же пункта для режима доступности прямо исключает случаи ст. 77 п. 2 и ст. 86, часть 4 — нет.
Порядок здесь задаёт сам текст: по ст. 138 п. 9 отношения дистанционных работников идут «с учетом особенностей,
установленных настоящей статьей». Значит, ст. 138 п. 5 берёт верх, и дистанционного работника нельзя привлечь к
сверхурочной работе без согласия даже в аварию. -/
namespace RemoteOvertime
abbrev remote := 0
abbrev consent := 1
abbrev case77 := 2
abbrev pregnant := 3
abbrev age := 4
abbrev disabled := 5
def q : Question := { about := "привлечь к работе сверх рабочего времени без согласия", measures := ["дистанционная работа", "письменное согласие", "случай ст. 77 п. 2", "беременная со справкой", "возраст, лет", "лицо с инвалидностью"], provs := [
  rd «a77» "1" (allOf [no consent, no case77]) mustNot "допускается только с письменного согласия работника, за исключением случаев, предусмотренных пунктом 2",
  rd «a77» "2" (allOf [yes case77, no pregnant, ge age 18, no disabled]) may "Сверхурочные работы без согласия работника допускаются в следующих случаях",
  rd «a77» "3" (anyOf [yes pregnant, lt age 18, yes disabled]) mustNot "К сверхурочной работе не допускаются",
  rd «a138» "5" (allOf [yes remote, no consent]) mustNot "привлечение работника к работе допускается только с его письменного согласия"] }
theorem inconsistent : ¬ q.law.toLaw.Consistent := Question.inconsistent_of_check (by decide +kernel)
/-- Дистанционный инженер, авария в системе теплоснабжения, согласия нет. -/
example : q.answers [1, 0, 1, 0, 30, 0] = [may, mustNot] := by decide +kernel
/-- Круги лиц не вложены. -/
example : q.answers [0, 0, 1, 0, 30, 0] = [may] ∧ q.answers [1, 0, 0, 0, 30, 0] = [mustNot, mustNot] := by decide +kernel
/-- С порядком ст. 138 п. 9 (разрешение ст. 77 п. 2 не действует для дистанционных работников) столкновений нет. -/
theorem resolved : (q.except 1 (yes remote)).Sound := Question.sound_of_check (by decide +kernel)
end RemoteOvertime

def specials : List Question := [RemoteOvertime.q, SeasonProbation.q, SeasonResign.q, SeasonSick.q, DomesticAct.q, SoleFounder.q]

/-! ## Частные правила, которые при буквальном чтении ничего не меняют -/

/-! Уведомление сезонного работника о ликвидации или сокращении: 7 дней (ст. 134 п. 6) против месяца для всех (ст. 53 п. 1).
Месяц не короче 28 дней. -/
namespace SeasonNotice
abbrev seasonal := 0
abbrev ground := 1
def c53 : GCond := anyOf [eq ground 1, eq ground 2]
def c134 : GCond := allOf [yes seasonal, anyOf [eq ground 1, eq ground 2]]
def q : Question := { about := "календарных дней уведомления о расторжении (ground: 1 ликвидация, 2 сокращение)", measures := ["сезонные работы", "основание ст. 52 п. 1"], provs := [
  rd «a53» "1" c53 (.atLeast 28) "обязан уведомить работника ... не менее чем за один месяц",
  rd «a134» "6" c134 (.atLeast 7) "обязан уведомить работника, занятого на сезонных работах, ... за семь календарных дней"] }
theorem sound : q.Sound := Question.sound_of_check (by decide +kernel)
theorem covered : ∀ x, c134.eval x = true → c53.eval x = true := GCond.within_of c134 c53 2 (by decide) (by decide +kernel)
example : q.answers [1, 2] = [.atLeast 28, .atLeast 7] := by decide +kernel
end SeasonNotice

/-! Выплата сезонному работнику при ликвидации или сокращении: две недели (ст. 134 п. 8) против месяца для всех (ст. 131 п. 1). -/
namespace SeasonSeverance
abbrev seasonal := 0
abbrev ground := 1
def c131 : GCond := anyOf [eq ground 1, eq ground 2]
def c134 : GCond := allOf [yes seasonal, anyOf [eq ground 1, eq ground 2]]
def q : Question := { about := "выплата при расторжении, недель средней зарплаты (ground: 1 ликвидация, 2 сокращение)", measures := ["сезонные работы", "основание ст. 52 п. 1"], provs := [
  rd «a131» "1" c131 (.atLeast 4) "в размере средней заработной платы за месяц (не меньше четырёх недель)",
  rd «a134» "8" c134 (.atLeast 2) "выплачивается компенсация в размере двухнедельной средней заработной платы"] }
theorem sound : q.Sound := Question.sound_of_check (by decide +kernel)
theorem covered : ∀ x, c134.eval x = true → c131.eval x = true := GCond.within_of c134 c131 2 (by decide) (by decide +kernel)
end SeasonSeverance

/-! Срок наложения взыскания на руководителя: два месяца (ст. 140 п. 5) против одного для всех (ст. 66 п. 1). -/
namespace ExecDeadline
abbrev exec := 0
def q : Question := { about := "месяцев с обнаружения проступка до наложения взыскания", measures := ["руководитель или член исполнительного органа, внутренний аудит, комплаенс, корпоративный секретарь"], provs := [
  rd «a66» "1" .always (.atMost 1) "не позднее одного месяца со дня его обнаружения",
  rd «a140» "5" (yes exec) (.atMost 2) "не позднее двух месяцев со дня его обнаружения"] }
theorem sound : q.Sound := Question.sound_of_check (by decide +kernel)
example : q.answers [1] = [.atMost 1, .atMost 2] := by decide +kernel
end ExecDeadline

def dead : List Question := [SeasonNotice.q, SeasonSeverance.q, ExecDeadline.q]

def questions : List Question := faulty ++ specials ++ dead

end KzLaw.Labour.Cross
end
