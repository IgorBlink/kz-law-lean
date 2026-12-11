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
import KzLaw.Labour.Supplement

/-! Registry of the Labour Code readings, including membership facts and scope of special laws. -/

noncomputable section
namespace KzLaw.Labour
open KzLaw KzLaw.Acts.K1500000414

/-- Chapter questions. A chapter may also have a proved gap. -/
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
  KzLaw.Labour.Ch23.questions ++ KzLaw.Labour.Supplement.questions

/-- Every question of layer 2: the chapters' own, the literal reading of art. 30 against art. 51, and those of `Cross`. -/
def allQuestions : List Question :=
  chapterQuestions ++ KzLaw.Labour.Ch04b.specials ++ KzLaw.Labour.Cross.questions

/-- The articles some rule is read from. -/
def cited : List String := allQuestions.flatMap fun q => q.provs.map (·.art.num)

/- Every live article in this parsed snapshot is cited by at least one registered provision.
This is article reach, not a claim about the completeness or accuracy of its translation. -/
set_option maxRecDepth 8000 in
set_option maxHeartbeats 4000000 in
theorem covered : act.arts.all (fun a => a.status != .inForce || cited.contains a.num) = true := by
  decide +kernel

end KzLaw.Labour
end
