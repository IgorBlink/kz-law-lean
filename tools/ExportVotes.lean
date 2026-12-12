import KzLaw.DealVotes

open KzLaw.Ballots KzLaw.Meetings KzLaw.DealVotes
def nameOf {α} [Repr α] (x : α) := ((reprStr x).splitOn ".").getLast!
def emit (kind : String) (inputs outputs : List String) : IO Unit :=
  IO.println (String.intercalate "," (kind :: (inputs ++ outputs)))

def main : IO Unit := do
  for c in [Cut.majority,.half,.twoThirds,.aboveTwoThirds,.threeQuarters,.fourFifths,
      .unanimous,.oneThird,.nineteenTwentieths,.twoFifths,.fifteenPercent] do
    for n in (List.range 202) ++ [9999,10000,10001,999999999,10^24+1] do
      let k := minimum n c
      emit "cut" [nameOf c,toString n] [toString k,nameOf (tally c n k),nameOf (tally c n (k-1))]
  for n in [8,9,10,11,13,15,21] do
    for p in [:n+1] do
      for a in [:n+1] do
        for b in [:a+1] do
          for y in [:a+2] do
            emit "land" ([n,p,a,b,y].map toString) [nameOf (land ⟨n,p,a,b,y,false,false,true⟩)]
  for d in [:17] do
    for o in [:17] do
      for a in [:d+2] do
        for b in [:o+2] do
          emit "poll" ([d,o,a,b].map toString) [nameOf (comparePoll ⟨d,o,a,b⟩)]
  for i in [:256] do
    let bit := fun j => i.testBit j
    let f : Facts := ⟨bit 0,bit 1,bit 2,bit 3,bit 4,bit 5,bit 6,bit 7⟩
    emit "route" [toString i] [nameOf (route f),toString (par2 f),toString (par3 f)]
  for n in [9999,10000,10001] do
    for a in [0,499,500,1499,1500,3999,4000,4999,5000,5001,9999] do
      let r : Register := ⟨n,n,a,a,a,a⟩
      let cases : List Session := [.first, .repeatFund true false, .repeatFund true true,
        .repeatOrdinary true true false none,.repeatOrdinary true true true none,
        .repeatOrdinary false true false none,.repeatOrdinary true false false none,
        .repeatOrdinary true true false (some ⟨n,14,100⟩),.repeatOrdinary true true false (some ⟨n,15,100⟩),
        .repeatOrdinary true true false (some ⟨n,39,100⟩),.repeatOrdinary true true false (some ⟨n,40,100⟩)]
      emit "quorum" [toString n,toString a] (cases.map fun s => nameOf (attendance r s))
  for a in [49,50,60,75,99,100] do
    for v in [:a+1] do
      for y in [:v+1] do
        let r : Register := ⟨100,100,a,a,v,y⟩
        let cases : List Motion := [.charter,.governanceCode,.preemption,.reorganise,.shareCount,.buybackMethod,
          .perpetualBonds,.agenda,.exchange,.splitPreferred,.routine,.boardElection]
        emit "motion" ([a,v,y].map toString) (cases.map fun m =>
          nameOf (motion r .first m false false false false none))
  for i in [:101] do
    for j in [:101] do
      emit "size" [toString i,toString j] ([false,true].map fun c =>
        nameOf (size ⟨some (i,100),some (j,100),false,c⟩))
  for i in [:64] do
    let b := fun j => i.testBit j
    emit "channel" [toString i] [nameOf (channel ⟨b 0,b 1,b 2,b 3,b 4,b 5⟩)]
    if i ≥ 32 then continue
    let p : Relation := ⟨b 0,b 1,b 2,b 3,b 4⟩
    let exclusions : List Exception71 := [.none,.shareAcquisitionOrBuyback,.secrecy,
      .reorganisation,.coveredProcurement,.statutoryForm]
    emit "interest" [toString i] (exclusions.map fun x => toString (involved [p] x))
  for i in [:64] do
    let b := fun j => i.testBit j
    let rights : Rights := ⟨b 0,b 1,b 2,b 3,b 4,b 5⟩
    emit "rights" [toString i] [toString rights.active]
