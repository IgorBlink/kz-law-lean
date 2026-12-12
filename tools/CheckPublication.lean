import KzLaw.Kernel.Publication

open KzLaw.Effect KzLaw.Publication

def readDate (s : String) : IO (Option Nat) := do
  if s == "" then return none
  if let [y,m,d] := s.splitOn "-" then
    if let (some yy,some mm,some dd) := (y.toNat?,m.toNat?,d.toNat?) then
      let v : Date := ⟨yy,mm,dd⟩
      if v.valid then return some v.ordinal
  throw (IO.userError s!"invalid date {s}")

def main : IO Unit := do
  let input ← IO.getStdin
  let mut count := 0
  let mut changed := 0
  let mut anyStart := 0
  repeat
    let line ← input.getLine
    if line.isEmpty then break
    let parts := (line.dropEnd 1).toString.splitOn "|"
    let [id,h,r,k,b,hasLine,state,before,kind,days,ir,ik,ib] := parts
      | throw (IO.userError s!"bad input {line}")
    let header ← readDate h
    let dates ← [r,k,b].mapM readDate
    let expected ← [ir,ik,ib].mapM readDate
    let actual := if hasLine == "0" then "absent" else if r == "" || k == "" then "partial"
                  else if r == k then "equal" else "different"
    let prior := (["ru","kk","bank"].zip dates).filterMap fun (n,d) =>
      if earlier header d then some n else none
    let t : Trigger ← match kind with
      | "publication" => pure .publication
      | "afterDays" =>
        match days.toNat? with
        | some n => pure (.afterDays n)
        | none => throw (IO.userError s!"bad delay {id}")
      | _ => pure .unknown
    let computed := dates.map fun d => hypothetical header d t
    unless expected == computed && state == actual && String.intercalate "," prior == before do
      throw (IO.userError s!"mismatch {id}")
    if let v::vs := computed.filterMap id' then
      anyStart := anyStart + 1
      if vs.any (· != v) then changed := changed + 1
    count := count + 1
  IO.println s!"{count} {anyStart} {changed}"
  where
    id' (x : Option Nat) := x
