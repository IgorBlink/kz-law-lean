import KzLaw.Acts.Z000000126_.S0

namespace KzLaw.InsuranceReferences
open KzLaw.Acts.Z000000126_

/-- Positions refer only to this parsed edition. -/
structure Citation where
  article : String
  path : String
  atIndex : Option Nat

def items : List Citation := [
  ⟨"53-3","1/2",some 3⟩, ⟨"53-3","1/4",some 5⟩,
  ⟨"53-3","1/7",some 9⟩, ⟨"53-3","1/8",some 10⟩,
  ⟨"53-4","2/2",some 7⟩, ⟨"53-4","2/3",some 8⟩, ⟨"53-4","2/5",some 10⟩,
  ⟨"53-5","1",some 0⟩, ⟨"54-1","5",some 4⟩, ⟨"55","3",some 21⟩,
  ⟨"55-1","1",none⟩, ⟨"55-4","1/4",none⟩, ⟨"55-4","2/7",none⟩,
  ⟨"69","2",some 5⟩, ⟨"71","2",some 1⟩]

noncomputable def destinations : List Art := [
  «a53-3»,«a53-3»,«a53-3»,«a53-3»,«a53-4»,«a53-4»,«a53-4»,«a53-5»,«a54-1»,
  «a55»,«a55-1»,«a55-4»,«a55-4»,«a69»,«a71»]

def linkedTarget (c : Citation) (a : Art) : Bool :=
  a.act == "Z000000126_" && a.num == c.article && c.path != "" &&
  match c.atIndex with
  | some n => (Loc.mk a c.path (some n)).inForce
  | none => a.status == .excluded && !(a.live c.path)

theorem addresses :
    (Loc.mk «a48» "7-1" (some 22)).inForce = true ∧
    items.length = destinations.length ∧
    (items.zip destinations).all (fun x => linkedTarget x.1 x.2) = true := by decide +kernel

theorem inventory :
    items.length = 15 ∧ (items.map (fun x => (x.article,x.path))).Nodup ∧
    (items.filter (fun t => t.atIndex.isSome)).length = 12 ∧
    ((items.filter (fun t => t.atIndex.isNone)).map fun t => (t.article,t.path)) =
        [("55-1","1"),("55-4","1/4"),("55-4","2/7")] := by decide +kernel

theorem no_live_target (p : String) :
    «a55-1».live p = false ∧ «a55-4».live p = false := by
  exact ⟨rfl,rfl⟩

theorem incomplete : ¬ (items.zip destinations).all (fun x => x.2.live x.1.path) = true :=
  by decide +kernel

end KzLaw.InsuranceReferences
