import KzLaw.StartData

/-! Article 848 of the Tax Code, articles 66 and 67 of the Constitutional
Court law and article 12 of the renewable energy law. -/
namespace KzLaw.StartCases
open Starts StartData Effect

/-- Only expose the exact listed targets. Unlisted addresses require a
separate review and never inherit the general trigger automatically. -/
def lookup (rs : List Rule) (act article path : String) : Option Rule :=
  match rs.filter (fun r => r.act == act && r.target == article && r.targetPath == path) with
  | [r] => some r
  | _ => none

theorem precise (rs : List Rule) (a n p : String) (r : Rule)
    (hit : lookup rs a n p = some r) :
    r ∈ rs ∧ r.act = a ∧ r.target = n ∧ r.targetPath = p := by
  unfold lookup at hit
  split at hit
  · rename_i x h
    simp at hit
    subst x
    have hmem : r ∈ rs.filter (fun x => x.act == a && x.target == n && x.targetPath == p) :=
      by rw [h]; simp
    simp at hmem
    exact ⟨hmem.1,hmem.2.1.1,hmem.2.1.2,hmem.2.2⟩
  · contradiction

def check (r : Rule) (d : Date) (p : Option Date := none) : Answer :=
  Starts.run r {key := r.key, reviewed := true, published := p} d

theorem stages :
    r39.kind = .fixed ⟨2026,1,1⟩ ∧
    r40.target = "189" ∧ check r40 ⟨2026,6,30⟩ = .before ∧ check r40 ⟨2026,7,1⟩ = .reached ∧
    r41.target = "92" ∧ check r41 ⟨2026,12,31⟩ = .before ∧
    [r42,r43,r44,r45,r46,r47,r48,r49].map (·.target) =
        ["790","791","792","793","794","795","796","797"] ∧
    [r41,r42,r43,r44,r45,r46,r47,r48,r49].all
      (fun r => decide (r.kind = .fixed ⟨2027,1,1⟩)) = true := by decide +kernel

theorem notInterchangeable :
    Starts.run r40 {key := r39.key, reviewed := true} ⟨2026,1,1⟩ = .wrongRule ∧
    Starts.run r41 {key := r40.key, reviewed := true} ⟨2026,7,1⟩ = .wrongRule ∧
    Starts.run r42 {key := r43.key, reviewed := true} ⟨2027,1,1⟩ = .wrongRule := by decide +kernel

theorem separateStages :
    r281.source = "67" ∧ r281.target = "" ∧ r281.qualified = true ∧
    check r281 ⟨2022,11,17⟩ (some ⟨2022,11,7⟩) = .before ∧
    check r281 ⟨2022,11,18⟩ (some ⟨2022,11,7⟩) = .reached ∧
    r333.target = "65" ∧ r333.kind = .fixed ⟨2023,1,1⟩ ∧
    r334.target = "40" ∧ r334.kind = .fixed ⟨2024,1,1⟩ ∧
    r335.target = "44" ∧ r335.targetPath = "4/6" ∧
    r336.target = "47" ∧ r336.targetPath = "2/4" := by decide +kernel

theorem printed :
    r111.act = "Z090000165_" ∧
    check r111 ⟨2009,7,26⟩ (some ⟨2009,7,15⟩) = .reached ∧
    check r111 ⟨2009,7,26⟩ (some ⟨2009,7,16⟩) = .before ∧
    check r111 ⟨2009,7,26⟩ = .insufficient ∧
    check r110 ⟨2009,11,10⟩ (some ⟨2009,5,7⟩) = .insufficient ∧
    check r123 ⟨2011,8,9⟩ (some ⟨2011,2,8⟩) = .insufficient := by decide +kernel

/-- Article 66(3) is a subsequent text, separate from the Russian archive.
The facts concern a petition pending at the cut and its alignment by the
applicant before consideration. Both are independently supplied. -/
inductive Step where
  | oldEdition | unknown | outside | needsAlignment | sequenceMet | invalid
  deriving Repr, DecidableEq

def petition (d : Date) (pending alignedBefore : Option Bool) : Step :=
  if !d.valid then .invalid
  else if d.ordinal < (Date.mk 2026 7 1).ordinal then .oldEdition
  else match pending,alignedBefore with
    | some false,_ => .outside
    | some true,some false => .needsAlignment
    | some true,some true => .sequenceMet
    | _,_ => .unknown

theorem sequenceConditions (d : Date) (p a : Option Bool) :
    petition d p a = .sequenceMet ↔
      d.valid = true ∧ (Date.mk 2026 7 1).ordinal ≤ d.ordinal ∧ p = some true ∧ a = some true := by
  cases p with
  | none => simp [petition]; repeat' split <;> simp_all
  | some p =>
    cases p <;> cases a with
    | none => simp [petition]; repeat' split <;> simp_all
    | some a => cases a <;> simp [petition] <;> (repeat' split) <;> simp_all

theorem edition :
    Acts.Z2200000153.«a66».has "3" = false ∧
    petition ⟨2026,6,30⟩ (some true) (some true) = .oldEdition ∧
    petition ⟨2026,7,1⟩ (some true) none = .unknown ∧
    petition ⟨2026,7,1⟩ (some true) (some false) = .needsAlignment ∧
    petition ⟨2026,7,1⟩ (some true) (some true) = .sequenceMet := by decide +kernel


/-- Act 305, article 1(6), subpoints 19 and 22. Keep the opening
calculation separate from these four verified exclusions. -/
def removed (r : Rule) : Bool :=
  r.act == "Z2200000153" && r.special &&
   [("44","4/5"),("44","4/6"),("47","2/4"),("47","3")].contains (r.target,r.targetPath)

inductive WindowStatus where
  | before | withinKnownDates | excluded | startOnly | unresolved
  deriving Repr, DecidableEq

def statusOn (r : Rule) (e : KzLaw.Starts.Evidence) (d : Date) : WindowStatus :=
  match Starts.run r e d with
  | .before => .before
  | .reached =>
    if !removed r then .startOnly
    else if d.ordinal < (Date.mk 2026 7 1).ordinal then .withinKnownDates else .excluded
  | _ => .unresolved

theorem ends (r : Rule) (e : KzLaw.Starts.Evidence) (d : Date) :
    statusOn r e d = .excluded ↔
    Starts.run r e d = .reached ∧ removed r = true ∧ (Date.mk 2026 7 1).ordinal ≤ d.ordinal := by
  cases h : Starts.run r e d <;> simp [statusOn,h]
  cases removed r <;> simp

theorem lastDays :
    [r304,r314,r335,r336].all (fun r =>
      let e : KzLaw.Starts.Evidence := {key := r.key, reviewed := true}
      removed r && decide (statusOn r e ⟨2026,6,30⟩ = .withinKnownDates) &&
        decide (statusOn r e ⟨2026,7,1⟩ = .excluded)) = true ∧
    removed r305 = false ∧ removed r334 = false ∧
    statusOn r335 {key := r335.key, reviewed := false} ⟨2026,7,1⟩ = .unresolved := by decide +kernel

end KzLaw.StartCases
