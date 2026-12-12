import KzLaw.Additional
import KzLaw.Acts.K2600000253
import KzLaw.Acts.Z010000242_
import KzLaw.Acts.Z2600000297
import KzLaw.Acts.Z2600000298

/-! Only the selected commencement and repeal tests. A surviving provision
may still fail any other test. No priority or continuing applicability is
inferred from a heading or an undated marker. -/
namespace KzLaw.Replacement
open KzLaw.Effect KzLaw.Acts KzLaw.Sources

def july := Date.ordinal ⟨2026,7,1⟩
def january := Date.ordinal ⟨2027,1,1⟩
def later := Date.ordinal ⟨2028,7,1⟩

theorem transitions :
    Additional.changes.all (fun x =>
      x.gate x.oldKey (july - 1) == .noEvidence &&
      x.gate x.newKey (july - 1) == .pending &&
      x.gate x.oldKey july == .expired &&
      x.gate x.newKey july == .opens) = true := by decide +kernel

theorem named :
    Additional.changes.map (fun x => (x.oldKey,x.newKey,x.article)) = [
     ("Z950002733_","Z2600000296","43"),("Z950002529_","Z2600000297","60"),
     ("Z970000101_","Z2600000297","60"),("Z080000070_","Z2600000298","23"),
     ("Z930004200_","Z2600000300","22")] := by decide +kernel

/-- Verify selected articles present only in the second index by file hash
and the others by local article and point. -/
def backed (x : Change) (r : Record) : Bool :=
  r.key == x.newKey && r.articles.any (fun a => a.num == x.article && a.fingerprint == x.evidence)

theorem references :
    Additional.changes.all (fun x =>
        x.newKey == "Z2600000297" || x.newKey == "Z2600000298" ||
        Additional.registry.any (fun rs => rs.any (backed x))) = true ∧
    ["1","2","2/1","2/2"].all Z2600000297.a60.live = true ∧
    ["1","2"].all Z2600000298.a23.live = true := by decide +kernel

/-- Article 148 of the Construction Code. An address must already refer
to a real unit. A missing paragraph number in 32-1(1) cannot be resolved
as either the saved paragraph or the rest of the point. -/
structure Place where
  article : String
  path : String
  part : Option Nat := none
  deriving DecidableEq, Repr

def saved20 : List String := ["0/11-1","0/23-19","0/23-20","0/23-22","0/23-25","0/23-26"]
def saved : List Place :=
  saved20.map (fun p => ⟨"20",p,none⟩) ++ [
    ⟨"24","1/17-6",none⟩,⟨"25","1/18-6",none⟩,⟨"32-1","1",some 2⟩]

theorem trace :
    ["1","1/1","1/2","2","2/1","2/2"].all K2600000253.a148.live = true ∧
    K2600000253.a57.live "" = true ∧ K2600000253.a58.live "" = true ∧
    K2600000253.a61.live "3" = true ∧
    saved20.all Z010000242_.a20.live = true ∧
    Z010000242_.a24.live "1/17-6" = true ∧ Z010000242_.a25.live "1/18-6" = true ∧
    Z010000242_.«a32-1».live "1" = true ∧ saved.length = 9 := by decide +kernel

/-- Test the specific repeal alone. A missing paragraph index is only
material while the two possible answers differ. -/
def repeal (p : Place) (day : Nat) : Gate :=
  if day < july then .noEvidence
  else if day ≥ later then .expired
  else if p.article == "32-1" && p.path == "1" && p.part.isNone then .noEvidence
  else if saved.any (fun q => q.article == p.article && q.path == p.path &&
              (q.part.isNone || p.part == q.part)) then .opens
  else .expired

def opening (p : Place) (day : Nat) : Gate :=
  if p.article == "57" || p.article == "58" then window day (some later) none
  else if p.article == "61" && p.path == "3" then
    if p.part.isNone && day ≥ july && day < january then .noEvidence
    else window day (some (if p.part == some 2 then january else july)) none
  else window day (some july) none

theorem all_expired (p : Place) (day : Nat) (h : later ≤ day) : repeal p day = .expired := by
  have h1 : july ≤ later := by decide +kernel
  simp [repeal,h, Nat.not_lt_of_ge (Nat.le_trans h1 h)]

theorem retained :
    saved.all (fun p => repeal p july == .opens && repeal p (later-1) == .opens &&
                        repeal p later == .expired) = true ∧ later - july = 731 := by decide +kernel

theorem partial_point :
    repeal ⟨"32-1","1",none⟩ july = .noEvidence ∧
    repeal ⟨"32-1","1",some 1⟩ july = .expired ∧
    repeal ⟨"32-1","1",some 2⟩ july = .opens ∧
    repeal ⟨"32-1","1",some 3⟩ july = .expired ∧
    opening ⟨"61","3",none⟩ july = .noEvidence ∧
    opening ⟨"61","3",some 2⟩ july = .pending ∧
    opening ⟨"61","3",some 2⟩ january = .opens := by decide +kernel

theorem boundary :
    opening ⟨"57","",none⟩ (later-1) = .pending ∧
    opening ⟨"57","",none⟩ later = .opens ∧
    opening ⟨"58","",none⟩ (later-1) = .pending ∧
    opening ⟨"58","",none⟩ later = .opens := by decide +kernel

end KzLaw.Replacement
