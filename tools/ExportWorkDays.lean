import KzLaw.Wages

open KzLaw.WorkCalendar KzLaw.Deadlines KzLaw.Wages

def label {α} [Repr α] (x : α) := ((reprStr x).splitOn ".").getLast!

def main (args : List String) : IO Unit := do
  for v in [Version.published,.july] do
    for w in [Week.five,.six] do
      let states := calendar v w
      let days := available states
      for ((d,s),i) in (year.zip states).zipIdx do
        let rem := days.drop i
        let offsets := args.map fun t =>
          let spec : Spec := ⟨.work,t.toNat!, .upper, .after⟩
          let x := spec.endOffset d rem 1
          match x with
          | some n => toString (i + n)
          | none => "-"
        let rev := earlierPay (days.take (i+1)).reverse
        let prev := (rev.map fun n => toString (i-n)).getD "-"
        IO.println (String.intercalate "," ([label v,label w,toString (code d),label s,prev] ++ offsets))
