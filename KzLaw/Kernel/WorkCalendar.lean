import KzLaw.Constitution
import KzLaw.Kernel.Deadlines
import KzLaw.Acts.K1500000414

/-! Two dated readings for standard 2026 schedules. The published plan
and the result of applying the July change are kept separate. No inference
about an individual shift roster or an unobserved year. -/
namespace KzLaw.WorkCalendar
open Effect Deadlines
set_option maxHeartbeats 8000000
set_option maxRecDepth 7000

theorem locations :
    Acts.Z010000267_.a2.live "" ∧ Acts.Z010000267_.a3.live "" ∧ Acts.Z010000267_.a5.live "" ∧
    ["1","2","3","4"].all Acts.K1500000414.a13.live ∧ Acts.K1500000414.a13.live "5" ∧
    ["2","3","4","4-1","5"].all Acts.K1500000414.a84.live := by decide +kernel

inductive Week where
  | five | six
  deriving Repr, DecidableEq, BEq

inductive Version where
  | published | july
  deriving Repr, DecidableEq, BEq

def code (d : Date) : Nat := d.month * 100 + d.day

/-- Jan 1, year 1 is Monday. The two possible regular schedules in this
scenario have Sunday off and either a free or a working Saturday. -/
def weekend (w : Week) (d : Date) :=
  d.ordinal % 7 == 0 || (w == .five && d.ordinal % 7 == 6)

def festival (v : Version) (d : Date) :=
  [101,102,308,321,322,323,501,507,509,706,1025,1216].contains (code d) ||
    (match v with
    | .published => code d == 830
    | .july => Constitution.anniversary d)

/-- 27 May is a year-specific external input for the first day of Eid. -/
def rest (d : Date) := code d == 107 || (d.year == 2026 && code d == 527)

inductive State where
  | work | weekend | holiday | both | religious | moved
  deriving Repr, DecidableEq, BEq

/-- Each collision generates one replacement day, consumed on the first
available working day. A religious day off is not a statutory holiday. -/
def step (owed : Nat) (off feast extra : Bool) : State × Nat :=
  if off && feast then (.both, owed + 1)
  else if feast then (.holiday, owed)
  else if extra then (.religious, owed)
  else if off then (.weekend, owed)
  else if owed > 0 then (.moved, owed-1)
  else (.work, 0)

theorem credit (n : Nat) (x y z : Bool) :
    (step n x y z).2 + (if (step n x y z).1 = .moved then 1 else 0) =
      n + (if x && y then 1 else 0) := by
  cases x <;> cases y <;> cases z <;> cases n <;> rfl

theorem first_free (n : Nat) (x y z : Bool) :
    (step n x y z).1 = .moved ↔ x = false ∧ y = false ∧ z = false ∧ 0 < n := by
  cases x <;> cases y <;> cases z <;> cases n <;> simp [step]

def classify (v : Version) (w : Week) (d : Date) (n : Nat) :=
  step n (weekend w d) (festival v d) (rest d)

def scan (v : Version) (w : Week) : Nat → List Date → List State
  | _, [] => []
  | n, d::ds =>
    let p := classify v w d n
    p.1 :: scan v w p.2 ds

theorem length (v : Version) (w : Week) (n : Nat) (ds : List Date) :
    (scan v w n ds).length = ds.length := by
  induction ds generalizing n with
  | nil => rfl
  | cons d ds ih => simp [scan,ih]

def month (m : Nat) : List Date :=
  (List.range (Date.monthLength 2026 m)).map fun i => ⟨2026,m,i+1⟩

def year : List Date := (List.range 12).flatMap fun i => month (i+1)

def calendar (v : Version) (w : Week) := scan v w 0 year

def available (xs : List State) := xs.map (· == .work)

theorem two_editions :
    festival .published ⟨2026,8,30⟩ ∧
    festival .july ⟨2026,8,30⟩ = false ∧ festival .july ⟨2026,3,15⟩ = false ∧
    festival .july ⟨2026,7,6⟩ ∧ weekend .five ⟨2026,8,30⟩ ∧
    weekend .six ⟨2026,8,31⟩ = false := by decide +kernel

theorem march :
    scan .july .five 0 (month 3 |>.drop 20 |>.take 6) =
      [.both,.both,.holiday,.moved,.moved,.work] ∧
    scan .july .six 0 (month 3 |>.drop 20 |>.take 6) =
      [.holiday,.both,.holiday,.moved,.work,.work] := by decide +kernel

/-- Aug 26 through Sep 2. The index of the event is zero. -/
def august (v : Version) (w : Week) :=
  available (scan v w 0 ((month 8).drop 25 ++ (month 9).take 2))

theorem august_schedules :
    august .published .five = [true,true,true,false,false,false,true,true] ∧
    august .july .five = [true,true,true,false,false,true,true,true] ∧
    august .published .six = [true,true,true,true,false,false,true,true] ∧
    august .july .six = [true,true,true,true,false,true,true,true] := by decide +kernel

def standard (weekDays : Nat) (satOff sunOff shifts : Bool) : Option Week :=
  if shifts || !sunOff then none
  else if weekDays = 5 && satOff then some .five
  else if weekDays = 6 && !satOff then some .six else none

theorem no_roster (n : Nat) (s t : Bool) :
    standard n s t true = none ∧ standard n s false t = none := by simp [standard]

def window2026 (v : Version) (w : Week) (d : Date) : List Bool :=
  if d.valid && d.year == 2026 then
    (available (calendar v w)).drop (d.ordinal - (Date.ordinal ⟨2026,1,1⟩))
  else []

theorem outside (v : Version) (w : Week) (d : Date) (h : d.year ≠ 2026) :
    window2026 v w d = [] := by simp [window2026,h]

set_option maxHeartbeats 20000000
set_option maxRecDepth 12000

theorem plan_five : (calendar .published .five).count .work = 246 := by decide +kernel
theorem july_five : (calendar .july .five).count .work = 247 := by decide +kernel
theorem plan_six : (calendar .published .six).count .work = 298 := by decide +kernel
theorem july_six : (calendar .july .six).count .work = 299 := by decide +kernel

def changes (w : Week) :=
  let xs := (available (calendar .published w)).zip (available (calendar .july w))
  (year.zip xs).filterMap fun (d,a,b) => if a == b then none else some (code d)

theorem only_august (w : Week) : changes w = [831] := by cases w <;> decide +kernel

end KzLaw.WorkCalendar
