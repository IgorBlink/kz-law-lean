import KzLaw.Labour.Ch01
import KzLaw.Labour.Ch02
import KzLaw.Labour.Ch03
import KzLaw.Labour.Ch04a
import KzLaw.Labour.Ch04b
import KzLaw.Labour.Ch05
import KzLaw.Labour.Ch06
import KzLaw.Labour.Ch07
import KzLaw.Labour.Ch08
import KzLaw.Labour.Ch09
import KzLaw.Labour.Ch10
import KzLaw.Labour.Ch11
import KzLaw.Labour.Ch12
import KzLaw.Labour.Ch12_1
import KzLaw.Labour.Ch13
import KzLaw.Labour.Ch14
import KzLaw.Labour.Ch15
import KzLaw.Labour.Ch16
import KzLaw.Labour.Ch17
import KzLaw.Labour.Ch18
import KzLaw.Labour.Ch19
import KzLaw.Labour.Ch20
import KzLaw.Labour.Ch21
import KzLaw.Labour.Ch22
import KzLaw.Labour.Ch23
import KzLaw.Labour.Cross

/-!
# The Labour Code of Kazakhstan, rule by rule

All questions of layer 2 (`KzLaw.Labour.ChNN`, one file per chapter, and `KzLaw.Labour.Cross` for rules of different
chapters that meet in one case), the articles left out with the reason, and the theorem that every article in force is
either read into some rule or left out with a reason.
-/

noncomputable section
namespace KzLaw.Labour
open KzLaw KzLaw.Acts.K1500000414

/-- The questions whose rules are consistent: each has its theorem `sound` in its chapter. -/
def chapterQuestions : List Question :=
  KzLaw.Labour.Ch01.questions ++
  KzLaw.Labour.Ch02.questions ++
  KzLaw.Labour.Ch03.questions ++
  KzLaw.Labour.Ch04a.questions ++
  KzLaw.Labour.Ch04b.questions ++
  KzLaw.Labour.Ch05.questions ++
  KzLaw.Labour.Ch06.questions ++
  KzLaw.Labour.Ch07.questions ++
  KzLaw.Labour.Ch08.questions ++
  KzLaw.Labour.Ch09.questions ++
  KzLaw.Labour.Ch10.questions ++
  KzLaw.Labour.Ch11.questions ++
  KzLaw.Labour.Ch12.questions ++
  KzLaw.Labour.Ch12_1.questions ++
  KzLaw.Labour.Ch13.questions ++
  KzLaw.Labour.Ch14.questions ++
  KzLaw.Labour.Ch15.questions ++
  KzLaw.Labour.Ch16.questions ++
  KzLaw.Labour.Ch17.questions ++
  KzLaw.Labour.Ch18.questions ++
  KzLaw.Labour.Ch19.questions ++
  KzLaw.Labour.Ch20.questions ++
  KzLaw.Labour.Ch21.questions ++
  KzLaw.Labour.Ch22.questions ++
  KzLaw.Labour.Ch23.questions

/-- Every question of layer 2: the chapters' own, the literal reading of art. 30 against art. 51, and those of `Cross`. -/
def allQuestions : List Question :=
  chapterQuestions ++ KzLaw.Labour.Ch04b.specials ++ KzLaw.Labour.Cross.questions

/-- Articles read and left out, with the reason. -/
def skipped : List (String × String) :=
  KzLaw.Labour.Ch01.skipped ++
  KzLaw.Labour.Ch02.skipped ++
  KzLaw.Labour.Ch03.skipped ++
  KzLaw.Labour.Ch04a.skipped ++
  KzLaw.Labour.Ch04b.skipped ++
  KzLaw.Labour.Ch05.skipped ++
  KzLaw.Labour.Ch06.skipped ++
  KzLaw.Labour.Ch07.skipped ++
  KzLaw.Labour.Ch08.skipped ++
  KzLaw.Labour.Ch09.skipped ++
  KzLaw.Labour.Ch10.skipped ++
  KzLaw.Labour.Ch11.skipped ++
  KzLaw.Labour.Ch12.skipped ++
  KzLaw.Labour.Ch12_1.skipped ++
  KzLaw.Labour.Ch13.skipped ++
  KzLaw.Labour.Ch14.skipped ++
  KzLaw.Labour.Ch15.skipped ++
  KzLaw.Labour.Ch16.skipped ++
  KzLaw.Labour.Ch17.skipped ++
  KzLaw.Labour.Ch18.skipped ++
  KzLaw.Labour.Ch19.skipped ++
  KzLaw.Labour.Ch20.skipped ++
  KzLaw.Labour.Ch21.skipped ++
  KzLaw.Labour.Ch22.skipped ++
  KzLaw.Labour.Ch23.skipped

/-- The articles some rule is read from. -/
def cited : List String := allQuestions.flatMap fun q => q.provs.map (·.art.num)

/-- **Coverage.** Every article of the Labour Code in force is read into a rule or left out with a reason. -/
theorem covered : act.arts.all (fun a => a.status != .inForce || cited.contains a.num || (skipped.map (·.1)).contains a.num) = true := by
  decide +kernel

end KzLaw.Labour
end
